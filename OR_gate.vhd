-------------------------------------------------------
-- Project: EHB205 Logic Design Homework 1
-- File: OR_gate.vhd
-- Description: 2-input OR gate implementation
-------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity OR_gate is
    Port (
        A : in  std_logic;
        B : in  std_logic;
        F : out std_logic
    );
end OR_gate;

architecture Behavioral of OR_gate is
begin
    -- Logic: F outputs '1' if A or B is high
    F <= A or B;
end Behavioral;