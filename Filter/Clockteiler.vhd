library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Clockteiler is 
	Port(
		fast_clk, rst : in std_logic;
		slow_clk : out std_logic
	);
end Clockteiler;

architecture impl of Clockteiler is
	signal counter : natural range 0 to 24:= 0; --Zähler
	signal tmp : std_logic := '0'; --use to generate output pulse
begin
	process(fast_clk)
	begin
		if rising_edge(fast_clk) then
			tmp <= '0';
			if rst = '1' then 
				counter <= 0; --reset counter
				tmp <= '0';
			else
				counter <= counter + 1;
				if counter = 24 then --vergleiche mit 24 da erst im nächsten Durchlauf des Prozesses der Wert von tmp aktualisiert wird.
					counter <= 0;
					tmp <= '1'; --das Signal wird beim nächsten Takt direkt wieder auf 0 gesetzt -> langsame Clock
				end if;
			end if;
		end if;
	end process;
	slow_clk <= tmp; --gebe Clock-Signal asynchron aus
end impl;
