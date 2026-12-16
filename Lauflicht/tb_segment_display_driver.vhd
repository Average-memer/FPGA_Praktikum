library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_segment_display_driver is
end tb_segment_display_driver;

architecture sim of tb_segment_display_driver is
	constant CLK_PERIOD : time := 20 ns; -- 50 MHz system clock

	signal clk          : std_logic := '0';
	signal rst          : std_logic := '0';
	signal num_in       : std_logic_vector(3 downto 0) := (others => '0');
	signal segments_out : std_logic_vector(6 downto 0);

	signal sim_done : boolean := false;
begin
	uut : entity work.segment_display_driver
		port map (
			clk          => clk,
			rst          => rst,
			num_in       => num_in,
			segments_out => segments_out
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
		rst    <= '1';
		num_in <= "0000";
		wait for 2 * CLK_PERIOD;
		rst <= '0';

		-- 2. Sweep all 4-bit input values from 0 to 15
		for i in 0 to 15 loop
			num_in <= std_logic_vector(to_unsigned(i, 4));
			wait for 3 * CLK_PERIOD;
		end loop;

		-- 3. Reset during non-zero display
		num_in <= "1000";
		wait for 2 * CLK_PERIOD;
		rst <= '1';
		wait for 2 * CLK_PERIOD;
		rst <= '0';
		wait for 2 * CLK_PERIOD;

		-- 4. End simulation
		sim_done <= true;
		wait;
	end process;
end architecture sim;
