library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity All_filter_tb is
end entity All_filter_tb;

architecture sim of All_filter_tb is

    -- Timing constants
    constant CLK_PERIOD  : time := 20 ns;   -- 50 MHz clock (adjust to match your target sample/clock rate)
    constant SETTLE_TIME : time := 200 ns;  -- Delay before stimuli to allow the circuit to settle
    constant INPUT_DELAY : time := 5 ns;    -- Offset after rising clock edge to avoid delta-cycle/setup races

    -- Stimulus amplitude (14-bit signed range: -8192 to +8191)
    constant AMPLITUDE   : integer := 8191;

    -- Filter names for simulation log messages
    type filter_name_array is array (0 to 3) of string(1 to 9);
    constant FILTER_NAMES : filter_name_array := (
        0 => "Low-pass ",
        1 => "High-pass",
        2 => "Band-pass",
        3 => "Band-stop"
    );

    -- DUT component matching All_filter.bdf ports
    component All_filter is
        port (
            clk    : in  std_logic;
            rst    : in  std_logic;
            ADC_in : in  std_logic_vector(13 downto 0);
            sel    : in  std_logic_vector(1 downto 0);
            y      : out std_logic_vector(13 downto 0);
            LED    : out std_logic_vector(1 downto 0)
        );
    end component;

    -- Testbench signals
    signal clk      : std_logic := '0';
    signal rst      : std_logic := '1';
    signal ADC_in   : std_logic_vector(13 downto 0) := (others => '0');
    signal sel      : std_logic_vector(1 downto 0)  := (others => '0');
    signal y        : std_logic_vector(13 downto 0);
    signal LED      : std_logic_vector(1 downto 0);
    signal sim_done : boolean := false;

begin

    -- Instantiate Device Under Test (DUT)
    dut : All_filter
        port map (
            clk    => clk,
            rst    => rst,
            ADC_in => ADC_in,
            sel    => sel,
            y      => y,
            LED    => LED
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

    -- Stimulus process: sequentially test all 4 filters
    -- 0 ("00") = Low-pass, 1 ("01") = High-pass, 2 ("10") = Band-pass, 3 ("11") = Band-stop
    -- Each filter receives: Reset -> Settling -> Dirac Pulse -> Settling -> Unit Step
    stim_proc : process
        variable sel_vec : std_logic_vector(1 downto 0);
    begin
        for filter_idx in 0 to 3 loop
            sel_vec := std_logic_vector(to_unsigned(filter_idx, 2));

            -- 1. Select active filter and assert active-high reset to clear all filter states
            report "=== Selecting filter " & integer'image(filter_idx) &
                   " (" & FILTER_NAMES(filter_idx) & ") ===" severity note;
            sel    <= sel_vec;
            rst    <= '1';
            ADC_in <= (others => '0');
            wait for 3 * CLK_PERIOD;

            -- Verify that the LED output reflects the currently selected filter
            assert LED = sel_vec
                report "LED mismatch for filter " & integer'image(filter_idx)
                severity error;

            -- Release reset slightly after a rising clock edge
            wait until rising_edge(clk);
            wait for INPUT_DELAY;
            rst <= '0';

            -- 2. Wait for circuit to settle before applying the Dirac pulse
            wait for SETTLE_TIME;
            wait until rising_edge(clk);
            wait for INPUT_DELAY;

            -- 3. Dirac pulse (single clock-cycle impulse)
            report "Applying Dirac pulse to " & FILTER_NAMES(filter_idx) severity note;
            ADC_in <= std_logic_vector(to_signed(AMPLITUDE, 14));
            wait until rising_edge(clk);
            wait for INPUT_DELAY;
            ADC_in <= (others => '0');

            -- 4. Wait for impulse response to finish and circuit to settle
            wait for SETTLE_TIME;
            wait until rising_edge(clk);
            wait for INPUT_DELAY;

            -- 5. Unit step function
            report "Applying unit step to " & FILTER_NAMES(filter_idx) severity note;
            ADC_in <= std_logic_vector(to_signed(AMPLITUDE, 14));
            wait for 20 * CLK_PERIOD;

            -- Clear input before switching to the next filter
            wait until rising_edge(clk);
            wait for INPUT_DELAY;
            ADC_in <= (others => '0');
        end loop;

        -- 6. End simulation
        report "All filter simulations completed successfully." severity note;
        sim_done <= true;
        wait;
    end process stim_proc;

end architecture sim;
