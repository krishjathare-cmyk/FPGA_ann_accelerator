library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

library work;
use work.weights_pkg.all;

entity weight_rom is
    port (
        clk  : in  std_logic;
        addr : in  integer range 0 to 700;
        dout : out signed(15 downto 0)
    );
end entity;

architecture rtl of weight_rom is

    type weight_mem is array (0 to 700) of signed(15 downto 0);

    function init_rom return weight_mem is
        variable rom : weight_mem := (others => (others => '0'));
        variable idx : integer := 0;

        procedure put(value : in signed(15 downto 0)) is
        begin
            rom(idx) := value;
            idx := idx + 1;
        end procedure;

        procedure put_l0(weights : in weight_of_Layer_0) is
        begin
            for i in weights'range loop
                put(weights(i));
            end loop;
        end procedure;

        procedure put_l2(weights : in weight_of_Layer_2) is
        begin
            for i in weights'range loop
                put(weights(i));
            end loop;
        end procedure;

        procedure put_l4(weights : in weight_of_Layer_4) is
        begin
            for i in weights'range loop
                put(weights(i));
            end loop;
        end procedure;

        procedure put_l6(weights : in weight_of_Layer_6) is
        begin
            for i in weights'range loop
                put(weights(i));
            end loop;
        end procedure;

    begin

        -- Layer 0: 32 neurons, 11 weights each
        put_l0(L0_N0);
        put_l0(L0_N1);
        put_l0(L0_N2);
        put_l0(L0_N3);
        put_l0(L0_N4);
        put_l0(L0_N5);
        put_l0(L0_N6);
        put_l0(L0_N7);
        put_l0(L0_N8);
        put_l0(L0_N9);
        put_l0(L0_N10);
        put_l0(L0_N11);
        put_l0(L0_N12);
        put_l0(L0_N13);
        put_l0(L0_N14);
        put_l0(L0_N15);
        put_l0(L0_N16);
        put_l0(L0_N17);
        put_l0(L0_N18);
        put_l0(L0_N19);
        put_l0(L0_N20);
        put_l0(L0_N21);
        put_l0(L0_N22);
        put_l0(L0_N23);
        put_l0(L0_N24);
        put_l0(L0_N25);
        put_l0(L0_N26);
        put_l0(L0_N27);
        put_l0(L0_N28);
        put_l0(L0_N29);
        put_l0(L0_N30);
        put_l0(L0_N31);

        -- Layer 2: 8 neurons, 32 weights each
        put_l2(L2_N0);
        put_l2(L2_N1);
        put_l2(L2_N2);
        put_l2(L2_N3);
        put_l2(L2_N4);
        put_l2(L2_N5);
        put_l2(L2_N6);
        put_l2(L2_N7);

        -- Layer 4: 4 neurons, 8 weights each
        put_l4(L4_N0);
        put_l4(L4_N1);
        put_l4(L4_N2);
        put_l4(L4_N3);

        -- Layer 6: 1 neuron, 4 weights
        put_l6(L6_N0);

        return rom;

    end function;

    constant ROM : weight_mem := init_rom;

begin

    process(clk)
    begin
        if rising_edge(clk) then
            dout <= ROM(addr);
        end if;
    end process;

end architecture;
