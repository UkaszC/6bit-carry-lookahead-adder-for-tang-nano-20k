library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top is
    Port (leds : out STD_LOGIC_VECTOR(5 downto 0);
          input1 : in STD_LOGIC_VECTOR(5 downto 0);
          input2 : in STD_LOGIC_VECTOR(5 downto 0);
          clk : in STD_LOGIC);
end top;

architecture Behavioral of top is

signal carry : STD_LOGIC_VECTOR(5 downto 0);
signal g : STD_LOGIC_VECTOR(5 downto 0);
signal p : STD_LOGIC_VECTOR(5 downto 0);

    begin


        carry_lookahead_adder : process(input1, input2, clk)
        begin
            if rising_edge(clk) then
                g <= input1 and input2;
                p <= input1 xor input2;
                carry(0) <= '0';
                carry(1) <= g(0);
                carry(2) <= g(1) or (g(0) and p(1));
                carry(3) <= g(2) or (g(1) and p(2)) or (g(0) and p(1) and p(2));
                carry(4) <= g(3) or (g(2) and p(3)) or (g(1) and p(2) and p(3)) or (g(0) and p(1) and p(2) and p(3));
                carry(5) <= g(4) or (g(3) and p(4)) or (g(2) and p(3) and p(4)) or (g(1) and p(2) and p(3) and p(4)) or (g(0) and p(1) and p(2) and p(3) and p(4));
                leds <= not(carry xor input1 xor input2);
            end if;
        end process;

end Behavioral;