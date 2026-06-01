library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mac_unit is
    port (
        clk     : in  std_logic;
        rst     : in  std_logic;
        clear   : in  std_logic;
        enable  : in  std_logic;
        x_in    : in  signed(15 downto 0);
        w_in    : in  signed(15 downto 0);
        acc_out : out signed(31 downto 0)
    );
end entity;

architecture rtl of mac_unit is
    signal acc_reg : signed(31 downto 0) := (others => '0');
    signal mult    : signed(31 downto 0);
begin

    mult <= resize(x_in * w_in, 32);

    process(clk, rst)
    begin
        if rst = '1' then
            acc_reg <= (others => '0');

        elsif rising_edge(clk) then
            if clear = '1' then
                acc_reg <= (others => '0');

            elsif enable = '1' then
                acc_reg <= acc_reg + mult;
            end if;
        end if;
    end process;

    acc_out <= acc_reg;

end architecture;
