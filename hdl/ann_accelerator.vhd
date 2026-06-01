library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.weights_pkg.all;

entity ann_accelerator is
    port (
        clk   : in  std_logic;
        rst   : in  std_logic;
        start : in  std_logic;

        x0    : in signed(15 downto 0);
        x1    : in signed(15 downto 0);
        x2    : in signed(15 downto 0);
        x3    : in signed(15 downto 0);
        x4    : in signed(15 downto 0);
        x5    : in signed(15 downto 0);
        x6    : in signed(15 downto 0);
        x7    : in signed(15 downto 0);
        x8    : in signed(15 downto 0);
        x9    : in signed(15 downto 0);
        x10   : in signed(15 downto 0);

        y_out : out signed(31 downto 0);
        class_out : out std_logic;
        done  : out std_logic
    );
end entity;

architecture rtl of ann_accelerator is

    subtype data_t is signed(15 downto 0);
    subtype acc_t is signed(31 downto 0);

    constant SCALE_BITS : natural := 8; -- scale factor 256
    constant DATA_MAX : data_t := to_signed(32767, 16);
    constant DATA_MIN : data_t := to_signed(-32768, 16);

    constant L0_BASE : integer := 0;
    constant L2_BASE : integer := 352;
    constant L4_BASE : integer := 608;
    constant L6_BASE : integer := 640;
    constant MAC_COUNT : integer := 5;

    type input_array is array (0 to 10) of data_t;
    type layer0_array is array (0 to 31) of data_t;
    type layer2_array is array (0 to 7) of data_t;
    type layer4_array is array (0 to 3) of data_t;
    type data_lane_array is array (0 to MAC_COUNT - 1) of data_t;
    type acc_lane_array is array (0 to MAC_COUNT - 1) of acc_t;
    type addr_lane_array is array (0 to MAC_COUNT - 1) of integer range 0 to 700;

    signal input_vec : input_array;
    signal layer0_out : layer0_array := (others => (others => '0'));
    signal layer2_out : layer2_array := (others => (others => '0'));
    signal layer4_out : layer4_array := (others => (others => '0'));

    signal layer_idx : integer range 0 to 3 := 0;
    signal neuron_idx : integer range 0 to 31 := 0;
    signal input_idx : integer range 0 to 31 := 0;

    signal weight_addr : addr_lane_array := (others => 0);
    signal weight_data : data_lane_array := (others => (others => '0'));

    signal mac_x      : data_lane_array := (others => (others => '0'));
    signal mac_acc    : acc_lane_array;
    signal mac_clear  : std_logic := '0';
    signal mac_enable : std_logic := '0';

    signal result_reg : acc_t := (others => '0');
    signal class_reg : std_logic := '0';

    type state_type is (
    IDLE,
    CLEAR_MAC,
    SET_ADDR,
    WAIT_ROM,
    MAC_RUN,
    WAIT_ACC,
    STORE_NEURON,
    FINISHED
);

    signal state : state_type := IDLE;

    function relu(x : acc_t) return acc_t is
    begin
        if x < 0 then
            return to_signed(0, 32);
        else
            return x;
        end if;
    end function;

    function scale_bias(b : data_t) return acc_t is
    begin
        return shift_left(resize(b, 32), SCALE_BITS);
    end function;

    function to_q8_relu(x : acc_t) return data_t is
        variable shifted : acc_t;
    begin
        if x <= 0 then
            return to_signed(0, 16);
        end if;

        shifted := shift_right(x, SCALE_BITS);

        if shifted > resize(DATA_MAX, 32) then
            return DATA_MAX;
        else
            return resize(shifted, 16);
        end if;
    end function;

    function to_q8_signed(x : acc_t) return data_t is
        variable shifted : acc_t;
    begin
        shifted := shift_right(x, SCALE_BITS);

        if shifted > resize(DATA_MAX, 32) then
            return DATA_MAX;
        elsif shifted < resize(DATA_MIN, 32) then
            return DATA_MIN;
        else
            return resize(shifted, 16);
        end if;
    end function;

    function fan_in(layer : integer) return integer is
    begin
        case layer is
            when 0 => return 11;
            when 1 => return 32;
            when 2 => return 8;
            when others => return 4;
        end case;
    end function;

    function neuron_count(layer : integer) return integer is
    begin
        case layer is
            when 0 => return 32;
            when 1 => return 8;
            when 2 => return 4;
            when others => return 1;
        end case;
    end function;

    function layer_base(layer : integer) return integer is
    begin
        case layer is
            when 0 => return L0_BASE;
            when 1 => return L2_BASE;
            when 2 => return L4_BASE;
            when others => return L6_BASE;
        end case;
    end function;

    function bias_value(layer : integer; neuron : integer) return data_t is
    begin
        case layer is
            when 0 =>
                case neuron is
                    when 0 => return L0_B0;
                    when 1 => return L0_B1;
                    when 2 => return L0_B2;
                    when 3 => return L0_B3;
                    when 4 => return L0_B4;
                    when 5 => return L0_B5;
                    when 6 => return L0_B6;
                    when 7 => return L0_B7;
                    when 8 => return L0_B8;
                    when 9 => return L0_B9;
                    when 10 => return L0_B10;
                    when 11 => return L0_B11;
                    when 12 => return L0_B12;
                    when 13 => return L0_B13;
                    when 14 => return L0_B14;
                    when 15 => return L0_B15;
                    when 16 => return L0_B16;
                    when 17 => return L0_B17;
                    when 18 => return L0_B18;
                    when 19 => return L0_B19;
                    when 20 => return L0_B20;
                    when 21 => return L0_B21;
                    when 22 => return L0_B22;
                    when 23 => return L0_B23;
                    when 24 => return L0_B24;
                    when 25 => return L0_B25;
                    when 26 => return L0_B26;
                    when 27 => return L0_B27;
                    when 28 => return L0_B28;
                    when 29 => return L0_B29;
                    when 30 => return L0_B30;
                    when others => return L0_B31;
                end case;
            when 1 =>
                case neuron is
                    when 0 => return L2_B0;
                    when 1 => return L2_B1;
                    when 2 => return L2_B2;
                    when 3 => return L2_B3;
                    when 4 => return L2_B4;
                    when 5 => return L2_B5;
                    when 6 => return L2_B6;
                    when others => return L2_B7;
                end case;
            when 2 =>
                case neuron is
                    when 0 => return L4_B0;
                    when 1 => return L4_B1;
                    when 2 => return L4_B2;
                    when others => return L4_B3;
                end case;
            when others =>
                return L6_B0;
        end case;
    end function;

begin

    input_vec(0)  <= x0;
    input_vec(1)  <= x1;
    input_vec(2)  <= x2;
    input_vec(3)  <= x3;
    input_vec(4)  <= x4;
    input_vec(5)  <= x5;
    input_vec(6)  <= x6;
    input_vec(7)  <= x7;
    input_vec(8)  <= x8;
    input_vec(9)  <= x9;
    input_vec(10) <= x10;

    GEN_WEIGHT_ROM: for lane in 0 to MAC_COUNT - 1 generate
    begin
        U_WEIGHT_ROM: entity work.weight_rom
            port map (
                clk  => clk,
                addr => weight_addr(lane),
                dout => weight_data(lane)
            );
    end generate;

    GEN_MAC: for lane in 0 to MAC_COUNT - 1 generate
    begin
        U_MAC: entity work.mac_unit
            port map (
                clk     => clk,
                rst     => rst,
                clear   => mac_clear,
                enable  => mac_enable,
                x_in    => mac_x(lane),
                w_in    => weight_data(lane),
                acc_out => mac_acc(lane)
            );
    end generate;

    y_out <= result_reg;
    class_out <= class_reg;

process(clk, rst)
    variable biased_acc : acc_t;
    variable sum_acc : acc_t;
    variable final_q8 : data_t;
    variable lane_input_idx : integer;
begin
    if rst = '1' then

        state       <= IDLE;
        layer_idx   <= 0;
        neuron_idx  <= 0;
        input_idx   <= 0;
        weight_addr <= (others => 0);
        mac_x       <= (others => (others => '0'));
        mac_clear   <= '0';
        mac_enable  <= '0';
        result_reg  <= (others => '0');
        class_reg   <= '0';
        done        <= '0';

    elsif rising_edge(clk) then

        mac_clear  <= '0';
        mac_enable <= '0';
        done       <= '0';

        case state is

            when IDLE =>
                if start = '1' then
                    layer_idx <= 0;
                    neuron_idx <= 0;
                    input_idx <= 0;
                    state <= CLEAR_MAC;
                end if;

            when CLEAR_MAC =>
                mac_clear <= '1';
                state <= SET_ADDR;

            when SET_ADDR =>
                for lane in 0 to MAC_COUNT - 1 loop
                    lane_input_idx := input_idx + lane;

                    if lane_input_idx < fan_in(layer_idx) then
                        weight_addr(lane) <= layer_base(layer_idx) +
                                             (neuron_idx * fan_in(layer_idx)) +
                                             lane_input_idx;

                        case layer_idx is
                            when 0 =>
                                mac_x(lane) <= input_vec(lane_input_idx);
                            when 1 =>
                                mac_x(lane) <= layer0_out(lane_input_idx);
                            when 2 =>
                                mac_x(lane) <= layer2_out(lane_input_idx);
                            when others =>
                                mac_x(lane) <= layer4_out(lane_input_idx);
                        end case;
                    else
                        weight_addr(lane) <= layer_base(layer_idx);
                        mac_x(lane) <= (others => '0');
                    end if;
                end loop;

                state <= WAIT_ROM;

            when WAIT_ROM =>
                state <= MAC_RUN;

            when MAC_RUN =>
                mac_enable <= '1';

                if input_idx + MAC_COUNT >= fan_in(layer_idx) then
                    state <= WAIT_ACC;
                else
                    input_idx <= input_idx + MAC_COUNT;
                    state <= SET_ADDR;
                end if;

            when WAIT_ACC =>
                state <= STORE_NEURON;

            when STORE_NEURON =>
                sum_acc := mac_acc(0) + mac_acc(1) + mac_acc(2) + mac_acc(3) + mac_acc(4);
                biased_acc := sum_acc + scale_bias(bias_value(layer_idx, neuron_idx));

                if layer_idx = 3 then
                    final_q8 := to_q8_signed(biased_acc);
                    result_reg <= resize(final_q8, 32);

                    if biased_acc >= 0 then
                        class_reg <= '1';
                    else
                        class_reg <= '0';
                    end if;

                    state <= FINISHED;
                else
                    case layer_idx is
                        when 0 =>
                            layer0_out(neuron_idx) <= to_q8_relu(biased_acc);
                        when 1 =>
                            layer2_out(neuron_idx) <= to_q8_relu(biased_acc);
                        when others =>
                            layer4_out(neuron_idx) <= to_q8_relu(biased_acc);
                    end case;

                    if neuron_idx = neuron_count(layer_idx) - 1 then
                        layer_idx <= layer_idx + 1;
                        neuron_idx <= 0;
                    else
                        neuron_idx <= neuron_idx + 1;
                    end if;

                    input_idx <= 0;
                    state <= CLEAR_MAC;
                end if;

            when FINISHED =>
                done <= '1';
                state <= IDLE;

        end case;
    end if;
end process;
end rtl;

    
