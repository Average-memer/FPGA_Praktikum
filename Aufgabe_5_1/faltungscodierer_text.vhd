-- Copyright (C) 1991-2015 Altera Corporation. All rights reserved.
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, the Altera Quartus II License Agreement,
-- the Altera MegaCore Function License Agreement, or other 
-- applicable license agreement, including, without limitation, 
-- that your use is for the sole purpose of programming logic 
-- devices manufactured by Altera and sold by Altera or its 
-- authorized distributors.  Please refer to the applicable 
-- agreement for further details.

-- PROGRAM		"Quartus II 64-Bit"
-- VERSION		"Version 15.0.0 Build 145 04/22/2015 SJ Web Edition"
-- CREATED		"Tue Oct 27 17:52:13 2026"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY faltungscodierer IS 
	PORT
	(
		clk :  IN  STD_LOGIC;
		x :  IN  STD_LOGIC;
		reset :  IN  STD_LOGIC;
		HIGH :  IN  STD_LOGIC;
		y_1 :  OUT  STD_LOGIC;
		y_0 :  OUT  STD_LOGIC
	);
END faltungscodierer;

ARCHITECTURE bdf_type OF faltungscodierer IS 

SIGNAL	SYNTHESIZED_WIRE_3 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_4 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_2 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_5 :  STD_LOGIC;


BEGIN 



PROCESS(clk,SYNTHESIZED_WIRE_3,HIGH)
BEGIN
IF (SYNTHESIZED_WIRE_3 = '0') THEN
	SYNTHESIZED_WIRE_4 <= '0';
ELSIF (HIGH = '0') THEN
	SYNTHESIZED_WIRE_4 <= '1';
ELSIF (RISING_EDGE(clk)) THEN
	SYNTHESIZED_WIRE_4 <= x;
END IF;
END PROCESS;


PROCESS(clk,SYNTHESIZED_WIRE_3,HIGH)
BEGIN
IF (SYNTHESIZED_WIRE_3 = '0') THEN
	SYNTHESIZED_WIRE_5 <= '0';
ELSIF (HIGH = '0') THEN
	SYNTHESIZED_WIRE_5 <= '1';
ELSIF (RISING_EDGE(clk)) THEN
	SYNTHESIZED_WIRE_5 <= SYNTHESIZED_WIRE_4;
END IF;
END PROCESS;


y_1 <= SYNTHESIZED_WIRE_2 OR SYNTHESIZED_WIRE_5;


SYNTHESIZED_WIRE_2 <= x OR SYNTHESIZED_WIRE_4;


y_0 <= SYNTHESIZED_WIRE_5 OR x;


SYNTHESIZED_WIRE_3 <= NOT(reset);



END bdf_type;