library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clock_divider is
	generic(
	    N : integer := 27
	);

	Port(
		clk_in : in std_logic; --input clock signal at 50MHz
		rst_in : in std_logic; --reset
		start_stop_button_in : in std_logic;
		slower_button_in : in std_logic;
		
		clk_out : out std_logic := '0'; --scaled clock signal
		counter_out : out unsigned(13 downto 0) := (others => '0')
	);
end clock_divider;


architecture impl of clock_divider is --divides the clock to 1/2^n times the input frequency and fires a 1-clock long pulse (at global-clock times) every time the slower clock would fire
	signal counter : unsigned(N downto 0); --this is our binary counter
	signal toggle_run : std_logic := '0';
	signal current_state : std_logic; --the slower clock
	signal last_state : std_logic := '0'; --placeholder for edge detector
	signal divisor : std_logic_vector(N downto 0); --28 stage clock division (down to 0.2Hz)
	
	signal start_stop_last : std_logic := '1';
	signal slower_last : std_logic := '1';
	signal start_stop_puls : std_logic := '0';
	signal slower_puls : std_logic := '0';
	
	signal modifier_used : std_logic := '0';

begin 

	process(clk_in, rst_in)
	begin
		if rising_edge(clk_in) then
			if rst_in = '1' then
				--we only have to reset the counter as we AND it with our selector asynchronously
				counter <= (others => '0'); --write zeros to the entire vector
				divisor <= (20 => '1', others => '0');
				start_stop_last <= '1';
				slower_last <= '1';
				modifier_used <= '0';
				toggle_run <= '0';
			else
				start_stop_last <= start_stop_button_in;
				slower_last <= slower_button_in; 
				counter <= counter + 1; --on every clock cycle increment the clock
				if slower_puls = '1' then --handle speed changes, guard against setting divisor to zero and freezing the clock
					if start_stop_button_in = '0' then --check if modifier button is held
						if divisor(0) = '0' then--guard against shifting below zero and freezing the clock
							divisor <= '0' & divisor(N downto 1);
						end if;
						modifier_used <= '1'; --remember that we just made the signal faster, so we don't start/stop accidentally
					else --we don't hold the modifier key, normal behaviour                   
						if divisor(N) = '0' then --guard against overshifting, if the highest bit is one don't go slower
							divisor <= divisor(N-1 downto 0) & '0';
                  end if;
               end if;
				end if;
				if start_stop_puls = '1' then
					if modifier_used = '0' then
					  toggle_run <= not toggle_run;
					end if;
				modifier_used <= '0';			
				end if;
			
				last_state <= current_state;
			end if;
		end if;
	end process;
	current_state <= '1' when (counter and unsigned(divisor)) /= 0 else '0';
	start_stop_puls <= start_stop_button_in and not start_stop_last; --rising edge detector, should fire when the button is released
	slower_puls <= slower_last and not slower_button_in;
	--asynchronous clock output. we count up in the process but output the clock at the same time
	clk_out <= (current_state and not last_state) and toggle_run; --basically a poor mans rising edge detector. if the current state is high and it was low in the last clock cycle it will output one
	--afterwards the current and previous state are both high, so it will be low again.
end impl;