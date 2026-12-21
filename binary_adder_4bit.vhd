library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

ENTITY binary_adder_4bit is port(
    A_i       : in  std_logic_vector(3 downto 0);
    B_i       : in  std_logic_vector(3 downto 0);
    Carry_in  : in  std_logic;
    D_i       : out std_logic_vector(3 downto 0);
    Carry_out : out std_logic
);
end ENTITY binary_adder_4bit;

architecture behav of binary_adder_4bit is

    signal Carry_vector: std_logic_vector(3 downto 1);

    COMPONENT full_adder is port(
        A    : in  std_logic;
        B    : in  std_logic;
        Cin  : in  std_logic;
        D    : out std_logic;
        Cout : out std_logic
    );
    end COMPONENT;

    for all : full_adder USE ENTITY WORK.full_adder(behavioral);

begin

    FA0: full_adder port map(
        A    => A_i(0),
        B    => B_i(0),
        Cin  => Carry_in,
        D    => D_i(0),
        Cout => Carry_vector(1)
    );

    FA1: full_adder port map(
        A    => A_i(1),
        B    => B_i(1),
        Cin  => Carry_vector(1),
        D    => D_i(1),
        Cout => Carry_vector(2)
    );

    FA2: full_adder port map(
        A    => A_i(2),
        B    => B_i(2),
        Cin  => Carry_vector(2),
        D    => D_i(2),
        Cout => Carry_vector(3)
    );

    FA3: full_adder port map(
        A    => A_i(3),
        B    => B_i(3),
        Cin  => Carry_vector(3),
        D    => D_i(3),
        Cout => Carry_out
    );

end architecture behav;
