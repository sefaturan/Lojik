-------------------------------------------------------
-- Project: EHB205 Logic Design Homework 1
-- File: OR_gate_tb.vhd
-- Description: Stimulus for 0ns to 60ns simulation
-------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity OR_gate_tb is
-- Testbench entities are empty
end OR_gate_tb;

architecture Simulation of OR_gate_tb is

    -- Connect the OR_gate component
    component OR_gate
    Port ( A : in std_logic; B : in std_logic; F : out std_logic );
end component;

    -- Signal declarations
signal sig_A : std_logic := '0';
signal sig_B : std_logic := '0';
signal sig_F : std_logic;

begin

    -- UUT (Unit Under Test) instantiation
    UUT: OR_gate port map (
        A => sig_A,
        B => sig_B,
        F => sig_F
    );

    -- Simulation timing: Changes every 15ns
    stim_proc: process
    begin
        -- 0ns to 15ns
        sig_A <= '0'; sig_B <= '0';
        wait for 15 ns;

        -- 15ns to 30ns
        sig_A <= '0'; sig_B <= '1';
        wait for 15 ns;

        -- 30ns to 45ns
        sig_A <= '1'; sig_B <= '0';
        wait for 15 ns;

        -- 45ns to 60ns
        sig_A <= '1'; sig_B <= '1';
        wait for 15 ns;

        wait; -- Stops the simulation
    end process;

end Simulation;