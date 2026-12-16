library ieee;
use ieee.std_logic_1164.all;

entity faltungscodierer_tb is
--in meine Testbench geht nichts hinein oder hinaus
end entity faltungscodierer_tb;

architecture simulation of faltungscodierer_tb is
	signal tb_clock : std_logic := '0';
	signal tb_data : std_logic := '0';
	signal tb_reset : std_logic := '0';
	signal tb_output : std_logic_vector(1 downto 0) := "00";
	signal simulation_done: std_logic := '0';
begin 
	--erzeuge Instanz meines codierers:
	dut : entity work.faltungscodierer_vhdl
		port map( --verbinde die Porst meiner testbench mit dem codierer
			clk   => tb_clock,
			x     => tb_data,
			reset => tb_reset,
			y 		=> tb_output
		);
		
	clock_process: process
	begin
		while not simulation_done loop
			tb_clock <= '0';
            wait for 50 ns;
            tb_clock <= '1';
            wait for 50 ns;
        end loop;
        
        wait; -- Stoppt nun auch den Clock-Prozess dauerhaft
    end process;
	 
	-- definiere meinen Stimulus als process, also sequentielle logik:
	stimulus_process: process
		 variable shift_reg : std_logic_vector(7 downto 0) := x"B9"; --B9 = 10111001
		 variable bit_count : integer := 0;
	begin
		--zuerst reset des codierers:
		tb_reset <= '1';
		--warte indem wir bei einer steigenden flanke eine 0 in ein register schieben
		wait for 150ns;
		tb_reset <= '0';
		
	 -- Datenwechsel auf der steigenden Flanke, 
		while bit_count < 8 loop 
		wait until falling_edge(tb_clock); --wir müssen erst auf den Takt der Clock warten, sonst führt der simulator einfach alle schleifen "in einem Takt" durch
				tb_data <= shift_reg(7); -- MSB zuerst
				shift_reg := shift_reg(6 downto 0) & '0'; --"Schiebe" Das register indem die ersten 7 bits mit einer 0 am Ende konkateniert werden
				bit_count := bit_count + 1; --halte fest, wie viele bits wir schon geschrieben haben
		end loop;
		wait until rising_edge(tb_clock);
		simulation_done <= '1';
		wait; --beende wenn alle bits geschrieben
	end process;
end architecture simulation;