library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 1-bit Full Adder Entity
entity full_adder_1bit is
    Port (
        A    : in  std_logic;
        B    : in  std_logic;
        Cin  : in  std_logic;
        S    : out std_logic;
        Cout : out std_logic
    );
end full_adder_1bit;

-- Dataflow Architecture
architecture Dataflow of full_adder_1bit is
begin
    -- Sum: S = A ⊕ B ⊕ Cin
    S    <= A xor B xor Cin;
    
    -- Carry Out: Cout = (A · B) + (Cin · (A ⊕ B))
    Cout <= (A and B) or (Cin and (A xor B));
end Dataflow;
