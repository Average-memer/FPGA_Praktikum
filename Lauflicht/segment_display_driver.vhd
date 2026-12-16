library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity segment_display_driver is
	port(
		clk : in std_logic;
		rst : in std_logic;
		num_in : in std_logic_vector(3 downto 0);
		
		segments_out : out std_logic_vector(6 downto 0)
	);
end segment_display_driver;

architecture impl of segment_display_driver is
	signal segments_internal : std_logic_vector(6 downto 0); --we have to invert the signal before it gets output, this is a placeholder for that
begin
	process(clk, rst, num_in)
	begin
		if rising_edge(clk) then
			if rst = '1' then
				segments_internal <= "1111111"; -- all segments off
			else
				case num_in is
					--digits are defined left to right ("A" segment is lsb) also all bits are inverted -> 0 = on
					when "0000" => segments_internal <= "1000000"; -- 0
					when "0001" => segments_internal <= "1111001"; -- 1
					when "0010" => segments_internal <= "0100100"; -- 2
					when "0011" => segments_internal <= "0110000"; -- 3
					when "0100" => segments_internal <= "0011001"; -- 4
					when "0101" => segments_internal <= "0010010"; -- 5
					when "0110" => segments_internal <= "0000010"; -- 6
					when "0111" => segments_internal <= "1111000"; -- 7
					when "1000" => segments_internal <= "0000000"; -- 8
					when "1001" => segments_internal <= "0010000"; -- 9
					when others => segments_internal <= "1001001"; -- b,c,e,f on
				end case;
			end if;
		end if;
	end process;
	segments_out <= segments_internal;
end impl;