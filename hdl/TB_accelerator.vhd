
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_ann_accelerator is
end entity;

architecture sim of tb_ann_accelerator is

    signal clk   : std_logic := '0';
    signal rst   : std_logic := '0';
    signal start : std_logic := '0';

    signal x0    : signed(15 downto 0) := (others => '0');
    signal x1    : signed(15 downto 0) := (others => '0');
    signal x2    : signed(15 downto 0) := (others => '0');
    signal x3    : signed(15 downto 0) := (others => '0');
    signal x4    : signed(15 downto 0) := (others => '0');
    signal x5    : signed(15 downto 0) := (others => '0');
    signal x6    : signed(15 downto 0) := (others => '0');
    signal x7    : signed(15 downto 0) := (others => '0');
    signal x8    : signed(15 downto 0) := (others => '0');
    signal x9    : signed(15 downto 0) := (others => '0');
    signal x10   : signed(15 downto 0) := (others => '0');

    signal y_out : signed(31 downto 0);
    signal class_out : std_logic;
    signal done  : std_logic;

    constant CLK_PERIOD : time := 10 ns;

begin

    clk <= not clk after CLK_PERIOD / 2;

    DUT: entity work.ann_accelerator
        port map (
            clk   => clk,
            rst   => rst,
            start => start,

            x0    => x0,
            x1    => x1,
            x2    => x2,
            x3    => x3,
            x4    => x4,
            x5    => x5,
            x6    => x6,
            x7    => x7,
            x8    => x8,
            x9    => x9,
            x10   => x10,

            y_out => y_out,
            class_out => class_out,
            done  => done
        );

    stim_proc: process
    begin

        rst <= '1';
        wait for 30 ns;
        rst <= '0';
        wait for 20 ns;

        -- Example input vector
        x0  <= to_signed(188, 16);
        x1  <= to_signed(414, 16);
        x2  <= to_signed(-182, 16);
        x3  <= to_signed(157, 16);
        x4  <= to_signed(66, 16);
        x5  <= to_signed(139, 16);
        x6  <= to_signed(245, 16);
        x7  <= to_signed(184, 16);
        x8  <= to_signed(-56, 16);
        x9  <= to_signed(61, 16);
        x10 <= to_signed(43, 16);

        wait for 20 ns;

        start <= '1';
        wait for CLK_PERIOD;
        start <= '0';

        wait until done = '1';

        report "ANN logit Q8 = " & integer'image(to_integer(y_out)) &
               ", sigmoid class = " & std_logic'image(class_out);

        wait for 100 ns;

        assert false report "Simulation finished" severity failure;

    end process;

end architecture;
