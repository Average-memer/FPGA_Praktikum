library ieee;
use ieee.std_logic_1164.all;

entity faltungscodierer_vhdl is
	port(
	clk: in std_logic; --Clock
	x: in std_logic; --zu codierende Daten
	reset: in std_logic; --reset aller Speicher und des Ausgangs
	
	y: out std_logic_vector(1 downto 0) := (others => '0') --der Ausgangsvektor (y_0, y_1)
	);

end faltungscodierer_vhdl;

architecture impl of faltungscodierer_vhdl is
	subtype t_State is std_logic_vector(1 downto 0); --definiere einen Typ, welcher meinen Codierer-Zustand hält. 
	signal State : t_State := "00"; --Instanz meines Zustands
	signal y_0, y_1 : std_logic := '0'; --Platzhalter zum rechnen?
	
	signal temp_produkt_0, temp_produkt_1 : std_logic_vector(2 downto 0); --Platzhalter für die Berechnung der Ausgabewerte
	
	constant generator_0 : std_logic_vector(2 downto 0) := "101"; --ie Koeffizienten des Generatorpolynoms für y_0
	constant generator_1 : std_logic_vector(2 downto 0) := "111"; --ie Koeffizienten des Generatorpolynoms für y_1
begin
	process (clk, reset) begin
		if rising_edge(clk) then
			if reset = '1' then
				state <= "00";
			else
				--Der State wird aktualisiert indem der State nach rechts geshifter und das x von links reingeschoben wird.
				State <= x & State(1);
			end if;
		end if;
	end process;
	temp_produkt_0 <= (x & State) and generator_0;
	y_0 <= temp_produkt_0(2) xor temp_produkt_0(1) xor temp_produkt_0(0); --Tatsächlich den Ausgabewert berechnen und schreiben
	
	temp_produkt_1 <= (x & State) and generator_1;
	y_1 <= temp_produkt_1(2) xor temp_produkt_1(1) xor temp_produkt_1(0);
	y <= y_0 & y_1;
end impl;