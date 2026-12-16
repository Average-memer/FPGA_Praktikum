library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Bandpass is 
	generic(
		DATA_WIDTH : integer := 13 --all numbers are 14 bit wide
	);
	Port(
		clk, rst : in std_logic;
		adc_in : in std_logic_vector(DATA_WIDTH downto 0); --input, comes as two's complement
		y : out std_logic_vector(DATA_WIDTH downto 0) --output, must be in offset binary
	);
end Bandpass;

architecture impl of Bandpass is
	signal reg_1 : signed(DATA_WIDTH downto 0) := (others => '0'); --register after input
	signal reg_2 : signed(DATA_WIDTH downto 0) := (others => '0'); --register after first register
	signal y_unoffset : signed(DATA_WIDTH downto 0) := (others => '0'); --value pre conversion to offset binary
begin
	process(clk)
	begin
		if rising_edge(clk) then
			if rst = '1' then 
				reg_1 <= (others => '0'); 
				reg_2 <= (others => '0');
				y_unoffset <= (others => '0');
			else
				reg_1 <= signed(adc_in); --shift values through registers
				reg_2 <= reg_1; 
				
				y_unoffset <= 0 - shift_right(signed(adc_in), 1) + shift_right(reg_2, 1); --+ reg_1 * 0 omitted. Shifting right divides by 2, subtract from zero to get -0.5*x.
			end if;
		end if;
	end process;
	y <= std_logic_vector((not y_unoffset(DATA_WIDTH)) & y_unoffset(DATA_WIDTH-1 downto 0)); --invert first bit to convert two's complement to offset binary
end impl;