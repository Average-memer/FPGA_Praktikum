library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity double_dabble is 
	Port(
		clk, rst : in std_logic;
		decimal : in unsigned(13 downto 0);
		
		BCD_ones : out std_logic_vector(3 downto 0);
		BCD_tens : out std_logic_vector(3 downto 0);
		BCD_hundreds : out std_logic_vector(3 downto 0);
		BCD_thousands : out std_logic_vector(3 downto 0)
	);
	
end double_dabble;

architecture impl of double_dabble is
	signal reg : unsigned(29 downto 0) :=  (others => '0');--14 + 4*4 = 30 bit wide register
	signal counter : unsigned(13 downto 0) := (others => '0'); --an n bit number has to be shifted n times in order o complete the conversion
	signal buffered_out : unsigned(29 downto 0) :=  (others => '0');
begin
	process(clk, rst) 
		variable temp_reg : unsigned(29 downto 0); --using a variable makes sure the results in a process update instantly
	begin
		if rising_edge(clk) then
			if rst = '1' then
            reg(13 downto 0)  <= decimal;
            reg(29 downto 14) <= (others => '0');
            counter           <= (others => '0');
			else
				if counter > 13 then --this number has been fully converted
					buffered_out <= reg;
					reg(13 downto 0)  <= decimal;
					reg(29 downto 14) <= (others => '0');
					counter           <= (others => '0');
				else
					temp_reg := reg;
				--before shifting check if each block is above 4. In that case add 3 
					if temp_reg(29 downto 26) > 4 then
						temp_reg(29 downto 26) := temp_reg(29 downto 26) + 3;
					end if;
					if temp_reg(25 downto 22) > 4 then
						temp_reg(25 downto 22) := temp_reg(25 downto 22) + 3;
					end if;
					if temp_reg(21 downto 18) > 4 then
						temp_reg(21 downto 18) := temp_reg(21 downto 18) + 3;
					end if;
					if temp_reg(17 downto 14) > 4 then
						temp_reg(17 downto 14) := temp_reg(17 downto 14) + 3;
					end if;
					--shift left
					reg(29 downto 0) <= temp_reg(28 downto 0) & '0';
					--increment counter. After 14 iterations all bits from the input will have been shifted through and the final result be available
					counter <= counter + 1;
				end if;
			end if;
		end if;
 	end process;
	BCD_ones <= std_logic_vector(buffered_out(17 downto 14));
	BCD_tens <= std_logic_vector(buffered_out(21 downto 18));
	BCD_hundreds <= std_logic_vector(buffered_out(25 downto 22));
	BCD_thousands <= std_logic_vector(buffered_out(29 downto 26));

end impl;