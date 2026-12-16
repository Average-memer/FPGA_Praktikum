library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Bandsperre_tb is
end entity Bandsperre_tb;

architecture sim of Bandsperre_tb is

    -- Timing constants
    constant CLK_PERIOD  : time := 20 ns;   -- 50 MHz clock (adjust to match your target sample/clock rate)
    constant SETTLE_TIME : time := 200 ns;  -- Delay before rising edges to allow the circuit to settle
    constant INPUT_DELAY : time := 5 ns;    -- Offset after rising clock edge to avoid delta-cycle/setup races

    -- Data width matching Bandsperre generic (14-bit: 13 downto 0)
    constant DATA_WIDTH  : integer := 13;

    -- Stimulus amplitude (14-bit signed range: -8192 to +8191)
    constant AMPLITUDE   : integer := 8191;

    -- DUT component matching Bandsperre ports (compatible with both RTL and gate-level .vho)
    component Bandsperre is
        port (
            clk    : in  std_logic;
            rst    : in  std_logic;
            adc_in : in  std_logic_vector(DATA_WIDTH downto 0);
            y      : out std_logic_vector(DATA_WIDTH downto 0)
        );
    end component;

    -- Testbench signals
    signal clk      : std_logic := '0';
    signal rst      : std_logic := '1';
    signal adc_in   : std_logic_vector(DATA_WIDTH downto 0) := (others => '0');
    signal y        : std_logic_vector(DATA_WIDTH downto 0);
    signal sim_done : boolean := false;

begin

    -- Instantiate Device Under Test (DUT)
    dut : Bandsperre
        port map (
            clk    => clk,
            rst    => rst,
            adc_in => adc_in,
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
        -- 1. Assert synchronous active-high reset
        rst    <= '1';
        adc_in <= (others => '0');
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
        -- Expected y_unoffset: +4095, 0, +4095, 0 ...
        -- Expected y (offset binary / unsigned): 12287, 8192, 12287, 8192 ...
        report "Applying Dirac pulse" severity note;
        adc_in <= std_logic_vector(to_signed(AMPLITUDE, DATA_WIDTH + 1));
        wait until rising_edge(clk);
        wait for INPUT_DELAY;
        adc_in <= (others => '0');

        -- 4. Wait for impulse response to finish and circuit to settle
        wait for SETTLE_TIME;
        wait until rising_edge(clk);
        wait for INPUT_DELAY;

        -- 5. Unit step function
        -- Expected y_unoffset: +4095, +4095, +8190, +8190 ... (DC passes)
        -- Expected y (offset binary / unsigned): 12287, 12287, 16382, 16382 ...
        report "Applying unit step" severity note;
        adc_in <= std_logic_vector(to_signed(AMPLITUDE, DATA_WIDTH + 1));
        wait for 20 * CLK_PERIOD;

        -- 6. End simulation
        report "Simulation completed successfully." severity note;
        sim_done <= true;
        wait;
    end process stim_proc;

end architecture sim;
