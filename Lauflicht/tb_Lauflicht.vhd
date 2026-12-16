library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_Lauflicht is
end tb_Lauflicht;

architecture sim of tb_Lauflicht is
	constant CLK_PERIOD : time := 20 ns; -- 50 MHz board clock
	constant TB_N       : integer := 4;  -- reduced N for simulation

	signal clk                    : std_logic := '0';
	signal pattern_buttons_in     : std_logic_vector(17 downto 0) := (others => '0');
	signal LEDS_out               : std_logic_vector(25 downto 0);
	signal seven_segments_out     : std_logic_vector(27 downto 0);
	signal rst_button_in          : std_logic := '1';
	signal load_pattern_button_in : std_logic := '1';
	signal start_stop_button_in   : std_logic := '1';
	signal slower_button_in       : std_logic := '1';

	signal sim_done : boolean := false;
begin
	uut : entity work.Lauflicht
		generic map (
			N => TB_N
		)
		port map (
			clk                    => clk,
			pattern_buttons_in     => pattern_buttons_in,
			LEDS_out               => LEDS_out,
			seven_segments_out     => seven_segments_out,
			rst_button_in          => rst_button_in,
			load_pattern_button_in => load_pattern_button_in,
			start_stop_button_in   => start_stop_button_in,
			slower_button_in       => slower_button_in
		);

	-- 50 MHz clock generator
	clk_proc : process
	begin
		while not sim_done loop
			clk <= '0';
			wait for CLK_PERIOD / 2;
			clk <= '1';
			wait for CLK_PERIOD / 2;
		end loop;
		wait;
	end process;

	-- Stimulus sequence
	stim_proc : process
	begin
		-- 1. Initialize inputs and apply initial active-low reset pulse
		pattern_buttons_in     <= (others => '0');
		load_pattern_button_in <= '1';
		start_stop_button_in   <= '1';
		slower_button_in       <= '1';
		rst_button_in          <= '0';
		wait for 3 * CLK_PERIOD;
		rst_button_in <= '1';

		-- 2. Observe post-reset state
		wait for 30 * CLK_PERIOD;

		-- 3. Pulse start/stop button (active-low)
		start_stop_button_in <= '0';
		wait for 2 * CLK_PERIOD;
		start_stop_button_in <= '1';
		wait for 60 * CLK_PERIOD;

		-- 4. Load custom switch pattern (active-low)
		pattern_buttons_in     <= "000000000000101101";
		load_pattern_button_in <= '0';
		wait for 2 * CLK_PERIOD;
		load_pattern_button_in <= '1';
		wait for 60 * CLK_PERIOD;

		-- 5. Pulse slower button (active-low)
		slower_button_in <= '0';
		wait for 2 * CLK_PERIOD;
		slower_button_in <= '1';
		wait for 60 * CLK_PERIOD;

		-- 6. Single-push reset pulse while running
		rst_button_in <= '0';
		wait for 2 * CLK_PERIOD;
		rst_button_in <= '1';
		wait for 20 * CLK_PERIOD;

		-- 7. End simulation
		sim_done <= true;
		wait;
	end process;
end architecture sim;
