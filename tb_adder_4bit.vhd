library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_adder_4bit is
end tb_adder_4bit;

architecture Behavioral of tb_adder_4bit is

    component ripple_carry_adder_4bit is
        Port (
            A    : in  std_logic_vector(3 downto 0);
            B    : in  std_logic_vector(3 downto 0);
            Cin  : in  std_logic;
            S    : out std_logic_vector(3 downto 0);
            Cout : out std_logic
        );
    end component;

    -- Testbench signals
    signal A_tb    : std_logic_vector(3 downto 0) := "0000";
    signal B_tb    : std_logic_vector(3 downto 0) := "0000";
    signal Cin_tb  : std_logic := '0';
    signal S_tb    : std_logic_vector(3 downto 0);
    signal Cout_tb : std_logic;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: ripple_carry_adder_4bit
        port map (
            A    => A_tb,
            B    => B_tb,
            Cin  => Cin_tb,
            S    => S_tb,
            Cout => Cout_tb
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test Case 1: 0 + 0 + 0 = 0 (Cout = 0)
        A_tb <= "0000"; B_tb <= "0000"; Cin_tb <= '0';
        wait for 10 ns;

        -- Test Case 2: 5 + 3 = 8 (0101 + 0011 = 1000, Cout = 0)
        A_tb <= "0101"; B_tb <= "0011"; Cin_tb <= '0';
        wait for 10 ns;

        -- Test Case 3: 7 + 9 with Cin = 1 -> 7 + 9 + 1 = 17 (Cout = 1, S = 1)
        A_tb <= "0111"; B_tb <= "1001"; Cin_tb <= '1';
        wait for 10 ns;

        -- Test Case 4: 15 + 1 = 16 (1111 + 0001 = 0000, Cout = 1)
        A_tb <= "1111"; B_tb <= "0001"; Cin_tb <= '0';
        wait for 10 ns;

        -- Test Case 5: 15 + 15 + 1 = 31 (1111 + 1111 + 1 = 1111, Cout = 1)
        A_tb <= "1111"; B_tb <= "1111"; Cin_tb <= '1';
        wait for 10 ns;

        wait; -- Stop simulation
    end process;

end Behavioral;
