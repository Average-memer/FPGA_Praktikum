library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Lauflicht is
	generic(
	    N : integer := 27
	);
	port(
		clk : in std_logic;
		
		pattern_buttons_in : in std_logic_vector(17 downto 0); --button vector for the pattern
		LEDS_out : out std_logic_vector(25 downto 0);
		seven_segments_out : out std_logic_vector(27 downto 0); --this vector connects to the number display
		
		rst_button_in : in std_logic; --technically mapped to a button
		load_pattern_button_in : in std_logic; --the button for loading the pattern
		start_stop_button_in : in std_logic;
		slower_button_in : in std_logic --this button makes the speed slower
	);
end Lauflicht;

architecture impl of Lauflicht is
	signal divided_clk : std_logic; --this transports my slower clock
	signal counter_wire : unsigned(13 downto 0); --count how often the pattern has bounced around, max of 9999 but holds 14 bit -> 16384
	signal rst : std_logic := '0';
	
	signal ones_vector : std_logic_vector(3 downto 0); --holds the BCD representation of the ones
	signal tens_vector : std_logic_vector(3 downto 0); --holds the BCD representation of the ones
	signal hundreds_vector : std_logic_vector(3 downto 0); --holds the BCD representation of the ones
	signal thousands_vector : std_logic_vector(3 downto 0); --holds the BCD representation of the ones

begin
	pattern_generator : entity work.pattern_gen
		port map( --links die ports der Entity, rechts die der top-level entity
			clk => clk,
			rst => rst,
			buttons => pattern_buttons_in,
			load_pattern_button_in => load_pattern_button_in,
			shift_clk => divided_clk,
			leds => LEDS_out,
			bounce_count_out => counter_wire
		);
	
	clock_divider : entity work.clock_divider
		port map(
			clk_in => clk,
			rst_in => rst,
			start_stop_button_in => start_stop_button_in,
			slower_button_in => slower_button_in,
			
			clk_out => divided_clk
		);
	double_dabble : entity work.double_dabble
		port map(
			clk => clk,
			rst => rst,
			BCD_ones => ones_vector,
			BCD_tens => tens_vector,
			BCD_hundreds => hundreds_vector,
			BCD_thousands => thousands_vector,
			decimal => counter_wire
		);
	
	ones_led_driver : entity work.segment_display_driver port map(clk => clk, rst => rst, num_in => ones_vector, segments_out => seven_segments_out(6 downto 0));
	tens_led_driver : entity work.segment_display_driver port map(clk => clk, rst => rst, num_in => tens_vector, segments_out => seven_segments_out(13 downto 7));
	hundreds_led_driver : entity work.segment_display_driver port map(clk => clk, rst => rst, num_in => hundreds_vector, segments_out => seven_segments_out(20 downto 14));
	thousands_led_driver : entity work.segment_display_driver port map(clk => clk, rst => rst, num_in => thousands_vector, segments_out => seven_segments_out(27 downto 21));

	-- DE2-115 KEY buttons are active-low ('0' when pressed, '1' when released);
	-- invert and synchronize rst_button_in to active-high internal rst.
	process(clk)
	begin
		if rising_edge(clk) then
			if rst_button_in = '0' then
				rst <= '1';
			else
				rst <= '0';
			end if;
		end if;
	end process;	
end architecture impl;