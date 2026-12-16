library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_pattern_gen is
end tb_pattern_gen;

architecture sim of tb_pattern_gen is
	constant CLK_PERIOD : time := 20 ns; -- 50 MHz system clock
	constant TB_N_LED   : integer := 25;

	signal clk              : std_logic := '0';
	signal shift_clk        : std_logic := '0';
	signal rst              : std_logic := '0';
	signal load_pattern     : std_logic := '0';
	signal buttons          : std_logic_vector(17 downto 0) := (others => '0');
	signal leds             : std_logic_vector(TB_N_LED downto 0);
	signal bounce_count_out : unsigned(13 downto 0);

	signal sim_done : boolean := false;
begin
	uut : entity work.pattern_gen
		generic map (
			N_LED => TB_N_LED
		)
		port map (
			clk              => clk,
			shift_clk        => shift_clk,
			rst              => rst,
			load_pattern_button_in     => load_pattern,
			buttons          => buttons,
			leds             => leds,
			bounce_count_out => bounce_count_out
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
		-- 1. Initial reset
		rst          <= '1';
		load_pattern <= '0';
		shift_clk    <= '0';
		buttons      <= (others => '0');
		wait for 3 * CLK_PERIOD;
		rst <= '0';
		wait for 2 * CLK_PERIOD;

		-- 2. Default single-dot shifting and bouncing across all 26 LEDs
		for i in 1 to 65 loop
			shift_clk <= '1';
			wait for CLK_PERIOD;
			shift_clk <= '0';
			wait for 3 * CLK_PERIOD;
		end loop;

		-- 3. Pattern loading from switch inputs
		buttons      <= "000000000000010110";
		load_pattern <= '1';
		wait for 2 * CLK_PERIOD;
		load_pattern <= '0';
		wait for 2 * CLK_PERIOD;

		-- 4. Shift loaded pattern
		for i in 1 to 65 loop
			shift_clk <= '1';
			wait for CLK_PERIOD;
			shift_clk <= '0';
			wait for 3 * CLK_PERIOD;
		end loop;

		-- 5. Final reset check and a few shift pulses
		rst <= '1';
		wait for 2 * CLK_PERIOD;
		rst <= '0';
		for i in 1 to 5 loop
			shift_clk <= '1';
			wait for CLK_PERIOD;
			shift_clk <= '0';
			wait for 3 * CLK_PERIOD;
		end loop;

		-- 6. End simulation
		sim_done <= true;
		wait;
	end process;
end architecture sim;
