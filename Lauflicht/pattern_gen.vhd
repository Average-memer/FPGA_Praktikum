library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pattern_gen is
	generic(
	    N_LED : integer := 25 --there are 26 led but I am lazy
	);
	Port(
		clk : in std_logic; --the full speed clock for housekeeping
		shift_clk, rst : in std_logic; --my divided down clock for shifting
		load_pattern_button_in : in std_logic;
		buttons : in std_logic_vector(17 downto 0); --the button vector
		
		leds : out std_logic_vector(N_LED downto 0); --this will connect to the leds, of which there are 26
		bounce_count_out : out unsigned(13 downto 0) --counts every bounce
	);
end pattern_gen;

architecture impl of pattern_gen is
	signal going_right : std_logic := '1'; --cycling left to right is the default. right = 1, left = 0
	signal shift_register : std_logic_vector(N_LED downto 0) := (others => '0'); --this holds the state of my LEDs
	signal bounce_count : unsigned(13 downto 0) := (others => '0');
	
	signal load_pattern_last : std_logic := '0';
	signal load_pattern_puls : std_logic := '0';
	
begin
	process(clk, rst)
	begin	
		if rising_edge(clk) then
			if rst = '1' then
				going_right <= '1'; --going right is the default state
				shift_register <= (shift_register'high => '1' , others => '0'); --reset to one dot at left
				bounce_count <= (others => '0');
			else
				load_pattern_last <= load_pattern_button_in;
				--implement loading of pattern
				if load_pattern_puls = '1' then 
					shift_register <= (N_LED downto 18 => '0') & buttons; --shift pattern into the left half of the leds
				elsif shift_clk = '1' then --the slow clock creates "high" pulses which last one clock period of the global clock
					--first detect if we are on the edges of the led array. 
					--when going right and the rightmost led is on, we flip to moving left and shift left
					--when going left and the leftmost led is on, we flip to moving right and shift right
					--else just shift right/left
					if going_right = '1' and shift_register(0) = '1' then
						going_right <= '0'; --invert direction
						shift_register <= shift_register(N_LED-1 downto 0) & '0'; --invert direction and shift left
						bounce_count <= bounce_count + 1;
					elsif going_right = '1' then
						shift_register <= '0' & shift_register(N_LED downto 1); --shift left
					elsif going_right = '0' and shift_register(N_LED) = '1' then 
						going_right <= '1';
						shift_register <= '0' & shift_register(N_LED downto 1); --invert direction and shift right
						bounce_count <= bounce_count + 1;

					elsif going_right = '0' then
						shift_register <= shift_register(N_LED-1 downto 0) & '0'; --shift right
					end if;
				end if;
			end if;	
		end if;
	end process;
	load_pattern_puls <= load_pattern_last and not load_pattern_button_in;
	leds <= shift_register; --async writing to leds
	bounce_count_out <= bounce_count;
end impl;