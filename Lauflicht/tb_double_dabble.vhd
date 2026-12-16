library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_double_dabble is
end tb_double_dabble;

architecture sim of tb_double_dabble is
	constant CLK_PERIOD : time := 20 ns; -- 50 MHz system clock

	signal clk           : std_logic := '0';
	signal rst           : std_logic := '0';
	signal decimal       : unsigned(13 downto 0) := (others => '0');
	signal BCD_ones      : std_logic_vector(3 downto 0);
	signal BCD_tens      : std_logic_vector(3 downto 0);
	signal BCD_hundreds  : std_logic_vector(3 downto 0);
	signal BCD_thousands : std_logic_vector(3 downto 0);

	signal sim_done : boolean := false;
begin
	uut : entity work.double_dabble
		port map (
			clk           => clk,
			rst           => rst,
			decimal       => decimal,
			BCD_ones      => BCD_ones,
			BCD_tens      => BCD_tens,
			BCD_hundreds  => BCD_hundreds,
			BCD_thousands => BCD_thousands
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
		type int_array is array (natural range <>) of integer;
		constant TEST_VALUES : int_array := (7, 12, 45, 259, 1024, 9999);
	begin
		-- 1. Initial reset with 0
		decimal <= to_unsigned(0, 14);
		rst     <= '1';
		wait for 2 * CLK_PERIOD;
		rst <= '0';
		wait for 30 * CLK_PERIOD;

		-- 2. Dynamic input changes while rst = '0'
		decimal <= to_unsigned(1, 14);
		wait for 30 * CLK_PERIOD;
		decimal <= to_unsigned(2, 14);
		wait for 30 * CLK_PERIOD;

		-- 3. Conversion tests with a reset pulse per test value
		for i in TEST_VALUES'range loop
			decimal <= to_unsigned(TEST_VALUES(i), 14);
			rst     <= '1';
			wait for 2 * CLK_PERIOD;
			rst <= '0';
			wait for 30 * CLK_PERIOD;
		end loop;

		-- 4. End simulation
		sim_done <= true;
		wait;
	end process;
end architecture sim;
