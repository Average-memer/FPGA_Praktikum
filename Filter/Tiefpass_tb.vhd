library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Tiefpass_tb is
end entity Tiefpass_tb;

architecture sim of Tiefpass_tb is

    -- Timing constants
    constant CLK_PERIOD  : time := 20 ns;   -- 50 MHz clock (adjust to match your target sample/clock rate)
    constant SETTLE_TIME : time := 200 ns;  -- Delay before rising edges to allow the circuit to settle
    constant INPUT_DELAY : time := 5 ns;    -- Offset after rising clock edge to avoid delta-cycle/setup races

    -- Stimulus amplitude (14-bit signed range: -8192 to +8191)
    -- 4096 (0x1000) is half full-scale and keeps filter outputs easy to verify by hand
    constant AMPLITUDE   : integer := 8191;

    -- DUT component matching Tiefpass.bdf ports
    component Tiefpass is
        port (
            clk    : in  std_logic;
            rst    : in  std_logic;
            ADC_in : in  std_logic_vector(13 downto 0);
            y      : out std_logic_vector(13 downto 0)
        );
    end component;

    -- Testbench signals
    signal clk      : std_logic := '0';
    signal rst      : std_logic := '1';
    signal ADC_in   : std_logic_vector(13 downto 0) := (others => '0');
    signal y        : std_logic_vector(13 downto 0);
    signal sim_done : boolean := false;

begin

    -- Instantiate Device Under Test (DUT)
    dut : Tiefpass
        port map (
            clk    => clk,
            rst    => rst,
            ADC_in => ADC_in,
            y      => y
        );

    -- Clock generator
    clk_proc : process
    begin
        while not sim_done loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process clk_proc;

    -- Stimulus process: Reset -> Settling -> Dirac Pulse -> Settling -> Unit Step
    stim_proc : process
    begin
        -- 1. Assert asynchronous active-high reset (connected to LPM_FF aclr)
        rst    <= '1';
        ADC_in <= (others => '0');
        wait for 3 * CLK_PERIOD;

        -- Release reset slightly after a rising clock edge
        wait until rising_edge(clk);
        wait for INPUT_DELAY;
        rst <= '0';

        -- 2. Wait for circuit to settle before applying the Dirac pulse
        wait for SETTLE_TIME;
        wait until rising_edge(clk);
        wait for INPUT_DELAY;

        -- 3. Dirac pulse (single clock-cycle impulse)
        report "Applying Dirac pulse" severity note;
        ADC_in <= std_logic_vector(to_signed(AMPLITUDE, 14));
        wait until rising_edge(clk);
        wait for INPUT_DELAY;
        ADC_in <= (others => '0');

        -- 4. Wait for impulse response to finish and circuit to settle
        wait for SETTLE_TIME;
        wait until rising_edge(clk);
        wait for INPUT_DELAY;

        -- 5. Unit step function
        report "Applying unit step" severity note;
        ADC_in <= std_logic_vector(to_signed(AMPLITUDE, 14));
        wait for 20 * CLK_PERIOD;

        -- 6. End simulation
        report "Simulation completed successfully." severity note;
        sim_done <= true;
        wait;
    end process stim_proc;

end architecture sim;
