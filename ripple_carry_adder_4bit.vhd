library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 4-bit Ripple Carry Adder Entity
entity ripple_carry_adder_4bit is
    Port (
        A    : in  std_logic_vector(3 downto 0);
        B    : in  std_logic_vector(3 downto 0);
        Cin  : in  std_logic;
        S    : out std_logic_vector(3 downto 0);
        Cout : out std_logic
    );
end ripple_carry_adder_4bit;

-- Structural Architecture using 1-bit Full Adders
architecture Structural of ripple_carry_adder_4bit is

    -- Component declaration of the 1-bit Full Adder
    component full_adder_1bit is
        Port (
            A    : in  std_logic;
            B    : in  std_logic;
            Cin  : in  std_logic;
            S    : out std_logic;
            Cout : out std_logic
        );
    end component;

    -- Internal carry signals between stages
    signal C : std_logic_vector(2 downto 0);

begin

    -- Bit 0
    FA0: full_adder_1bit
        port map (
            A    => A(0),
            B    => B(0),
            Cin  => Cin,
            S    => S(0),
            Cout => C(0)
        );

    -- Bit 1
    FA1: full_adder_1bit
        port map (
            A    => A(1),
            B    => B(1),
            Cin  => C(0),
            S    => S(1),
            Cout => C(1)
        );

    -- Bit 2
    FA2: full_adder_1bit
        port map (
            A    => A(2),
            B    => B(2),
            Cin  => C(1),
            S    => S(2),
            Cout => C(2)
        );

    -- Bit 3
    FA3: full_adder_1bit
        port map (
            A    => A(3),
            B    => B(3),
            Cin  => C(2),
            S    => S(3),
            Cout => Cout
        );

end Structural;
