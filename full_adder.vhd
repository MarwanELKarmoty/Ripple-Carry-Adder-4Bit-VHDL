library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

ENTITY full_adder is port(
    A    : in  std_logic;
    B    : in  std_logic;
    Cin  : in  std_logic;
    D    : out std_logic;
    Cout : out std_logic
);
end ENTITY full_adder;

architecture behavioral of full_adder is
begin
    -- Sum output: D = A ⊕ B ⊕ Cin
    D    <= A xor B xor Cin;
    
    -- Carry output: Cout = (A · B) + (Cin · (A ⊕ B))
    Cout <= (A and B) or (Cin and (A xor B));
end architecture behavioral;
