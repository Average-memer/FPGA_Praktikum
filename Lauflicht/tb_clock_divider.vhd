library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_clock_divider is
end tb_clock_divider;

architecture sim of tb_clock_divider is
	constant CLK_PERIOD : time := 20 ns; -- 50 MHz input clock
	constant TB_N       : integer := 4;  -- reduced N for simulation

	signal clk_in            : std_logic := '0';
	signal rst               : std_logic := '0';
	signal start_stop_button : std_logic := '0';
	signal slower_button     : std_logic := '0';
	signal clk_out           : std_logic;
	signal counter_out       : unsigned(13 downto 0);

	signal sim_done : boolean := false;
begin
	uut : entity work.clock_divider
		generic map (
			N => TB_N
		)
		port map (
			clk_in            => clk_in,
			rst_in               => rst,
			start_stop_button_in => start_stop_button,
			slower_button_in     => slower_button,
			clk_out           => clk_out,
			counter_out       => counter_out
		);

	-- 50 MHz clock generator
	clk_proc : process
	begin
		while not sim_done loop
			clk_in <= '0';
			wait for CLK_PERIOD / 2;
			clk_in <= '1';
			wait for CLK_PERIOD / 2;
		end loop;
		wait;
	end process;

	-- Stimulus sequence
	stim_proc : process
	begin
		-- 1. Initial reset (spanning both clk_in = '0' and clk_in = '1')
		rst               <= '1';
		start_stop_button <= '0';
		slower_button     <= '0';
		wait for 45 ns;
		rst <= '0';

		-- 2. Idle run after reset
		wait for 20 * CLK_PERIOD;

		-- 3. Toggle start/stop button
		start_stop_button <= '1';
		wait for 2 * CLK_PERIOD;
		start_stop_button <= '0';
		wait for 35 * CLK_PERIOD;

		-- 4. Single-cycle slower button press
		slower_button <= '1';
		wait for 1 * CLK_PERIOD;
		slower_button <= '0';
		wait for 40 * CLK_PERIOD;

		-- 5. Multi-cycle slower button press
		slower_button <= '1';
		wait for 3 * CLK_PERIOD;
		slower_button <= '0';
		wait for 40 * CLK_PERIOD;

		-- 6. Toggle start/stop button again
		start_stop_button <= '1';
		wait for 2 * CLK_PERIOD;
		start_stop_button <= '0';
		wait for 20 * CLK_PERIOD;

		-- 7. Mid-operation reset
		rst <= '1';
		wait for 2 * CLK_PERIOD;
		rst <= '0';
		wait for 10 * CLK_PERIOD;

		-- 8. End simulation
		sim_done <= true;
		wait;
	end process;
end architecture sim;
