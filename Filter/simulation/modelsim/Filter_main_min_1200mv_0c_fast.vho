-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "12/15/2026 16:45:16"

-- 
-- Device: Altera EP4CE115F29C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	All_filter IS
    PORT (
	ADC_Clock : OUT std_logic;
	clk : IN std_logic;
	ADC_enable : OUT std_logic;
	LED : OUT std_logic_vector(1 DOWNTO 0);
	sel : IN std_logic_vector(1 DOWNTO 0);
	y : OUT std_logic_vector(13 DOWNTO 0);
	rst : IN std_logic;
	ADC_in : IN std_logic_vector(13 DOWNTO 0)
	);
END All_filter;

-- Design Ports Information
-- ADC_Clock	=>  Location: PIN_G23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_enable	=>  Location: PIN_K22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[1]	=>  Location: PIN_F19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED[0]	=>  Location: PIN_G19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[13]	=>  Location: PIN_J23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[12]	=>  Location: PIN_J24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[11]	=>  Location: PIN_P27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[10]	=>  Location: PIN_P28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[9]	=>  Location: PIN_J25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[8]	=>  Location: PIN_J26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[7]	=>  Location: PIN_L27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[6]	=>  Location: PIN_L28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[5]	=>  Location: PIN_V25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[4]	=>  Location: PIN_V26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[3]	=>  Location: PIN_R27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[2]	=>  Location: PIN_R28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[1]	=>  Location: PIN_U27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- y[0]	=>  Location: PIN_U28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[0]	=>  Location: PIN_M28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sel[1]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sel[0]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[13]	=>  Location: PIN_AE26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[12]	=>  Location: PIN_AE27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[11]	=>  Location: PIN_D27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[10]	=>  Location: PIN_D28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[9]	=>  Location: PIN_E27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[8]	=>  Location: PIN_E28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[7]	=>  Location: PIN_F27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[6]	=>  Location: PIN_F28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[5]	=>  Location: PIN_G27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[4]	=>  Location: PIN_G28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[3]	=>  Location: PIN_K27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[2]	=>  Location: PIN_K28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_in[1]	=>  Location: PIN_M27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_M23,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF All_filter IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_ADC_Clock : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_ADC_enable : std_logic;
SIGNAL ww_LED : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_sel : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_y : std_logic_vector(13 DOWNTO 0);
SIGNAL ww_rst : std_logic;
SIGNAL ww_ADC_in : std_logic_vector(13 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \inst7|tmp~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \ADC_in[0]~input_o\ : std_logic;
SIGNAL \ADC_Clock~output_o\ : std_logic;
SIGNAL \ADC_enable~output_o\ : std_logic;
SIGNAL \LED[1]~output_o\ : std_logic;
SIGNAL \LED[0]~output_o\ : std_logic;
SIGNAL \y[13]~output_o\ : std_logic;
SIGNAL \y[12]~output_o\ : std_logic;
SIGNAL \y[11]~output_o\ : std_logic;
SIGNAL \y[10]~output_o\ : std_logic;
SIGNAL \y[9]~output_o\ : std_logic;
SIGNAL \y[8]~output_o\ : std_logic;
SIGNAL \y[7]~output_o\ : std_logic;
SIGNAL \y[6]~output_o\ : std_logic;
SIGNAL \y[5]~output_o\ : std_logic;
SIGNAL \y[4]~output_o\ : std_logic;
SIGNAL \y[3]~output_o\ : std_logic;
SIGNAL \y[2]~output_o\ : std_logic;
SIGNAL \y[1]~output_o\ : std_logic;
SIGNAL \y[0]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \sel[1]~input_o\ : std_logic;
SIGNAL \sel[0]~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \inst7|counter[0]~5_combout\ : std_logic;
SIGNAL \inst7|Equal0~0_combout\ : std_logic;
SIGNAL \inst7|counter[0]~7_combout\ : std_logic;
SIGNAL \inst7|counter[0]~6\ : std_logic;
SIGNAL \inst7|counter[1]~8_combout\ : std_logic;
SIGNAL \inst7|counter[1]~9\ : std_logic;
SIGNAL \inst7|counter[2]~10_combout\ : std_logic;
SIGNAL \inst7|counter[2]~11\ : std_logic;
SIGNAL \inst7|counter[3]~12_combout\ : std_logic;
SIGNAL \inst7|counter[3]~13\ : std_logic;
SIGNAL \inst7|counter[4]~14_combout\ : std_logic;
SIGNAL \inst7|tmp~0_combout\ : std_logic;
SIGNAL \inst7|tmp~q\ : std_logic;
SIGNAL \inst7|tmp~clkctrl_outclk\ : std_logic;
SIGNAL \ADC_in[13]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~0_combout\ : std_logic;
SIGNAL \inst3|reg_2~0_combout\ : std_logic;
SIGNAL \ADC_in[12]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~1_combout\ : std_logic;
SIGNAL \inst3|reg_2~1_combout\ : std_logic;
SIGNAL \ADC_in[11]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~2_combout\ : std_logic;
SIGNAL \inst3|reg_2~2_combout\ : std_logic;
SIGNAL \ADC_in[10]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~3_combout\ : std_logic;
SIGNAL \inst3|reg_2~3_combout\ : std_logic;
SIGNAL \ADC_in[9]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~4_combout\ : std_logic;
SIGNAL \inst3|reg_2~4_combout\ : std_logic;
SIGNAL \ADC_in[8]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~5_combout\ : std_logic;
SIGNAL \inst3|reg_2~5_combout\ : std_logic;
SIGNAL \ADC_in[7]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~6_combout\ : std_logic;
SIGNAL \inst3|reg_2~6_combout\ : std_logic;
SIGNAL \ADC_in[6]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~7_combout\ : std_logic;
SIGNAL \inst3|reg_2~7_combout\ : std_logic;
SIGNAL \ADC_in[5]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~8_combout\ : std_logic;
SIGNAL \inst3|reg_2~8_combout\ : std_logic;
SIGNAL \ADC_in[4]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~9_combout\ : std_logic;
SIGNAL \inst3|reg_2~9_combout\ : std_logic;
SIGNAL \ADC_in[3]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~10_combout\ : std_logic;
SIGNAL \inst3|reg_2~10_combout\ : std_logic;
SIGNAL \ADC_in[2]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~11_combout\ : std_logic;
SIGNAL \inst3|reg_2~11_combout\ : std_logic;
SIGNAL \ADC_in[1]~input_o\ : std_logic;
SIGNAL \inst3|reg_1~12_combout\ : std_logic;
SIGNAL \inst3|reg_2~12_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[0]~15\ : std_logic;
SIGNAL \inst3|y_unoffset[1]~17\ : std_logic;
SIGNAL \inst3|y_unoffset[2]~19\ : std_logic;
SIGNAL \inst3|y_unoffset[3]~21\ : std_logic;
SIGNAL \inst3|y_unoffset[4]~23\ : std_logic;
SIGNAL \inst3|y_unoffset[5]~25\ : std_logic;
SIGNAL \inst3|y_unoffset[6]~27\ : std_logic;
SIGNAL \inst3|y_unoffset[7]~29\ : std_logic;
SIGNAL \inst3|y_unoffset[8]~31\ : std_logic;
SIGNAL \inst3|y_unoffset[9]~33\ : std_logic;
SIGNAL \inst3|y_unoffset[10]~35\ : std_logic;
SIGNAL \inst3|y_unoffset[11]~37\ : std_logic;
SIGNAL \inst3|y_unoffset[12]~39\ : std_logic;
SIGNAL \inst3|y_unoffset[13]~40_combout\ : std_logic;
SIGNAL \inst|y_unoffset[0]~15\ : std_logic;
SIGNAL \inst|y_unoffset[1]~17\ : std_logic;
SIGNAL \inst|y_unoffset[2]~19\ : std_logic;
SIGNAL \inst|y_unoffset[3]~21\ : std_logic;
SIGNAL \inst|y_unoffset[4]~23\ : std_logic;
SIGNAL \inst|y_unoffset[5]~25\ : std_logic;
SIGNAL \inst|y_unoffset[6]~27\ : std_logic;
SIGNAL \inst|y_unoffset[7]~29\ : std_logic;
SIGNAL \inst|y_unoffset[8]~31\ : std_logic;
SIGNAL \inst|y_unoffset[9]~33\ : std_logic;
SIGNAL \inst|y_unoffset[10]~35\ : std_logic;
SIGNAL \inst|y_unoffset[11]~37\ : std_logic;
SIGNAL \inst|y_unoffset[12]~39\ : std_logic;
SIGNAL \inst|y_unoffset[13]~40_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[0]~15\ : std_logic;
SIGNAL \inst1|inst1|dffs[1]~17\ : std_logic;
SIGNAL \inst1|inst1|dffs[2]~19\ : std_logic;
SIGNAL \inst1|inst1|dffs[3]~21\ : std_logic;
SIGNAL \inst1|inst1|dffs[4]~23\ : std_logic;
SIGNAL \inst1|inst1|dffs[5]~25\ : std_logic;
SIGNAL \inst1|inst1|dffs[6]~27\ : std_logic;
SIGNAL \inst1|inst1|dffs[7]~29\ : std_logic;
SIGNAL \inst1|inst1|dffs[8]~31\ : std_logic;
SIGNAL \inst1|inst1|dffs[9]~33\ : std_logic;
SIGNAL \inst1|inst1|dffs[10]~35\ : std_logic;
SIGNAL \inst1|inst1|dffs[11]~37\ : std_logic;
SIGNAL \inst1|inst1|dffs[12]~39\ : std_logic;
SIGNAL \inst1|inst1|dffs[13]~40_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[12]~38_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[11]~36_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[10]~34_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[9]~32_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[8]~30_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[7]~28_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[6]~26_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[5]~24_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[4]~22_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[3]~20_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[2]~18_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[1]~16_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[0]~14_combout\ : std_logic;
SIGNAL \inst1|inst1|dffs[0]~feeder_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[0]~15\ : std_logic;
SIGNAL \inst1|inst5|dffs[1]~17\ : std_logic;
SIGNAL \inst1|inst5|dffs[2]~19\ : std_logic;
SIGNAL \inst1|inst5|dffs[3]~21\ : std_logic;
SIGNAL \inst1|inst5|dffs[4]~23\ : std_logic;
SIGNAL \inst1|inst5|dffs[5]~25\ : std_logic;
SIGNAL \inst1|inst5|dffs[6]~27\ : std_logic;
SIGNAL \inst1|inst5|dffs[7]~29\ : std_logic;
SIGNAL \inst1|inst5|dffs[8]~31\ : std_logic;
SIGNAL \inst1|inst5|dffs[9]~33\ : std_logic;
SIGNAL \inst1|inst5|dffs[10]~35\ : std_logic;
SIGNAL \inst1|inst5|dffs[11]~37\ : std_logic;
SIGNAL \inst1|inst5|dffs[12]~39\ : std_logic;
SIGNAL \inst1|inst5|dffs[13]~40_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~3\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~7\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~11\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~15\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~19\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~23\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~25\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[13]~26_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~24_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~20_combout\ : std_logic;
SIGNAL \inst2|inst2|dffs[12]~feeder_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~16_combout\ : std_logic;
SIGNAL \inst2|inst2|dffs[9]~feeder_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~12_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\ : std_logic;
SIGNAL \inst2|inst2|dffs[6]~feeder_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~8_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6_combout\ : std_logic;
SIGNAL \inst2|inst2|dffs[5]~feeder_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~4_combout\ : std_logic;
SIGNAL \inst2|inst2|dffs[4]~feeder_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2_combout\ : std_logic;
SIGNAL \inst2|inst2|dffs[3]~feeder_combout\ : std_logic;
SIGNAL \inst2|inst2|dffs[2]~feeder_combout\ : std_logic;
SIGNAL \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~0_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[0]~15\ : std_logic;
SIGNAL \inst2|inst5|dffs[1]~17\ : std_logic;
SIGNAL \inst2|inst5|dffs[2]~19\ : std_logic;
SIGNAL \inst2|inst5|dffs[3]~21\ : std_logic;
SIGNAL \inst2|inst5|dffs[4]~23\ : std_logic;
SIGNAL \inst2|inst5|dffs[5]~25\ : std_logic;
SIGNAL \inst2|inst5|dffs[6]~27\ : std_logic;
SIGNAL \inst2|inst5|dffs[7]~29\ : std_logic;
SIGNAL \inst2|inst5|dffs[8]~31\ : std_logic;
SIGNAL \inst2|inst5|dffs[9]~33\ : std_logic;
SIGNAL \inst2|inst5|dffs[10]~35\ : std_logic;
SIGNAL \inst2|inst5|dffs[11]~37\ : std_logic;
SIGNAL \inst2|inst5|dffs[12]~39\ : std_logic;
SIGNAL \inst2|inst5|dffs[13]~40_combout\ : std_logic;
SIGNAL \inst5|Mux0~0_combout\ : std_logic;
SIGNAL \inst5|Mux0~1_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[12]~38_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[12]~38_combout\ : std_logic;
SIGNAL \inst5|Mux1~0_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[12]~38_combout\ : std_logic;
SIGNAL \inst|y_unoffset[12]~38_combout\ : std_logic;
SIGNAL \inst5|Mux1~1_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[11]~36_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[11]~36_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[11]~36_combout\ : std_logic;
SIGNAL \inst5|Mux2~0_combout\ : std_logic;
SIGNAL \inst|y_unoffset[11]~36_combout\ : std_logic;
SIGNAL \inst5|Mux2~1_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[10]~34_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[10]~34_combout\ : std_logic;
SIGNAL \inst5|Mux3~0_combout\ : std_logic;
SIGNAL \inst|y_unoffset[10]~34_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[10]~34_combout\ : std_logic;
SIGNAL \inst5|Mux3~1_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[9]~32_combout\ : std_logic;
SIGNAL \inst|y_unoffset[9]~32_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[9]~32_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[9]~32_combout\ : std_logic;
SIGNAL \inst5|Mux4~0_combout\ : std_logic;
SIGNAL \inst5|Mux4~1_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[8]~30_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[8]~30_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[8]~30_combout\ : std_logic;
SIGNAL \inst5|Mux5~0_combout\ : std_logic;
SIGNAL \inst|y_unoffset[8]~30_combout\ : std_logic;
SIGNAL \inst5|Mux5~1_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[7]~28_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[7]~28_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[7]~28_combout\ : std_logic;
SIGNAL \inst5|Mux6~0_combout\ : std_logic;
SIGNAL \inst|y_unoffset[7]~28_combout\ : std_logic;
SIGNAL \inst5|Mux6~1_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[6]~26_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[6]~26_combout\ : std_logic;
SIGNAL \inst5|Mux7~0_combout\ : std_logic;
SIGNAL \inst|y_unoffset[6]~26_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[6]~26_combout\ : std_logic;
SIGNAL \inst5|Mux7~1_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[5]~24_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[5]~24_combout\ : std_logic;
SIGNAL \inst5|Mux8~0_combout\ : std_logic;
SIGNAL \inst|y_unoffset[5]~24_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[5]~24_combout\ : std_logic;
SIGNAL \inst5|Mux8~1_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[4]~22_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[4]~22_combout\ : std_logic;
SIGNAL \inst5|Mux9~0_combout\ : std_logic;
SIGNAL \inst|y_unoffset[4]~22_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[4]~22_combout\ : std_logic;
SIGNAL \inst5|Mux9~1_combout\ : std_logic;
SIGNAL \inst|y_unoffset[3]~20_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[3]~20_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[3]~20_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[3]~20_combout\ : std_logic;
SIGNAL \inst5|Mux10~0_combout\ : std_logic;
SIGNAL \inst5|Mux10~1_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[2]~18_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[2]~18_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[2]~18_combout\ : std_logic;
SIGNAL \inst5|Mux11~0_combout\ : std_logic;
SIGNAL \inst|y_unoffset[2]~18_combout\ : std_logic;
SIGNAL \inst5|Mux11~1_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[1]~16_combout\ : std_logic;
SIGNAL \inst|y_unoffset[1]~16_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[1]~16_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[1]~16_combout\ : std_logic;
SIGNAL \inst5|Mux12~0_combout\ : std_logic;
SIGNAL \inst5|Mux12~1_combout\ : std_logic;
SIGNAL \inst1|inst5|dffs[0]~14_combout\ : std_logic;
SIGNAL \inst|y_unoffset[0]~14_combout\ : std_logic;
SIGNAL \inst2|inst5|dffs[0]~14_combout\ : std_logic;
SIGNAL \inst3|y_unoffset[0]~14_combout\ : std_logic;
SIGNAL \inst5|Mux13~0_combout\ : std_logic;
SIGNAL \inst5|Mux13~1_combout\ : std_logic;
SIGNAL \inst2|inst2|dffs\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst2|inst|dffs\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst1|inst5|dffs\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst1|inst1|dffs\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst1|inst|dffs\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst3|reg_1\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst7|counter\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \inst3|reg_2\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst2|inst5|dffs\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst3|y_unoffset\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \inst|y_unoffset\ : std_logic_vector(13 DOWNTO 0);
SIGNAL \ALT_INV_rst~input_o\ : std_logic;

BEGIN

ADC_Clock <= ww_ADC_Clock;
ww_clk <= clk;
ADC_enable <= ww_ADC_enable;
LED <= ww_LED;
ww_sel <= sel;
y <= ww_y;
ww_rst <= rst;
ww_ADC_in <= ADC_in;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\inst7|tmp~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \inst7|tmp~q\);
\ALT_INV_rst~input_o\ <= NOT \rst~input_o\;

-- Location: IOOBUF_X115_Y69_N16
\ADC_Clock~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \clk~input_o\,
	devoe => ww_devoe,
	o => \ADC_Clock~output_o\);

-- Location: IOOBUF_X115_Y64_N9
\ADC_enable~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \ADC_enable~output_o\);

-- Location: IOOBUF_X94_Y73_N2
\LED[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \sel[1]~input_o\,
	devoe => ww_devoe,
	o => \LED[1]~output_o\);

-- Location: IOOBUF_X69_Y73_N16
\LED[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \sel[0]~input_o\,
	devoe => ww_devoe,
	o => \LED[0]~output_o\);

-- Location: IOOBUF_X115_Y63_N2
\y[13]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux0~1_combout\,
	devoe => ww_devoe,
	o => \y[13]~output_o\);

-- Location: IOOBUF_X115_Y63_N9
\y[12]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux1~1_combout\,
	devoe => ww_devoe,
	o => \y[12]~output_o\);

-- Location: IOOBUF_X115_Y44_N9
\y[11]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux2~1_combout\,
	devoe => ww_devoe,
	o => \y[11]~output_o\);

-- Location: IOOBUF_X115_Y43_N9
\y[10]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux3~1_combout\,
	devoe => ww_devoe,
	o => \y[10]~output_o\);

-- Location: IOOBUF_X115_Y51_N2
\y[9]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux4~1_combout\,
	devoe => ww_devoe,
	o => \y[9]~output_o\);

-- Location: IOOBUF_X115_Y51_N9
\y[8]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux5~1_combout\,
	devoe => ww_devoe,
	o => \y[8]~output_o\);

-- Location: IOOBUF_X115_Y48_N9
\y[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux6~1_combout\,
	devoe => ww_devoe,
	o => \y[7]~output_o\);

-- Location: IOOBUF_X115_Y47_N16
\y[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux7~1_combout\,
	devoe => ww_devoe,
	o => \y[6]~output_o\);

-- Location: IOOBUF_X115_Y23_N2
\y[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux8~1_combout\,
	devoe => ww_devoe,
	o => \y[5]~output_o\);

-- Location: IOOBUF_X115_Y23_N9
\y[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux9~1_combout\,
	devoe => ww_devoe,
	o => \y[4]~output_o\);

-- Location: IOOBUF_X115_Y34_N16
\y[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux10~1_combout\,
	devoe => ww_devoe,
	o => \y[3]~output_o\);

-- Location: IOOBUF_X115_Y34_N23
\y[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux11~1_combout\,
	devoe => ww_devoe,
	o => \y[2]~output_o\);

-- Location: IOOBUF_X115_Y29_N9
\y[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux12~1_combout\,
	devoe => ww_devoe,
	o => \y[1]~output_o\);

-- Location: IOOBUF_X115_Y28_N2
\y[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst5|Mux13~1_combout\,
	devoe => ww_devoe,
	o => \y[0]~output_o\);

-- Location: IOIBUF_X0_Y36_N15
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: IOIBUF_X115_Y14_N1
\sel[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sel(1),
	o => \sel[1]~input_o\);

-- Location: IOIBUF_X115_Y17_N1
\sel[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sel(0),
	o => \sel[0]~input_o\);

-- Location: CLKCTRL_G4
\clk~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X115_Y40_N8
\rst~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: LCCOMB_X114_Y37_N14
\inst7|counter[0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst7|counter[0]~5_combout\ = \inst7|counter\(0) $ (VCC)
-- \inst7|counter[0]~6\ = CARRY(\inst7|counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst7|counter\(0),
	datad => VCC,
	combout => \inst7|counter[0]~5_combout\,
	cout => \inst7|counter[0]~6\);

-- Location: LCCOMB_X114_Y37_N24
\inst7|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst7|Equal0~0_combout\ = (\inst7|counter\(1)) # (((\inst7|counter\(0)) # (\inst7|counter\(2))) # (!\inst7|counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst7|counter\(1),
	datab => \inst7|counter\(3),
	datac => \inst7|counter\(0),
	datad => \inst7|counter\(2),
	combout => \inst7|Equal0~0_combout\);

-- Location: LCCOMB_X114_Y37_N10
\inst7|counter[0]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst7|counter[0]~7_combout\ = ((\inst7|counter\(4) & !\inst7|Equal0~0_combout\)) # (!\rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst~input_o\,
	datac => \inst7|counter\(4),
	datad => \inst7|Equal0~0_combout\,
	combout => \inst7|counter[0]~7_combout\);

-- Location: FF_X114_Y37_N15
\inst7|counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst7|counter[0]~5_combout\,
	sclr => \inst7|counter[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst7|counter\(0));

-- Location: LCCOMB_X114_Y37_N16
\inst7|counter[1]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst7|counter[1]~8_combout\ = (\inst7|counter\(1) & (!\inst7|counter[0]~6\)) # (!\inst7|counter\(1) & ((\inst7|counter[0]~6\) # (GND)))
-- \inst7|counter[1]~9\ = CARRY((!\inst7|counter[0]~6\) # (!\inst7|counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst7|counter\(1),
	datad => VCC,
	cin => \inst7|counter[0]~6\,
	combout => \inst7|counter[1]~8_combout\,
	cout => \inst7|counter[1]~9\);

-- Location: FF_X114_Y37_N17
\inst7|counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst7|counter[1]~8_combout\,
	sclr => \inst7|counter[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst7|counter\(1));

-- Location: LCCOMB_X114_Y37_N18
\inst7|counter[2]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst7|counter[2]~10_combout\ = (\inst7|counter\(2) & (\inst7|counter[1]~9\ $ (GND))) # (!\inst7|counter\(2) & (!\inst7|counter[1]~9\ & VCC))
-- \inst7|counter[2]~11\ = CARRY((\inst7|counter\(2) & !\inst7|counter[1]~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst7|counter\(2),
	datad => VCC,
	cin => \inst7|counter[1]~9\,
	combout => \inst7|counter[2]~10_combout\,
	cout => \inst7|counter[2]~11\);

-- Location: FF_X114_Y37_N19
\inst7|counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst7|counter[2]~10_combout\,
	sclr => \inst7|counter[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst7|counter\(2));

-- Location: LCCOMB_X114_Y37_N20
\inst7|counter[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst7|counter[3]~12_combout\ = (\inst7|counter\(3) & (!\inst7|counter[2]~11\)) # (!\inst7|counter\(3) & ((\inst7|counter[2]~11\) # (GND)))
-- \inst7|counter[3]~13\ = CARRY((!\inst7|counter[2]~11\) # (!\inst7|counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst7|counter\(3),
	datad => VCC,
	cin => \inst7|counter[2]~11\,
	combout => \inst7|counter[3]~12_combout\,
	cout => \inst7|counter[3]~13\);

-- Location: FF_X114_Y37_N21
\inst7|counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst7|counter[3]~12_combout\,
	sclr => \inst7|counter[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst7|counter\(3));

-- Location: LCCOMB_X114_Y37_N22
\inst7|counter[4]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst7|counter[4]~14_combout\ = \inst7|counter\(4) $ (!\inst7|counter[3]~13\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst7|counter\(4),
	cin => \inst7|counter[3]~13\,
	combout => \inst7|counter[4]~14_combout\);

-- Location: FF_X114_Y37_N23
\inst7|counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst7|counter[4]~14_combout\,
	sclr => \inst7|counter[0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst7|counter\(4));

-- Location: LCCOMB_X114_Y37_N12
\inst7|tmp~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst7|tmp~0_combout\ = (\rst~input_o\ & (\inst7|counter\(4) & !\inst7|Equal0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst~input_o\,
	datac => \inst7|counter\(4),
	datad => \inst7|Equal0~0_combout\,
	combout => \inst7|tmp~0_combout\);

-- Location: FF_X114_Y37_N13
\inst7|tmp\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst7|tmp~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst7|tmp~q\);

-- Location: CLKCTRL_G6
\inst7|tmp~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \inst7|tmp~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \inst7|tmp~clkctrl_outclk\);

-- Location: IOIBUF_X115_Y8_N15
\ADC_in[13]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(13),
	o => \ADC_in[13]~input_o\);

-- Location: LCCOMB_X113_Y52_N2
\inst3|reg_1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~0_combout\ = (\rst~input_o\ & \ADC_in[13]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst~input_o\,
	datad => \ADC_in[13]~input_o\,
	combout => \inst3|reg_1~0_combout\);

-- Location: FF_X113_Y52_N5
\inst3|reg_1[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \inst3|reg_1~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(13));

-- Location: LCCOMB_X112_Y53_N8
\inst3|reg_2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~0_combout\ = (\rst~input_o\ & \inst3|reg_1\(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datac => \inst3|reg_1\(13),
	combout => \inst3|reg_2~0_combout\);

-- Location: FF_X112_Y53_N9
\inst3|reg_2[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(13));

-- Location: IOIBUF_X115_Y12_N8
\ADC_in[12]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(12),
	o => \ADC_in[12]~input_o\);

-- Location: LCCOMB_X112_Y53_N2
\inst3|reg_1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~1_combout\ = (\rst~input_o\ & \ADC_in[12]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datac => \ADC_in[12]~input_o\,
	combout => \inst3|reg_1~1_combout\);

-- Location: FF_X112_Y53_N3
\inst3|reg_1[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(12));

-- Location: LCCOMB_X112_Y53_N6
\inst3|reg_2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~1_combout\ = (\inst3|reg_1\(12) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst3|reg_1\(12),
	datac => \rst~input_o\,
	combout => \inst3|reg_2~1_combout\);

-- Location: FF_X112_Y53_N7
\inst3|reg_2[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(12));

-- Location: IOIBUF_X115_Y61_N22
\ADC_in[11]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(11),
	o => \ADC_in[11]~input_o\);

-- Location: LCCOMB_X112_Y53_N16
\inst3|reg_1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~2_combout\ = (\ADC_in[11]~input_o\ & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ADC_in[11]~input_o\,
	datac => \rst~input_o\,
	combout => \inst3|reg_1~2_combout\);

-- Location: FF_X112_Y53_N17
\inst3|reg_1[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(11));

-- Location: LCCOMB_X112_Y53_N20
\inst3|reg_2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~2_combout\ = (\rst~input_o\ & \inst3|reg_1\(11))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \inst3|reg_1\(11),
	combout => \inst3|reg_2~2_combout\);

-- Location: FF_X112_Y53_N21
\inst3|reg_2[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(11));

-- Location: IOIBUF_X115_Y60_N15
\ADC_in[10]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(10),
	o => \ADC_in[10]~input_o\);

-- Location: LCCOMB_X111_Y53_N0
\inst3|reg_1~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~3_combout\ = (\rst~input_o\ & \ADC_in[10]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \ADC_in[10]~input_o\,
	combout => \inst3|reg_1~3_combout\);

-- Location: FF_X111_Y53_N1
\inst3|reg_1[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(10));

-- Location: LCCOMB_X111_Y53_N6
\inst3|reg_2~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~3_combout\ = (\rst~input_o\ & \inst3|reg_1\(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \inst3|reg_1\(10),
	combout => \inst3|reg_2~3_combout\);

-- Location: FF_X112_Y53_N11
\inst3|reg_2[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \inst3|reg_2~3_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(10));

-- Location: IOIBUF_X115_Y57_N15
\ADC_in[9]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(9),
	o => \ADC_in[9]~input_o\);

-- Location: LCCOMB_X112_Y53_N22
\inst3|reg_1~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~4_combout\ = (\rst~input_o\ & \ADC_in[9]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \ADC_in[9]~input_o\,
	combout => \inst3|reg_1~4_combout\);

-- Location: FF_X112_Y53_N23
\inst3|reg_1[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(9));

-- Location: LCCOMB_X112_Y53_N12
\inst3|reg_2~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~4_combout\ = (\rst~input_o\ & \inst3|reg_1\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datac => \inst3|reg_1\(9),
	combout => \inst3|reg_2~4_combout\);

-- Location: FF_X112_Y53_N13
\inst3|reg_2[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(9));

-- Location: IOIBUF_X115_Y57_N22
\ADC_in[8]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(8),
	o => \ADC_in[8]~input_o\);

-- Location: LCCOMB_X112_Y53_N24
\inst3|reg_1~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~5_combout\ = (\rst~input_o\ & \ADC_in[8]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \ADC_in[8]~input_o\,
	combout => \inst3|reg_1~5_combout\);

-- Location: FF_X112_Y53_N25
\inst3|reg_1[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(8));

-- Location: LCCOMB_X112_Y53_N26
\inst3|reg_2~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~5_combout\ = (\rst~input_o\ & \inst3|reg_1\(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \inst3|reg_1\(8),
	combout => \inst3|reg_2~5_combout\);

-- Location: FF_X112_Y53_N27
\inst3|reg_2[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(8));

-- Location: IOIBUF_X115_Y56_N15
\ADC_in[7]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(7),
	o => \ADC_in[7]~input_o\);

-- Location: LCCOMB_X112_Y53_N14
\inst3|reg_1~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~6_combout\ = (\ADC_in[7]~input_o\ & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[7]~input_o\,
	datac => \rst~input_o\,
	combout => \inst3|reg_1~6_combout\);

-- Location: FF_X112_Y53_N15
\inst3|reg_1[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(7));

-- Location: LCCOMB_X112_Y53_N28
\inst3|reg_2~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~6_combout\ = (\inst3|reg_1\(7) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst3|reg_1\(7),
	datac => \rst~input_o\,
	combout => \inst3|reg_2~6_combout\);

-- Location: FF_X112_Y53_N29
\inst3|reg_2[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(7));

-- Location: IOIBUF_X115_Y56_N22
\ADC_in[6]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(6),
	o => \ADC_in[6]~input_o\);

-- Location: LCCOMB_X111_Y53_N24
\inst3|reg_1~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~7_combout\ = (\ADC_in[6]~input_o\ & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[6]~input_o\,
	datac => \rst~input_o\,
	combout => \inst3|reg_1~7_combout\);

-- Location: FF_X111_Y53_N25
\inst3|reg_1[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(6));

-- Location: LCCOMB_X112_Y53_N30
\inst3|reg_2~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~7_combout\ = (\rst~input_o\ & \inst3|reg_1\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \inst3|reg_1\(6),
	combout => \inst3|reg_2~7_combout\);

-- Location: FF_X112_Y53_N31
\inst3|reg_2[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(6));

-- Location: IOIBUF_X115_Y52_N1
\ADC_in[5]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(5),
	o => \ADC_in[5]~input_o\);

-- Location: LCCOMB_X112_Y53_N0
\inst3|reg_1~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~8_combout\ = (\rst~input_o\ & \ADC_in[5]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \ADC_in[5]~input_o\,
	combout => \inst3|reg_1~8_combout\);

-- Location: FF_X112_Y53_N1
\inst3|reg_1[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(5));

-- Location: LCCOMB_X113_Y53_N0
\inst3|reg_2~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~8_combout\ = (\inst3|reg_1\(5) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst3|reg_1\(5),
	datad => \rst~input_o\,
	combout => \inst3|reg_2~8_combout\);

-- Location: FF_X113_Y53_N1
\inst3|reg_2[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(5));

-- Location: IOIBUF_X115_Y52_N8
\ADC_in[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(4),
	o => \ADC_in[4]~input_o\);

-- Location: LCCOMB_X112_Y53_N10
\inst3|reg_1~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~9_combout\ = (\rst~input_o\ & \ADC_in[4]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datad => \ADC_in[4]~input_o\,
	combout => \inst3|reg_1~9_combout\);

-- Location: FF_X111_Y53_N15
\inst3|reg_1[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \inst3|reg_1~9_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(4));

-- Location: LCCOMB_X112_Y53_N4
\inst3|reg_2~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~9_combout\ = (\inst3|reg_1\(4) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_1\(4),
	datac => \rst~input_o\,
	combout => \inst3|reg_2~9_combout\);

-- Location: FF_X112_Y53_N5
\inst3|reg_2[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(4));

-- Location: IOIBUF_X115_Y50_N8
\ADC_in[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(3),
	o => \ADC_in[3]~input_o\);

-- Location: LCCOMB_X112_Y53_N18
\inst3|reg_1~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~10_combout\ = (\rst~input_o\ & \ADC_in[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \ADC_in[3]~input_o\,
	combout => \inst3|reg_1~10_combout\);

-- Location: FF_X112_Y53_N19
\inst3|reg_1[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(3));

-- Location: LCCOMB_X113_Y53_N2
\inst3|reg_2~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~10_combout\ = (\inst3|reg_1\(3) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst3|reg_1\(3),
	datad => \rst~input_o\,
	combout => \inst3|reg_2~10_combout\);

-- Location: FF_X113_Y53_N3
\inst3|reg_2[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(3));

-- Location: IOIBUF_X115_Y49_N1
\ADC_in[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(2),
	o => \ADC_in[2]~input_o\);

-- Location: LCCOMB_X114_Y52_N30
\inst3|reg_1~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~11_combout\ = (\rst~input_o\ & \ADC_in[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datac => \ADC_in[2]~input_o\,
	combout => \inst3|reg_1~11_combout\);

-- Location: FF_X114_Y52_N31
\inst3|reg_1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(2));

-- Location: LCCOMB_X114_Y53_N0
\inst3|reg_2~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~11_combout\ = (\rst~input_o\ & \inst3|reg_1\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst~input_o\,
	datad => \inst3|reg_1\(2),
	combout => \inst3|reg_2~11_combout\);

-- Location: FF_X114_Y53_N1
\inst3|reg_2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(2));

-- Location: IOIBUF_X115_Y46_N8
\ADC_in[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(1),
	o => \ADC_in[1]~input_o\);

-- Location: LCCOMB_X111_Y53_N20
\inst3|reg_1~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_1~12_combout\ = (\rst~input_o\ & \ADC_in[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \ADC_in[1]~input_o\,
	combout => \inst3|reg_1~12_combout\);

-- Location: FF_X111_Y53_N21
\inst3|reg_1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_1~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_1\(1));

-- Location: LCCOMB_X114_Y53_N30
\inst3|reg_2~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|reg_2~12_combout\ = (\inst3|reg_1\(1) & \rst~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst3|reg_1\(1),
	datad => \rst~input_o\,
	combout => \inst3|reg_2~12_combout\);

-- Location: FF_X114_Y53_N31
\inst3|reg_2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|reg_2~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|reg_2\(1));

-- Location: LCCOMB_X113_Y53_N4
\inst3|y_unoffset[0]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[0]~14_combout\ = (\inst3|reg_2\(1) & ((GND) # (!\ADC_in[1]~input_o\))) # (!\inst3|reg_2\(1) & (\ADC_in[1]~input_o\ $ (GND)))
-- \inst3|y_unoffset[0]~15\ = CARRY((\inst3|reg_2\(1)) # (!\ADC_in[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(1),
	datab => \ADC_in[1]~input_o\,
	datad => VCC,
	combout => \inst3|y_unoffset[0]~14_combout\,
	cout => \inst3|y_unoffset[0]~15\);

-- Location: LCCOMB_X113_Y53_N6
\inst3|y_unoffset[1]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[1]~16_combout\ = (\ADC_in[2]~input_o\ & ((\inst3|reg_2\(2) & (!\inst3|y_unoffset[0]~15\)) # (!\inst3|reg_2\(2) & ((\inst3|y_unoffset[0]~15\) # (GND))))) # (!\ADC_in[2]~input_o\ & ((\inst3|reg_2\(2) & (\inst3|y_unoffset[0]~15\ & VCC)) # 
-- (!\inst3|reg_2\(2) & (!\inst3|y_unoffset[0]~15\))))
-- \inst3|y_unoffset[1]~17\ = CARRY((\ADC_in[2]~input_o\ & ((!\inst3|y_unoffset[0]~15\) # (!\inst3|reg_2\(2)))) # (!\ADC_in[2]~input_o\ & (!\inst3|reg_2\(2) & !\inst3|y_unoffset[0]~15\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[2]~input_o\,
	datab => \inst3|reg_2\(2),
	datad => VCC,
	cin => \inst3|y_unoffset[0]~15\,
	combout => \inst3|y_unoffset[1]~16_combout\,
	cout => \inst3|y_unoffset[1]~17\);

-- Location: LCCOMB_X113_Y53_N8
\inst3|y_unoffset[2]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[2]~18_combout\ = ((\ADC_in[3]~input_o\ $ (\inst3|reg_2\(3) $ (\inst3|y_unoffset[1]~17\)))) # (GND)
-- \inst3|y_unoffset[2]~19\ = CARRY((\ADC_in[3]~input_o\ & (\inst3|reg_2\(3) & !\inst3|y_unoffset[1]~17\)) # (!\ADC_in[3]~input_o\ & ((\inst3|reg_2\(3)) # (!\inst3|y_unoffset[1]~17\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[3]~input_o\,
	datab => \inst3|reg_2\(3),
	datad => VCC,
	cin => \inst3|y_unoffset[1]~17\,
	combout => \inst3|y_unoffset[2]~18_combout\,
	cout => \inst3|y_unoffset[2]~19\);

-- Location: LCCOMB_X113_Y53_N10
\inst3|y_unoffset[3]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[3]~20_combout\ = (\ADC_in[4]~input_o\ & ((\inst3|reg_2\(4) & (!\inst3|y_unoffset[2]~19\)) # (!\inst3|reg_2\(4) & ((\inst3|y_unoffset[2]~19\) # (GND))))) # (!\ADC_in[4]~input_o\ & ((\inst3|reg_2\(4) & (\inst3|y_unoffset[2]~19\ & VCC)) # 
-- (!\inst3|reg_2\(4) & (!\inst3|y_unoffset[2]~19\))))
-- \inst3|y_unoffset[3]~21\ = CARRY((\ADC_in[4]~input_o\ & ((!\inst3|y_unoffset[2]~19\) # (!\inst3|reg_2\(4)))) # (!\ADC_in[4]~input_o\ & (!\inst3|reg_2\(4) & !\inst3|y_unoffset[2]~19\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[4]~input_o\,
	datab => \inst3|reg_2\(4),
	datad => VCC,
	cin => \inst3|y_unoffset[2]~19\,
	combout => \inst3|y_unoffset[3]~20_combout\,
	cout => \inst3|y_unoffset[3]~21\);

-- Location: LCCOMB_X113_Y53_N12
\inst3|y_unoffset[4]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[4]~22_combout\ = ((\ADC_in[5]~input_o\ $ (\inst3|reg_2\(5) $ (\inst3|y_unoffset[3]~21\)))) # (GND)
-- \inst3|y_unoffset[4]~23\ = CARRY((\ADC_in[5]~input_o\ & (\inst3|reg_2\(5) & !\inst3|y_unoffset[3]~21\)) # (!\ADC_in[5]~input_o\ & ((\inst3|reg_2\(5)) # (!\inst3|y_unoffset[3]~21\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[5]~input_o\,
	datab => \inst3|reg_2\(5),
	datad => VCC,
	cin => \inst3|y_unoffset[3]~21\,
	combout => \inst3|y_unoffset[4]~22_combout\,
	cout => \inst3|y_unoffset[4]~23\);

-- Location: LCCOMB_X113_Y53_N14
\inst3|y_unoffset[5]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[5]~24_combout\ = (\ADC_in[6]~input_o\ & ((\inst3|reg_2\(6) & (!\inst3|y_unoffset[4]~23\)) # (!\inst3|reg_2\(6) & ((\inst3|y_unoffset[4]~23\) # (GND))))) # (!\ADC_in[6]~input_o\ & ((\inst3|reg_2\(6) & (\inst3|y_unoffset[4]~23\ & VCC)) # 
-- (!\inst3|reg_2\(6) & (!\inst3|y_unoffset[4]~23\))))
-- \inst3|y_unoffset[5]~25\ = CARRY((\ADC_in[6]~input_o\ & ((!\inst3|y_unoffset[4]~23\) # (!\inst3|reg_2\(6)))) # (!\ADC_in[6]~input_o\ & (!\inst3|reg_2\(6) & !\inst3|y_unoffset[4]~23\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[6]~input_o\,
	datab => \inst3|reg_2\(6),
	datad => VCC,
	cin => \inst3|y_unoffset[4]~23\,
	combout => \inst3|y_unoffset[5]~24_combout\,
	cout => \inst3|y_unoffset[5]~25\);

-- Location: LCCOMB_X113_Y53_N16
\inst3|y_unoffset[6]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[6]~26_combout\ = ((\ADC_in[7]~input_o\ $ (\inst3|reg_2\(7) $ (\inst3|y_unoffset[5]~25\)))) # (GND)
-- \inst3|y_unoffset[6]~27\ = CARRY((\ADC_in[7]~input_o\ & (\inst3|reg_2\(7) & !\inst3|y_unoffset[5]~25\)) # (!\ADC_in[7]~input_o\ & ((\inst3|reg_2\(7)) # (!\inst3|y_unoffset[5]~25\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[7]~input_o\,
	datab => \inst3|reg_2\(7),
	datad => VCC,
	cin => \inst3|y_unoffset[5]~25\,
	combout => \inst3|y_unoffset[6]~26_combout\,
	cout => \inst3|y_unoffset[6]~27\);

-- Location: LCCOMB_X113_Y53_N18
\inst3|y_unoffset[7]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[7]~28_combout\ = (\inst3|reg_2\(8) & ((\ADC_in[8]~input_o\ & (!\inst3|y_unoffset[6]~27\)) # (!\ADC_in[8]~input_o\ & (\inst3|y_unoffset[6]~27\ & VCC)))) # (!\inst3|reg_2\(8) & ((\ADC_in[8]~input_o\ & ((\inst3|y_unoffset[6]~27\) # (GND))) 
-- # (!\ADC_in[8]~input_o\ & (!\inst3|y_unoffset[6]~27\))))
-- \inst3|y_unoffset[7]~29\ = CARRY((\inst3|reg_2\(8) & (\ADC_in[8]~input_o\ & !\inst3|y_unoffset[6]~27\)) # (!\inst3|reg_2\(8) & ((\ADC_in[8]~input_o\) # (!\inst3|y_unoffset[6]~27\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(8),
	datab => \ADC_in[8]~input_o\,
	datad => VCC,
	cin => \inst3|y_unoffset[6]~27\,
	combout => \inst3|y_unoffset[7]~28_combout\,
	cout => \inst3|y_unoffset[7]~29\);

-- Location: LCCOMB_X113_Y53_N20
\inst3|y_unoffset[8]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[8]~30_combout\ = ((\inst3|reg_2\(9) $ (\ADC_in[9]~input_o\ $ (\inst3|y_unoffset[7]~29\)))) # (GND)
-- \inst3|y_unoffset[8]~31\ = CARRY((\inst3|reg_2\(9) & ((!\inst3|y_unoffset[7]~29\) # (!\ADC_in[9]~input_o\))) # (!\inst3|reg_2\(9) & (!\ADC_in[9]~input_o\ & !\inst3|y_unoffset[7]~29\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(9),
	datab => \ADC_in[9]~input_o\,
	datad => VCC,
	cin => \inst3|y_unoffset[7]~29\,
	combout => \inst3|y_unoffset[8]~30_combout\,
	cout => \inst3|y_unoffset[8]~31\);

-- Location: LCCOMB_X113_Y53_N22
\inst3|y_unoffset[9]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[9]~32_combout\ = (\inst3|reg_2\(10) & ((\ADC_in[10]~input_o\ & (!\inst3|y_unoffset[8]~31\)) # (!\ADC_in[10]~input_o\ & (\inst3|y_unoffset[8]~31\ & VCC)))) # (!\inst3|reg_2\(10) & ((\ADC_in[10]~input_o\ & ((\inst3|y_unoffset[8]~31\) # 
-- (GND))) # (!\ADC_in[10]~input_o\ & (!\inst3|y_unoffset[8]~31\))))
-- \inst3|y_unoffset[9]~33\ = CARRY((\inst3|reg_2\(10) & (\ADC_in[10]~input_o\ & !\inst3|y_unoffset[8]~31\)) # (!\inst3|reg_2\(10) & ((\ADC_in[10]~input_o\) # (!\inst3|y_unoffset[8]~31\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(10),
	datab => \ADC_in[10]~input_o\,
	datad => VCC,
	cin => \inst3|y_unoffset[8]~31\,
	combout => \inst3|y_unoffset[9]~32_combout\,
	cout => \inst3|y_unoffset[9]~33\);

-- Location: LCCOMB_X113_Y53_N24
\inst3|y_unoffset[10]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[10]~34_combout\ = ((\ADC_in[11]~input_o\ $ (\inst3|reg_2\(11) $ (\inst3|y_unoffset[9]~33\)))) # (GND)
-- \inst3|y_unoffset[10]~35\ = CARRY((\ADC_in[11]~input_o\ & (\inst3|reg_2\(11) & !\inst3|y_unoffset[9]~33\)) # (!\ADC_in[11]~input_o\ & ((\inst3|reg_2\(11)) # (!\inst3|y_unoffset[9]~33\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[11]~input_o\,
	datab => \inst3|reg_2\(11),
	datad => VCC,
	cin => \inst3|y_unoffset[9]~33\,
	combout => \inst3|y_unoffset[10]~34_combout\,
	cout => \inst3|y_unoffset[10]~35\);

-- Location: LCCOMB_X113_Y53_N26
\inst3|y_unoffset[11]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[11]~36_combout\ = (\ADC_in[12]~input_o\ & ((\inst3|reg_2\(12) & (!\inst3|y_unoffset[10]~35\)) # (!\inst3|reg_2\(12) & ((\inst3|y_unoffset[10]~35\) # (GND))))) # (!\ADC_in[12]~input_o\ & ((\inst3|reg_2\(12) & (\inst3|y_unoffset[10]~35\ & 
-- VCC)) # (!\inst3|reg_2\(12) & (!\inst3|y_unoffset[10]~35\))))
-- \inst3|y_unoffset[11]~37\ = CARRY((\ADC_in[12]~input_o\ & ((!\inst3|y_unoffset[10]~35\) # (!\inst3|reg_2\(12)))) # (!\ADC_in[12]~input_o\ & (!\inst3|reg_2\(12) & !\inst3|y_unoffset[10]~35\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[12]~input_o\,
	datab => \inst3|reg_2\(12),
	datad => VCC,
	cin => \inst3|y_unoffset[10]~35\,
	combout => \inst3|y_unoffset[11]~36_combout\,
	cout => \inst3|y_unoffset[11]~37\);

-- Location: LCCOMB_X113_Y53_N28
\inst3|y_unoffset[12]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[12]~38_combout\ = ((\inst3|reg_2\(13) $ (\ADC_in[13]~input_o\ $ (\inst3|y_unoffset[11]~37\)))) # (GND)
-- \inst3|y_unoffset[12]~39\ = CARRY((\inst3|reg_2\(13) & ((!\inst3|y_unoffset[11]~37\) # (!\ADC_in[13]~input_o\))) # (!\inst3|reg_2\(13) & (!\ADC_in[13]~input_o\ & !\inst3|y_unoffset[11]~37\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(13),
	datab => \ADC_in[13]~input_o\,
	datad => VCC,
	cin => \inst3|y_unoffset[11]~37\,
	combout => \inst3|y_unoffset[12]~38_combout\,
	cout => \inst3|y_unoffset[12]~39\);

-- Location: LCCOMB_X113_Y53_N30
\inst3|y_unoffset[13]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst3|y_unoffset[13]~40_combout\ = \ADC_in[13]~input_o\ $ (\inst3|y_unoffset[12]~39\ $ (!\inst3|reg_2\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ADC_in[13]~input_o\,
	datad => \inst3|reg_2\(13),
	cin => \inst3|y_unoffset[12]~39\,
	combout => \inst3|y_unoffset[13]~40_combout\);

-- Location: FF_X113_Y53_N31
\inst3|y_unoffset[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[13]~40_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(13));

-- Location: LCCOMB_X114_Y53_N2
\inst|y_unoffset[0]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[0]~14_combout\ = (\inst3|reg_2\(1) & (\ADC_in[1]~input_o\ $ (VCC))) # (!\inst3|reg_2\(1) & (\ADC_in[1]~input_o\ & VCC))
-- \inst|y_unoffset[0]~15\ = CARRY((\inst3|reg_2\(1) & \ADC_in[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(1),
	datab => \ADC_in[1]~input_o\,
	datad => VCC,
	combout => \inst|y_unoffset[0]~14_combout\,
	cout => \inst|y_unoffset[0]~15\);

-- Location: LCCOMB_X114_Y53_N4
\inst|y_unoffset[1]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[1]~16_combout\ = (\ADC_in[2]~input_o\ & ((\inst3|reg_2\(2) & (\inst|y_unoffset[0]~15\ & VCC)) # (!\inst3|reg_2\(2) & (!\inst|y_unoffset[0]~15\)))) # (!\ADC_in[2]~input_o\ & ((\inst3|reg_2\(2) & (!\inst|y_unoffset[0]~15\)) # 
-- (!\inst3|reg_2\(2) & ((\inst|y_unoffset[0]~15\) # (GND)))))
-- \inst|y_unoffset[1]~17\ = CARRY((\ADC_in[2]~input_o\ & (!\inst3|reg_2\(2) & !\inst|y_unoffset[0]~15\)) # (!\ADC_in[2]~input_o\ & ((!\inst|y_unoffset[0]~15\) # (!\inst3|reg_2\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[2]~input_o\,
	datab => \inst3|reg_2\(2),
	datad => VCC,
	cin => \inst|y_unoffset[0]~15\,
	combout => \inst|y_unoffset[1]~16_combout\,
	cout => \inst|y_unoffset[1]~17\);

-- Location: LCCOMB_X114_Y53_N6
\inst|y_unoffset[2]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[2]~18_combout\ = ((\inst3|reg_2\(3) $ (\ADC_in[3]~input_o\ $ (!\inst|y_unoffset[1]~17\)))) # (GND)
-- \inst|y_unoffset[2]~19\ = CARRY((\inst3|reg_2\(3) & ((\ADC_in[3]~input_o\) # (!\inst|y_unoffset[1]~17\))) # (!\inst3|reg_2\(3) & (\ADC_in[3]~input_o\ & !\inst|y_unoffset[1]~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(3),
	datab => \ADC_in[3]~input_o\,
	datad => VCC,
	cin => \inst|y_unoffset[1]~17\,
	combout => \inst|y_unoffset[2]~18_combout\,
	cout => \inst|y_unoffset[2]~19\);

-- Location: LCCOMB_X114_Y53_N8
\inst|y_unoffset[3]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[3]~20_combout\ = (\ADC_in[4]~input_o\ & ((\inst3|reg_2\(4) & (\inst|y_unoffset[2]~19\ & VCC)) # (!\inst3|reg_2\(4) & (!\inst|y_unoffset[2]~19\)))) # (!\ADC_in[4]~input_o\ & ((\inst3|reg_2\(4) & (!\inst|y_unoffset[2]~19\)) # 
-- (!\inst3|reg_2\(4) & ((\inst|y_unoffset[2]~19\) # (GND)))))
-- \inst|y_unoffset[3]~21\ = CARRY((\ADC_in[4]~input_o\ & (!\inst3|reg_2\(4) & !\inst|y_unoffset[2]~19\)) # (!\ADC_in[4]~input_o\ & ((!\inst|y_unoffset[2]~19\) # (!\inst3|reg_2\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[4]~input_o\,
	datab => \inst3|reg_2\(4),
	datad => VCC,
	cin => \inst|y_unoffset[2]~19\,
	combout => \inst|y_unoffset[3]~20_combout\,
	cout => \inst|y_unoffset[3]~21\);

-- Location: LCCOMB_X114_Y53_N10
\inst|y_unoffset[4]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[4]~22_combout\ = ((\inst3|reg_2\(5) $ (\ADC_in[5]~input_o\ $ (!\inst|y_unoffset[3]~21\)))) # (GND)
-- \inst|y_unoffset[4]~23\ = CARRY((\inst3|reg_2\(5) & ((\ADC_in[5]~input_o\) # (!\inst|y_unoffset[3]~21\))) # (!\inst3|reg_2\(5) & (\ADC_in[5]~input_o\ & !\inst|y_unoffset[3]~21\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(5),
	datab => \ADC_in[5]~input_o\,
	datad => VCC,
	cin => \inst|y_unoffset[3]~21\,
	combout => \inst|y_unoffset[4]~22_combout\,
	cout => \inst|y_unoffset[4]~23\);

-- Location: LCCOMB_X114_Y53_N12
\inst|y_unoffset[5]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[5]~24_combout\ = (\inst3|reg_2\(6) & ((\ADC_in[6]~input_o\ & (\inst|y_unoffset[4]~23\ & VCC)) # (!\ADC_in[6]~input_o\ & (!\inst|y_unoffset[4]~23\)))) # (!\inst3|reg_2\(6) & ((\ADC_in[6]~input_o\ & (!\inst|y_unoffset[4]~23\)) # 
-- (!\ADC_in[6]~input_o\ & ((\inst|y_unoffset[4]~23\) # (GND)))))
-- \inst|y_unoffset[5]~25\ = CARRY((\inst3|reg_2\(6) & (!\ADC_in[6]~input_o\ & !\inst|y_unoffset[4]~23\)) # (!\inst3|reg_2\(6) & ((!\inst|y_unoffset[4]~23\) # (!\ADC_in[6]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(6),
	datab => \ADC_in[6]~input_o\,
	datad => VCC,
	cin => \inst|y_unoffset[4]~23\,
	combout => \inst|y_unoffset[5]~24_combout\,
	cout => \inst|y_unoffset[5]~25\);

-- Location: LCCOMB_X114_Y53_N14
\inst|y_unoffset[6]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[6]~26_combout\ = ((\inst3|reg_2\(7) $ (\ADC_in[7]~input_o\ $ (!\inst|y_unoffset[5]~25\)))) # (GND)
-- \inst|y_unoffset[6]~27\ = CARRY((\inst3|reg_2\(7) & ((\ADC_in[7]~input_o\) # (!\inst|y_unoffset[5]~25\))) # (!\inst3|reg_2\(7) & (\ADC_in[7]~input_o\ & !\inst|y_unoffset[5]~25\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(7),
	datab => \ADC_in[7]~input_o\,
	datad => VCC,
	cin => \inst|y_unoffset[5]~25\,
	combout => \inst|y_unoffset[6]~26_combout\,
	cout => \inst|y_unoffset[6]~27\);

-- Location: LCCOMB_X114_Y53_N16
\inst|y_unoffset[7]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[7]~28_combout\ = (\ADC_in[8]~input_o\ & ((\inst3|reg_2\(8) & (\inst|y_unoffset[6]~27\ & VCC)) # (!\inst3|reg_2\(8) & (!\inst|y_unoffset[6]~27\)))) # (!\ADC_in[8]~input_o\ & ((\inst3|reg_2\(8) & (!\inst|y_unoffset[6]~27\)) # 
-- (!\inst3|reg_2\(8) & ((\inst|y_unoffset[6]~27\) # (GND)))))
-- \inst|y_unoffset[7]~29\ = CARRY((\ADC_in[8]~input_o\ & (!\inst3|reg_2\(8) & !\inst|y_unoffset[6]~27\)) # (!\ADC_in[8]~input_o\ & ((!\inst|y_unoffset[6]~27\) # (!\inst3|reg_2\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[8]~input_o\,
	datab => \inst3|reg_2\(8),
	datad => VCC,
	cin => \inst|y_unoffset[6]~27\,
	combout => \inst|y_unoffset[7]~28_combout\,
	cout => \inst|y_unoffset[7]~29\);

-- Location: LCCOMB_X114_Y53_N18
\inst|y_unoffset[8]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[8]~30_combout\ = ((\ADC_in[9]~input_o\ $ (\inst3|reg_2\(9) $ (!\inst|y_unoffset[7]~29\)))) # (GND)
-- \inst|y_unoffset[8]~31\ = CARRY((\ADC_in[9]~input_o\ & ((\inst3|reg_2\(9)) # (!\inst|y_unoffset[7]~29\))) # (!\ADC_in[9]~input_o\ & (\inst3|reg_2\(9) & !\inst|y_unoffset[7]~29\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[9]~input_o\,
	datab => \inst3|reg_2\(9),
	datad => VCC,
	cin => \inst|y_unoffset[7]~29\,
	combout => \inst|y_unoffset[8]~30_combout\,
	cout => \inst|y_unoffset[8]~31\);

-- Location: LCCOMB_X114_Y53_N20
\inst|y_unoffset[9]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[9]~32_combout\ = (\ADC_in[10]~input_o\ & ((\inst3|reg_2\(10) & (\inst|y_unoffset[8]~31\ & VCC)) # (!\inst3|reg_2\(10) & (!\inst|y_unoffset[8]~31\)))) # (!\ADC_in[10]~input_o\ & ((\inst3|reg_2\(10) & (!\inst|y_unoffset[8]~31\)) # 
-- (!\inst3|reg_2\(10) & ((\inst|y_unoffset[8]~31\) # (GND)))))
-- \inst|y_unoffset[9]~33\ = CARRY((\ADC_in[10]~input_o\ & (!\inst3|reg_2\(10) & !\inst|y_unoffset[8]~31\)) # (!\ADC_in[10]~input_o\ & ((!\inst|y_unoffset[8]~31\) # (!\inst3|reg_2\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[10]~input_o\,
	datab => \inst3|reg_2\(10),
	datad => VCC,
	cin => \inst|y_unoffset[8]~31\,
	combout => \inst|y_unoffset[9]~32_combout\,
	cout => \inst|y_unoffset[9]~33\);

-- Location: LCCOMB_X114_Y53_N22
\inst|y_unoffset[10]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[10]~34_combout\ = ((\ADC_in[11]~input_o\ $ (\inst3|reg_2\(11) $ (!\inst|y_unoffset[9]~33\)))) # (GND)
-- \inst|y_unoffset[10]~35\ = CARRY((\ADC_in[11]~input_o\ & ((\inst3|reg_2\(11)) # (!\inst|y_unoffset[9]~33\))) # (!\ADC_in[11]~input_o\ & (\inst3|reg_2\(11) & !\inst|y_unoffset[9]~33\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[11]~input_o\,
	datab => \inst3|reg_2\(11),
	datad => VCC,
	cin => \inst|y_unoffset[9]~33\,
	combout => \inst|y_unoffset[10]~34_combout\,
	cout => \inst|y_unoffset[10]~35\);

-- Location: LCCOMB_X114_Y53_N24
\inst|y_unoffset[11]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[11]~36_combout\ = (\inst3|reg_2\(12) & ((\ADC_in[12]~input_o\ & (\inst|y_unoffset[10]~35\ & VCC)) # (!\ADC_in[12]~input_o\ & (!\inst|y_unoffset[10]~35\)))) # (!\inst3|reg_2\(12) & ((\ADC_in[12]~input_o\ & (!\inst|y_unoffset[10]~35\)) # 
-- (!\ADC_in[12]~input_o\ & ((\inst|y_unoffset[10]~35\) # (GND)))))
-- \inst|y_unoffset[11]~37\ = CARRY((\inst3|reg_2\(12) & (!\ADC_in[12]~input_o\ & !\inst|y_unoffset[10]~35\)) # (!\inst3|reg_2\(12) & ((!\inst|y_unoffset[10]~35\) # (!\ADC_in[12]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(12),
	datab => \ADC_in[12]~input_o\,
	datad => VCC,
	cin => \inst|y_unoffset[10]~35\,
	combout => \inst|y_unoffset[11]~36_combout\,
	cout => \inst|y_unoffset[11]~37\);

-- Location: LCCOMB_X114_Y53_N26
\inst|y_unoffset[12]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[12]~38_combout\ = ((\inst3|reg_2\(13) $ (\ADC_in[13]~input_o\ $ (!\inst|y_unoffset[11]~37\)))) # (GND)
-- \inst|y_unoffset[12]~39\ = CARRY((\inst3|reg_2\(13) & ((\ADC_in[13]~input_o\) # (!\inst|y_unoffset[11]~37\))) # (!\inst3|reg_2\(13) & (\ADC_in[13]~input_o\ & !\inst|y_unoffset[11]~37\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|reg_2\(13),
	datab => \ADC_in[13]~input_o\,
	datad => VCC,
	cin => \inst|y_unoffset[11]~37\,
	combout => \inst|y_unoffset[12]~38_combout\,
	cout => \inst|y_unoffset[12]~39\);

-- Location: LCCOMB_X114_Y53_N28
\inst|y_unoffset[13]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|y_unoffset[13]~40_combout\ = \ADC_in[13]~input_o\ $ (\inst|y_unoffset[12]~39\ $ (\inst3|reg_2\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ADC_in[13]~input_o\,
	datad => \inst3|reg_2\(13),
	cin => \inst|y_unoffset[12]~39\,
	combout => \inst|y_unoffset[13]~40_combout\);

-- Location: FF_X114_Y53_N29
\inst|y_unoffset[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[13]~40_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(13));

-- Location: FF_X113_Y52_N1
\inst1|inst|dffs[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[13]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(11));

-- Location: FF_X112_Y52_N23
\inst1|inst|dffs[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[12]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(10));

-- Location: FF_X112_Y52_N21
\inst1|inst|dffs[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[11]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(9));

-- Location: FF_X112_Y52_N19
\inst1|inst|dffs[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[10]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(8));

-- Location: FF_X112_Y52_N17
\inst1|inst|dffs[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[9]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(7));

-- Location: FF_X112_Y52_N15
\inst1|inst|dffs[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[8]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(6));

-- Location: FF_X112_Y52_N13
\inst1|inst|dffs[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[7]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(5));

-- Location: FF_X112_Y52_N11
\inst1|inst|dffs[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[6]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(4));

-- Location: FF_X112_Y52_N9
\inst1|inst|dffs[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[5]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(3));

-- Location: FF_X112_Y52_N29
\inst1|inst|dffs[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[4]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(2));

-- Location: FF_X112_Y52_N5
\inst1|inst|dffs[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[3]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(1));

-- Location: FF_X112_Y52_N31
\inst1|inst|dffs[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[2]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst|dffs\(0));

-- Location: LCCOMB_X113_Y52_N4
\inst1|inst1|dffs[0]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[0]~14_combout\ = (\ADC_in[1]~input_o\ & (\inst1|inst|dffs\(0) $ (VCC))) # (!\ADC_in[1]~input_o\ & ((\inst1|inst|dffs\(0)) # (GND)))
-- \inst1|inst1|dffs[0]~15\ = CARRY((\inst1|inst|dffs\(0)) # (!\ADC_in[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[1]~input_o\,
	datab => \inst1|inst|dffs\(0),
	datad => VCC,
	combout => \inst1|inst1|dffs[0]~14_combout\,
	cout => \inst1|inst1|dffs[0]~15\);

-- Location: LCCOMB_X113_Y52_N6
\inst1|inst1|dffs[1]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[1]~16_combout\ = (\ADC_in[2]~input_o\ & ((\inst1|inst|dffs\(1) & (!\inst1|inst1|dffs[0]~15\)) # (!\inst1|inst|dffs\(1) & ((\inst1|inst1|dffs[0]~15\) # (GND))))) # (!\ADC_in[2]~input_o\ & ((\inst1|inst|dffs\(1) & (\inst1|inst1|dffs[0]~15\ 
-- & VCC)) # (!\inst1|inst|dffs\(1) & (!\inst1|inst1|dffs[0]~15\))))
-- \inst1|inst1|dffs[1]~17\ = CARRY((\ADC_in[2]~input_o\ & ((!\inst1|inst1|dffs[0]~15\) # (!\inst1|inst|dffs\(1)))) # (!\ADC_in[2]~input_o\ & (!\inst1|inst|dffs\(1) & !\inst1|inst1|dffs[0]~15\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[2]~input_o\,
	datab => \inst1|inst|dffs\(1),
	datad => VCC,
	cin => \inst1|inst1|dffs[0]~15\,
	combout => \inst1|inst1|dffs[1]~16_combout\,
	cout => \inst1|inst1|dffs[1]~17\);

-- Location: LCCOMB_X113_Y52_N8
\inst1|inst1|dffs[2]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[2]~18_combout\ = ((\inst1|inst|dffs\(2) $ (\ADC_in[3]~input_o\ $ (\inst1|inst1|dffs[1]~17\)))) # (GND)
-- \inst1|inst1|dffs[2]~19\ = CARRY((\inst1|inst|dffs\(2) & ((!\inst1|inst1|dffs[1]~17\) # (!\ADC_in[3]~input_o\))) # (!\inst1|inst|dffs\(2) & (!\ADC_in[3]~input_o\ & !\inst1|inst1|dffs[1]~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(2),
	datab => \ADC_in[3]~input_o\,
	datad => VCC,
	cin => \inst1|inst1|dffs[1]~17\,
	combout => \inst1|inst1|dffs[2]~18_combout\,
	cout => \inst1|inst1|dffs[2]~19\);

-- Location: LCCOMB_X113_Y52_N10
\inst1|inst1|dffs[3]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[3]~20_combout\ = (\inst1|inst|dffs\(3) & ((\ADC_in[4]~input_o\ & (!\inst1|inst1|dffs[2]~19\)) # (!\ADC_in[4]~input_o\ & (\inst1|inst1|dffs[2]~19\ & VCC)))) # (!\inst1|inst|dffs\(3) & ((\ADC_in[4]~input_o\ & ((\inst1|inst1|dffs[2]~19\) # 
-- (GND))) # (!\ADC_in[4]~input_o\ & (!\inst1|inst1|dffs[2]~19\))))
-- \inst1|inst1|dffs[3]~21\ = CARRY((\inst1|inst|dffs\(3) & (\ADC_in[4]~input_o\ & !\inst1|inst1|dffs[2]~19\)) # (!\inst1|inst|dffs\(3) & ((\ADC_in[4]~input_o\) # (!\inst1|inst1|dffs[2]~19\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(3),
	datab => \ADC_in[4]~input_o\,
	datad => VCC,
	cin => \inst1|inst1|dffs[2]~19\,
	combout => \inst1|inst1|dffs[3]~20_combout\,
	cout => \inst1|inst1|dffs[3]~21\);

-- Location: LCCOMB_X113_Y52_N12
\inst1|inst1|dffs[4]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[4]~22_combout\ = ((\inst1|inst|dffs\(4) $ (\ADC_in[5]~input_o\ $ (\inst1|inst1|dffs[3]~21\)))) # (GND)
-- \inst1|inst1|dffs[4]~23\ = CARRY((\inst1|inst|dffs\(4) & ((!\inst1|inst1|dffs[3]~21\) # (!\ADC_in[5]~input_o\))) # (!\inst1|inst|dffs\(4) & (!\ADC_in[5]~input_o\ & !\inst1|inst1|dffs[3]~21\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(4),
	datab => \ADC_in[5]~input_o\,
	datad => VCC,
	cin => \inst1|inst1|dffs[3]~21\,
	combout => \inst1|inst1|dffs[4]~22_combout\,
	cout => \inst1|inst1|dffs[4]~23\);

-- Location: LCCOMB_X113_Y52_N14
\inst1|inst1|dffs[5]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[5]~24_combout\ = (\inst1|inst|dffs\(5) & ((\ADC_in[6]~input_o\ & (!\inst1|inst1|dffs[4]~23\)) # (!\ADC_in[6]~input_o\ & (\inst1|inst1|dffs[4]~23\ & VCC)))) # (!\inst1|inst|dffs\(5) & ((\ADC_in[6]~input_o\ & ((\inst1|inst1|dffs[4]~23\) # 
-- (GND))) # (!\ADC_in[6]~input_o\ & (!\inst1|inst1|dffs[4]~23\))))
-- \inst1|inst1|dffs[5]~25\ = CARRY((\inst1|inst|dffs\(5) & (\ADC_in[6]~input_o\ & !\inst1|inst1|dffs[4]~23\)) # (!\inst1|inst|dffs\(5) & ((\ADC_in[6]~input_o\) # (!\inst1|inst1|dffs[4]~23\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(5),
	datab => \ADC_in[6]~input_o\,
	datad => VCC,
	cin => \inst1|inst1|dffs[4]~23\,
	combout => \inst1|inst1|dffs[5]~24_combout\,
	cout => \inst1|inst1|dffs[5]~25\);

-- Location: LCCOMB_X113_Y52_N16
\inst1|inst1|dffs[6]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[6]~26_combout\ = ((\inst1|inst|dffs\(6) $ (\ADC_in[7]~input_o\ $ (\inst1|inst1|dffs[5]~25\)))) # (GND)
-- \inst1|inst1|dffs[6]~27\ = CARRY((\inst1|inst|dffs\(6) & ((!\inst1|inst1|dffs[5]~25\) # (!\ADC_in[7]~input_o\))) # (!\inst1|inst|dffs\(6) & (!\ADC_in[7]~input_o\ & !\inst1|inst1|dffs[5]~25\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(6),
	datab => \ADC_in[7]~input_o\,
	datad => VCC,
	cin => \inst1|inst1|dffs[5]~25\,
	combout => \inst1|inst1|dffs[6]~26_combout\,
	cout => \inst1|inst1|dffs[6]~27\);

-- Location: LCCOMB_X113_Y52_N18
\inst1|inst1|dffs[7]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[7]~28_combout\ = (\inst1|inst|dffs\(7) & ((\ADC_in[8]~input_o\ & (!\inst1|inst1|dffs[6]~27\)) # (!\ADC_in[8]~input_o\ & (\inst1|inst1|dffs[6]~27\ & VCC)))) # (!\inst1|inst|dffs\(7) & ((\ADC_in[8]~input_o\ & ((\inst1|inst1|dffs[6]~27\) # 
-- (GND))) # (!\ADC_in[8]~input_o\ & (!\inst1|inst1|dffs[6]~27\))))
-- \inst1|inst1|dffs[7]~29\ = CARRY((\inst1|inst|dffs\(7) & (\ADC_in[8]~input_o\ & !\inst1|inst1|dffs[6]~27\)) # (!\inst1|inst|dffs\(7) & ((\ADC_in[8]~input_o\) # (!\inst1|inst1|dffs[6]~27\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(7),
	datab => \ADC_in[8]~input_o\,
	datad => VCC,
	cin => \inst1|inst1|dffs[6]~27\,
	combout => \inst1|inst1|dffs[7]~28_combout\,
	cout => \inst1|inst1|dffs[7]~29\);

-- Location: LCCOMB_X113_Y52_N20
\inst1|inst1|dffs[8]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[8]~30_combout\ = ((\ADC_in[9]~input_o\ $ (\inst1|inst|dffs\(8) $ (\inst1|inst1|dffs[7]~29\)))) # (GND)
-- \inst1|inst1|dffs[8]~31\ = CARRY((\ADC_in[9]~input_o\ & (\inst1|inst|dffs\(8) & !\inst1|inst1|dffs[7]~29\)) # (!\ADC_in[9]~input_o\ & ((\inst1|inst|dffs\(8)) # (!\inst1|inst1|dffs[7]~29\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[9]~input_o\,
	datab => \inst1|inst|dffs\(8),
	datad => VCC,
	cin => \inst1|inst1|dffs[7]~29\,
	combout => \inst1|inst1|dffs[8]~30_combout\,
	cout => \inst1|inst1|dffs[8]~31\);

-- Location: LCCOMB_X113_Y52_N22
\inst1|inst1|dffs[9]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[9]~32_combout\ = (\ADC_in[10]~input_o\ & ((\inst1|inst|dffs\(9) & (!\inst1|inst1|dffs[8]~31\)) # (!\inst1|inst|dffs\(9) & ((\inst1|inst1|dffs[8]~31\) # (GND))))) # (!\ADC_in[10]~input_o\ & ((\inst1|inst|dffs\(9) & 
-- (\inst1|inst1|dffs[8]~31\ & VCC)) # (!\inst1|inst|dffs\(9) & (!\inst1|inst1|dffs[8]~31\))))
-- \inst1|inst1|dffs[9]~33\ = CARRY((\ADC_in[10]~input_o\ & ((!\inst1|inst1|dffs[8]~31\) # (!\inst1|inst|dffs\(9)))) # (!\ADC_in[10]~input_o\ & (!\inst1|inst|dffs\(9) & !\inst1|inst1|dffs[8]~31\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[10]~input_o\,
	datab => \inst1|inst|dffs\(9),
	datad => VCC,
	cin => \inst1|inst1|dffs[8]~31\,
	combout => \inst1|inst1|dffs[9]~32_combout\,
	cout => \inst1|inst1|dffs[9]~33\);

-- Location: LCCOMB_X113_Y52_N24
\inst1|inst1|dffs[10]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[10]~34_combout\ = ((\ADC_in[11]~input_o\ $ (\inst1|inst|dffs\(10) $ (\inst1|inst1|dffs[9]~33\)))) # (GND)
-- \inst1|inst1|dffs[10]~35\ = CARRY((\ADC_in[11]~input_o\ & (\inst1|inst|dffs\(10) & !\inst1|inst1|dffs[9]~33\)) # (!\ADC_in[11]~input_o\ & ((\inst1|inst|dffs\(10)) # (!\inst1|inst1|dffs[9]~33\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[11]~input_o\,
	datab => \inst1|inst|dffs\(10),
	datad => VCC,
	cin => \inst1|inst1|dffs[9]~33\,
	combout => \inst1|inst1|dffs[10]~34_combout\,
	cout => \inst1|inst1|dffs[10]~35\);

-- Location: LCCOMB_X113_Y52_N26
\inst1|inst1|dffs[11]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[11]~36_combout\ = (\ADC_in[12]~input_o\ & ((\inst1|inst|dffs\(11) & (!\inst1|inst1|dffs[10]~35\)) # (!\inst1|inst|dffs\(11) & ((\inst1|inst1|dffs[10]~35\) # (GND))))) # (!\ADC_in[12]~input_o\ & ((\inst1|inst|dffs\(11) & 
-- (\inst1|inst1|dffs[10]~35\ & VCC)) # (!\inst1|inst|dffs\(11) & (!\inst1|inst1|dffs[10]~35\))))
-- \inst1|inst1|dffs[11]~37\ = CARRY((\ADC_in[12]~input_o\ & ((!\inst1|inst1|dffs[10]~35\) # (!\inst1|inst|dffs\(11)))) # (!\ADC_in[12]~input_o\ & (!\inst1|inst|dffs\(11) & !\inst1|inst1|dffs[10]~35\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[12]~input_o\,
	datab => \inst1|inst|dffs\(11),
	datad => VCC,
	cin => \inst1|inst1|dffs[10]~35\,
	combout => \inst1|inst1|dffs[11]~36_combout\,
	cout => \inst1|inst1|dffs[11]~37\);

-- Location: LCCOMB_X113_Y52_N28
\inst1|inst1|dffs[12]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[12]~38_combout\ = ((\inst1|inst|dffs\(11) $ (\ADC_in[13]~input_o\ $ (\inst1|inst1|dffs[11]~37\)))) # (GND)
-- \inst1|inst1|dffs[12]~39\ = CARRY((\inst1|inst|dffs\(11) & ((!\inst1|inst1|dffs[11]~37\) # (!\ADC_in[13]~input_o\))) # (!\inst1|inst|dffs\(11) & (!\ADC_in[13]~input_o\ & !\inst1|inst1|dffs[11]~37\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(11),
	datab => \ADC_in[13]~input_o\,
	datad => VCC,
	cin => \inst1|inst1|dffs[11]~37\,
	combout => \inst1|inst1|dffs[12]~38_combout\,
	cout => \inst1|inst1|dffs[12]~39\);

-- Location: LCCOMB_X113_Y52_N30
\inst1|inst1|dffs[13]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[13]~40_combout\ = \ADC_in[13]~input_o\ $ (\inst1|inst1|dffs[12]~39\ $ (!\inst1|inst|dffs\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ADC_in[13]~input_o\,
	datad => \inst1|inst|dffs\(11),
	cin => \inst1|inst1|dffs[12]~39\,
	combout => \inst1|inst1|dffs[13]~40_combout\);

-- Location: FF_X113_Y52_N31
\inst1|inst1|dffs[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[13]~40_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(13));

-- Location: FF_X113_Y52_N29
\inst1|inst1|dffs[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[12]~38_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(12));

-- Location: FF_X113_Y52_N27
\inst1|inst1|dffs[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[11]~36_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(11));

-- Location: FF_X113_Y52_N25
\inst1|inst1|dffs[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[10]~34_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(10));

-- Location: FF_X113_Y52_N23
\inst1|inst1|dffs[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[9]~32_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(9));

-- Location: FF_X113_Y52_N21
\inst1|inst1|dffs[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[8]~30_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(8));

-- Location: FF_X113_Y52_N19
\inst1|inst1|dffs[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[7]~28_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(7));

-- Location: FF_X113_Y52_N17
\inst1|inst1|dffs[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[6]~26_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(6));

-- Location: FF_X113_Y52_N15
\inst1|inst1|dffs[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[5]~24_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(5));

-- Location: FF_X113_Y52_N13
\inst1|inst1|dffs[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[4]~22_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(4));

-- Location: FF_X113_Y52_N11
\inst1|inst1|dffs[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[3]~20_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(3));

-- Location: FF_X113_Y52_N9
\inst1|inst1|dffs[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[2]~18_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(2));

-- Location: FF_X113_Y52_N7
\inst1|inst1|dffs[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[1]~16_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(1));

-- Location: LCCOMB_X114_Y52_N0
\inst1|inst1|dffs[0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst1|dffs[0]~feeder_combout\ = \inst1|inst1|dffs[0]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst1|inst1|dffs[0]~14_combout\,
	combout => \inst1|inst1|dffs[0]~feeder_combout\);

-- Location: FF_X114_Y52_N1
\inst1|inst1|dffs[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst1|dffs[0]~feeder_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst1|dffs\(0));

-- Location: LCCOMB_X114_Y52_N2
\inst1|inst5|dffs[0]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[0]~14_combout\ = (\ADC_in[2]~input_o\ & (\inst1|inst1|dffs\(0) $ (VCC))) # (!\ADC_in[2]~input_o\ & (\inst1|inst1|dffs\(0) & VCC))
-- \inst1|inst5|dffs[0]~15\ = CARRY((\ADC_in[2]~input_o\ & \inst1|inst1|dffs\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[2]~input_o\,
	datab => \inst1|inst1|dffs\(0),
	datad => VCC,
	combout => \inst1|inst5|dffs[0]~14_combout\,
	cout => \inst1|inst5|dffs[0]~15\);

-- Location: LCCOMB_X114_Y52_N4
\inst1|inst5|dffs[1]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[1]~16_combout\ = (\ADC_in[3]~input_o\ & ((\inst1|inst1|dffs\(1) & (\inst1|inst5|dffs[0]~15\ & VCC)) # (!\inst1|inst1|dffs\(1) & (!\inst1|inst5|dffs[0]~15\)))) # (!\ADC_in[3]~input_o\ & ((\inst1|inst1|dffs\(1) & 
-- (!\inst1|inst5|dffs[0]~15\)) # (!\inst1|inst1|dffs\(1) & ((\inst1|inst5|dffs[0]~15\) # (GND)))))
-- \inst1|inst5|dffs[1]~17\ = CARRY((\ADC_in[3]~input_o\ & (!\inst1|inst1|dffs\(1) & !\inst1|inst5|dffs[0]~15\)) # (!\ADC_in[3]~input_o\ & ((!\inst1|inst5|dffs[0]~15\) # (!\inst1|inst1|dffs\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[3]~input_o\,
	datab => \inst1|inst1|dffs\(1),
	datad => VCC,
	cin => \inst1|inst5|dffs[0]~15\,
	combout => \inst1|inst5|dffs[1]~16_combout\,
	cout => \inst1|inst5|dffs[1]~17\);

-- Location: LCCOMB_X114_Y52_N6
\inst1|inst5|dffs[2]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[2]~18_combout\ = ((\inst1|inst1|dffs\(2) $ (\ADC_in[4]~input_o\ $ (!\inst1|inst5|dffs[1]~17\)))) # (GND)
-- \inst1|inst5|dffs[2]~19\ = CARRY((\inst1|inst1|dffs\(2) & ((\ADC_in[4]~input_o\) # (!\inst1|inst5|dffs[1]~17\))) # (!\inst1|inst1|dffs\(2) & (\ADC_in[4]~input_o\ & !\inst1|inst5|dffs[1]~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst1|dffs\(2),
	datab => \ADC_in[4]~input_o\,
	datad => VCC,
	cin => \inst1|inst5|dffs[1]~17\,
	combout => \inst1|inst5|dffs[2]~18_combout\,
	cout => \inst1|inst5|dffs[2]~19\);

-- Location: LCCOMB_X114_Y52_N8
\inst1|inst5|dffs[3]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[3]~20_combout\ = (\inst1|inst1|dffs\(3) & ((\ADC_in[5]~input_o\ & (\inst1|inst5|dffs[2]~19\ & VCC)) # (!\ADC_in[5]~input_o\ & (!\inst1|inst5|dffs[2]~19\)))) # (!\inst1|inst1|dffs\(3) & ((\ADC_in[5]~input_o\ & (!\inst1|inst5|dffs[2]~19\)) 
-- # (!\ADC_in[5]~input_o\ & ((\inst1|inst5|dffs[2]~19\) # (GND)))))
-- \inst1|inst5|dffs[3]~21\ = CARRY((\inst1|inst1|dffs\(3) & (!\ADC_in[5]~input_o\ & !\inst1|inst5|dffs[2]~19\)) # (!\inst1|inst1|dffs\(3) & ((!\inst1|inst5|dffs[2]~19\) # (!\ADC_in[5]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst1|dffs\(3),
	datab => \ADC_in[5]~input_o\,
	datad => VCC,
	cin => \inst1|inst5|dffs[2]~19\,
	combout => \inst1|inst5|dffs[3]~20_combout\,
	cout => \inst1|inst5|dffs[3]~21\);

-- Location: LCCOMB_X114_Y52_N10
\inst1|inst5|dffs[4]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[4]~22_combout\ = ((\inst1|inst1|dffs\(4) $ (\ADC_in[6]~input_o\ $ (!\inst1|inst5|dffs[3]~21\)))) # (GND)
-- \inst1|inst5|dffs[4]~23\ = CARRY((\inst1|inst1|dffs\(4) & ((\ADC_in[6]~input_o\) # (!\inst1|inst5|dffs[3]~21\))) # (!\inst1|inst1|dffs\(4) & (\ADC_in[6]~input_o\ & !\inst1|inst5|dffs[3]~21\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst1|dffs\(4),
	datab => \ADC_in[6]~input_o\,
	datad => VCC,
	cin => \inst1|inst5|dffs[3]~21\,
	combout => \inst1|inst5|dffs[4]~22_combout\,
	cout => \inst1|inst5|dffs[4]~23\);

-- Location: LCCOMB_X114_Y52_N12
\inst1|inst5|dffs[5]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[5]~24_combout\ = (\inst1|inst1|dffs\(5) & ((\ADC_in[7]~input_o\ & (\inst1|inst5|dffs[4]~23\ & VCC)) # (!\ADC_in[7]~input_o\ & (!\inst1|inst5|dffs[4]~23\)))) # (!\inst1|inst1|dffs\(5) & ((\ADC_in[7]~input_o\ & (!\inst1|inst5|dffs[4]~23\)) 
-- # (!\ADC_in[7]~input_o\ & ((\inst1|inst5|dffs[4]~23\) # (GND)))))
-- \inst1|inst5|dffs[5]~25\ = CARRY((\inst1|inst1|dffs\(5) & (!\ADC_in[7]~input_o\ & !\inst1|inst5|dffs[4]~23\)) # (!\inst1|inst1|dffs\(5) & ((!\inst1|inst5|dffs[4]~23\) # (!\ADC_in[7]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst1|dffs\(5),
	datab => \ADC_in[7]~input_o\,
	datad => VCC,
	cin => \inst1|inst5|dffs[4]~23\,
	combout => \inst1|inst5|dffs[5]~24_combout\,
	cout => \inst1|inst5|dffs[5]~25\);

-- Location: LCCOMB_X114_Y52_N14
\inst1|inst5|dffs[6]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[6]~26_combout\ = ((\inst1|inst1|dffs\(6) $ (\ADC_in[8]~input_o\ $ (!\inst1|inst5|dffs[5]~25\)))) # (GND)
-- \inst1|inst5|dffs[6]~27\ = CARRY((\inst1|inst1|dffs\(6) & ((\ADC_in[8]~input_o\) # (!\inst1|inst5|dffs[5]~25\))) # (!\inst1|inst1|dffs\(6) & (\ADC_in[8]~input_o\ & !\inst1|inst5|dffs[5]~25\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst1|dffs\(6),
	datab => \ADC_in[8]~input_o\,
	datad => VCC,
	cin => \inst1|inst5|dffs[5]~25\,
	combout => \inst1|inst5|dffs[6]~26_combout\,
	cout => \inst1|inst5|dffs[6]~27\);

-- Location: LCCOMB_X114_Y52_N16
\inst1|inst5|dffs[7]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[7]~28_combout\ = (\ADC_in[9]~input_o\ & ((\inst1|inst1|dffs\(7) & (\inst1|inst5|dffs[6]~27\ & VCC)) # (!\inst1|inst1|dffs\(7) & (!\inst1|inst5|dffs[6]~27\)))) # (!\ADC_in[9]~input_o\ & ((\inst1|inst1|dffs\(7) & 
-- (!\inst1|inst5|dffs[6]~27\)) # (!\inst1|inst1|dffs\(7) & ((\inst1|inst5|dffs[6]~27\) # (GND)))))
-- \inst1|inst5|dffs[7]~29\ = CARRY((\ADC_in[9]~input_o\ & (!\inst1|inst1|dffs\(7) & !\inst1|inst5|dffs[6]~27\)) # (!\ADC_in[9]~input_o\ & ((!\inst1|inst5|dffs[6]~27\) # (!\inst1|inst1|dffs\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[9]~input_o\,
	datab => \inst1|inst1|dffs\(7),
	datad => VCC,
	cin => \inst1|inst5|dffs[6]~27\,
	combout => \inst1|inst5|dffs[7]~28_combout\,
	cout => \inst1|inst5|dffs[7]~29\);

-- Location: LCCOMB_X114_Y52_N18
\inst1|inst5|dffs[8]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[8]~30_combout\ = ((\ADC_in[10]~input_o\ $ (\inst1|inst1|dffs\(8) $ (!\inst1|inst5|dffs[7]~29\)))) # (GND)
-- \inst1|inst5|dffs[8]~31\ = CARRY((\ADC_in[10]~input_o\ & ((\inst1|inst1|dffs\(8)) # (!\inst1|inst5|dffs[7]~29\))) # (!\ADC_in[10]~input_o\ & (\inst1|inst1|dffs\(8) & !\inst1|inst5|dffs[7]~29\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[10]~input_o\,
	datab => \inst1|inst1|dffs\(8),
	datad => VCC,
	cin => \inst1|inst5|dffs[7]~29\,
	combout => \inst1|inst5|dffs[8]~30_combout\,
	cout => \inst1|inst5|dffs[8]~31\);

-- Location: LCCOMB_X114_Y52_N20
\inst1|inst5|dffs[9]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[9]~32_combout\ = (\ADC_in[11]~input_o\ & ((\inst1|inst1|dffs\(9) & (\inst1|inst5|dffs[8]~31\ & VCC)) # (!\inst1|inst1|dffs\(9) & (!\inst1|inst5|dffs[8]~31\)))) # (!\ADC_in[11]~input_o\ & ((\inst1|inst1|dffs\(9) & 
-- (!\inst1|inst5|dffs[8]~31\)) # (!\inst1|inst1|dffs\(9) & ((\inst1|inst5|dffs[8]~31\) # (GND)))))
-- \inst1|inst5|dffs[9]~33\ = CARRY((\ADC_in[11]~input_o\ & (!\inst1|inst1|dffs\(9) & !\inst1|inst5|dffs[8]~31\)) # (!\ADC_in[11]~input_o\ & ((!\inst1|inst5|dffs[8]~31\) # (!\inst1|inst1|dffs\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[11]~input_o\,
	datab => \inst1|inst1|dffs\(9),
	datad => VCC,
	cin => \inst1|inst5|dffs[8]~31\,
	combout => \inst1|inst5|dffs[9]~32_combout\,
	cout => \inst1|inst5|dffs[9]~33\);

-- Location: LCCOMB_X114_Y52_N22
\inst1|inst5|dffs[10]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[10]~34_combout\ = ((\ADC_in[12]~input_o\ $ (\inst1|inst1|dffs\(10) $ (!\inst1|inst5|dffs[9]~33\)))) # (GND)
-- \inst1|inst5|dffs[10]~35\ = CARRY((\ADC_in[12]~input_o\ & ((\inst1|inst1|dffs\(10)) # (!\inst1|inst5|dffs[9]~33\))) # (!\ADC_in[12]~input_o\ & (\inst1|inst1|dffs\(10) & !\inst1|inst5|dffs[9]~33\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[12]~input_o\,
	datab => \inst1|inst1|dffs\(10),
	datad => VCC,
	cin => \inst1|inst5|dffs[9]~33\,
	combout => \inst1|inst5|dffs[10]~34_combout\,
	cout => \inst1|inst5|dffs[10]~35\);

-- Location: LCCOMB_X114_Y52_N24
\inst1|inst5|dffs[11]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[11]~36_combout\ = (\inst1|inst1|dffs\(11) & ((\ADC_in[13]~input_o\ & (\inst1|inst5|dffs[10]~35\ & VCC)) # (!\ADC_in[13]~input_o\ & (!\inst1|inst5|dffs[10]~35\)))) # (!\inst1|inst1|dffs\(11) & ((\ADC_in[13]~input_o\ & 
-- (!\inst1|inst5|dffs[10]~35\)) # (!\ADC_in[13]~input_o\ & ((\inst1|inst5|dffs[10]~35\) # (GND)))))
-- \inst1|inst5|dffs[11]~37\ = CARRY((\inst1|inst1|dffs\(11) & (!\ADC_in[13]~input_o\ & !\inst1|inst5|dffs[10]~35\)) # (!\inst1|inst1|dffs\(11) & ((!\inst1|inst5|dffs[10]~35\) # (!\ADC_in[13]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst1|dffs\(11),
	datab => \ADC_in[13]~input_o\,
	datad => VCC,
	cin => \inst1|inst5|dffs[10]~35\,
	combout => \inst1|inst5|dffs[11]~36_combout\,
	cout => \inst1|inst5|dffs[11]~37\);

-- Location: LCCOMB_X114_Y52_N26
\inst1|inst5|dffs[12]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[12]~38_combout\ = ((\inst1|inst1|dffs\(12) $ (\ADC_in[13]~input_o\ $ (!\inst1|inst5|dffs[11]~37\)))) # (GND)
-- \inst1|inst5|dffs[12]~39\ = CARRY((\inst1|inst1|dffs\(12) & ((\ADC_in[13]~input_o\) # (!\inst1|inst5|dffs[11]~37\))) # (!\inst1|inst1|dffs\(12) & (\ADC_in[13]~input_o\ & !\inst1|inst5|dffs[11]~37\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst1|dffs\(12),
	datab => \ADC_in[13]~input_o\,
	datad => VCC,
	cin => \inst1|inst5|dffs[11]~37\,
	combout => \inst1|inst5|dffs[12]~38_combout\,
	cout => \inst1|inst5|dffs[12]~39\);

-- Location: LCCOMB_X114_Y52_N28
\inst1|inst5|dffs[13]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|inst5|dffs[13]~40_combout\ = \ADC_in[13]~input_o\ $ (\inst1|inst5|dffs[12]~39\ $ (!\inst1|inst1|dffs\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ADC_in[13]~input_o\,
	datad => \inst1|inst1|dffs\(13),
	cin => \inst1|inst5|dffs[12]~39\,
	combout => \inst1|inst5|dffs[13]~40_combout\);

-- Location: FF_X114_Y52_N29
\inst1|inst5|dffs[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[13]~40_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(13));

-- Location: FF_X113_Y52_N3
\inst2|inst2|dffs[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \inst1|inst|dffs\(11),
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(13));

-- Location: FF_X112_Y52_N1
\inst2|inst|dffs[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \ADC_in[1]~input_o\,
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst|dffs\(1));

-- Location: LCCOMB_X112_Y52_N0
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~0_combout\ = (\ADC_in[2]~input_o\ & (\inst2|inst|dffs\(1) $ (VCC))) # (!\ADC_in[2]~input_o\ & (\inst2|inst|dffs\(1) & VCC))
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\ = CARRY((\ADC_in[2]~input_o\ & \inst2|inst|dffs\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[2]~input_o\,
	datab => \inst2|inst|dffs\(1),
	datad => VCC,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~0_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\);

-- Location: LCCOMB_X112_Y52_N2
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2_combout\ = (\inst1|inst|dffs\(0) & ((\ADC_in[3]~input_o\ & (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\ & VCC)) # (!\ADC_in[3]~input_o\ & 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\)))) # (!\inst1|inst|dffs\(0) & ((\ADC_in[3]~input_o\ & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\)) # (!\ADC_in[3]~input_o\ & 
-- ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\) # (GND)))))
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~3\ = CARRY((\inst1|inst|dffs\(0) & (!\ADC_in[3]~input_o\ & !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\)) # (!\inst1|inst|dffs\(0) & 
-- ((!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\) # (!\ADC_in[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(0),
	datab => \ADC_in[3]~input_o\,
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~1\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~3\);

-- Location: LCCOMB_X112_Y52_N4
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~4_combout\ = ((\ADC_in[4]~input_o\ $ (\inst1|inst|dffs\(1) $ (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~3\)))) # (GND)
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\ = CARRY((\ADC_in[4]~input_o\ & ((\inst1|inst|dffs\(1)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~3\))) # (!\ADC_in[4]~input_o\ & (\inst1|inst|dffs\(1) & 
-- !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[4]~input_o\,
	datab => \inst1|inst|dffs\(1),
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~3\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~4_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\);

-- Location: LCCOMB_X112_Y52_N6
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6_combout\ = (\ADC_in[5]~input_o\ & ((\inst1|inst|dffs\(2) & (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\ & VCC)) # (!\inst1|inst|dffs\(2) & 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\)))) # (!\ADC_in[5]~input_o\ & ((\inst1|inst|dffs\(2) & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\)) # (!\inst1|inst|dffs\(2) & 
-- ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\) # (GND)))))
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~7\ = CARRY((\ADC_in[5]~input_o\ & (!\inst1|inst|dffs\(2) & !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\)) # (!\ADC_in[5]~input_o\ & 
-- ((!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\) # (!\inst1|inst|dffs\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[5]~input_o\,
	datab => \inst1|inst|dffs\(2),
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~5\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~7\);

-- Location: LCCOMB_X112_Y52_N8
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~8_combout\ = ((\ADC_in[6]~input_o\ $ (\inst1|inst|dffs\(3) $ (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~7\)))) # (GND)
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\ = CARRY((\ADC_in[6]~input_o\ & ((\inst1|inst|dffs\(3)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~7\))) # (!\ADC_in[6]~input_o\ & (\inst1|inst|dffs\(3) & 
-- !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[6]~input_o\,
	datab => \inst1|inst|dffs\(3),
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~7\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~8_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\);

-- Location: LCCOMB_X112_Y52_N10
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\ = (\inst1|inst|dffs\(4) & ((\ADC_in[7]~input_o\ & (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\ & VCC)) # (!\ADC_in[7]~input_o\ & 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\)))) # (!\inst1|inst|dffs\(4) & ((\ADC_in[7]~input_o\ & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\)) # (!\ADC_in[7]~input_o\ & 
-- ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\) # (GND)))))
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~11\ = CARRY((\inst1|inst|dffs\(4) & (!\ADC_in[7]~input_o\ & !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\)) # (!\inst1|inst|dffs\(4) & 
-- ((!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\) # (!\ADC_in[7]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(4),
	datab => \ADC_in[7]~input_o\,
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~9\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~11\);

-- Location: LCCOMB_X112_Y52_N12
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~12_combout\ = ((\inst1|inst|dffs\(5) $ (\ADC_in[8]~input_o\ $ (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~11\)))) # (GND)
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\ = CARRY((\inst1|inst|dffs\(5) & ((\ADC_in[8]~input_o\) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~11\))) # (!\inst1|inst|dffs\(5) & (\ADC_in[8]~input_o\ & 
-- !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(5),
	datab => \ADC_in[8]~input_o\,
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~11\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~12_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\);

-- Location: LCCOMB_X112_Y52_N14
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\ = (\ADC_in[9]~input_o\ & ((\inst1|inst|dffs\(6) & (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\ & VCC)) # (!\inst1|inst|dffs\(6) & 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\)))) # (!\ADC_in[9]~input_o\ & ((\inst1|inst|dffs\(6) & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\)) # (!\inst1|inst|dffs\(6) & 
-- ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\) # (GND)))))
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~15\ = CARRY((\ADC_in[9]~input_o\ & (!\inst1|inst|dffs\(6) & !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\)) # (!\ADC_in[9]~input_o\ & 
-- ((!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\) # (!\inst1|inst|dffs\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[9]~input_o\,
	datab => \inst1|inst|dffs\(6),
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~13\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~15\);

-- Location: LCCOMB_X112_Y52_N16
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~16_combout\ = ((\ADC_in[10]~input_o\ $ (\inst1|inst|dffs\(7) $ (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~15\)))) # (GND)
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\ = CARRY((\ADC_in[10]~input_o\ & ((\inst1|inst|dffs\(7)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~15\))) # (!\ADC_in[10]~input_o\ & (\inst1|inst|dffs\(7) & 
-- !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~15\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[10]~input_o\,
	datab => \inst1|inst|dffs\(7),
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~15\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~16_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\);

-- Location: LCCOMB_X112_Y52_N18
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\ = (\inst1|inst|dffs\(8) & ((\ADC_in[11]~input_o\ & (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\ & VCC)) # (!\ADC_in[11]~input_o\ & 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\)))) # (!\inst1|inst|dffs\(8) & ((\ADC_in[11]~input_o\ & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\)) # (!\ADC_in[11]~input_o\ & 
-- ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\) # (GND)))))
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~19\ = CARRY((\inst1|inst|dffs\(8) & (!\ADC_in[11]~input_o\ & !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\)) # (!\inst1|inst|dffs\(8) & 
-- ((!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\) # (!\ADC_in[11]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(8),
	datab => \ADC_in[11]~input_o\,
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~17\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~19\);

-- Location: LCCOMB_X112_Y52_N20
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~20_combout\ = ((\ADC_in[12]~input_o\ $ (\inst1|inst|dffs\(9) $ (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~19\)))) # (GND)
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\ = CARRY((\ADC_in[12]~input_o\ & ((\inst1|inst|dffs\(9)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~19\))) # (!\ADC_in[12]~input_o\ & (\inst1|inst|dffs\(9) & 
-- !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~19\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[12]~input_o\,
	datab => \inst1|inst|dffs\(9),
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~19\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~20_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\);

-- Location: LCCOMB_X112_Y52_N22
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\ = (\inst1|inst|dffs\(10) & ((\ADC_in[13]~input_o\ & (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\ & VCC)) # (!\ADC_in[13]~input_o\ & 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\)))) # (!\inst1|inst|dffs\(10) & ((\ADC_in[13]~input_o\ & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\)) # (!\ADC_in[13]~input_o\ & 
-- ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\) # (GND)))))
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~23\ = CARRY((\inst1|inst|dffs\(10) & (!\ADC_in[13]~input_o\ & !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\)) # (!\inst1|inst|dffs\(10) & 
-- ((!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\) # (!\ADC_in[13]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(10),
	datab => \ADC_in[13]~input_o\,
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~21\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~23\);

-- Location: LCCOMB_X112_Y52_N24
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~24_combout\ = ((\ADC_in[13]~input_o\ $ (\inst1|inst|dffs\(11) $ (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~23\)))) # (GND)
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~25\ = CARRY((\ADC_in[13]~input_o\ & ((\inst1|inst|dffs\(11)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~23\))) # (!\ADC_in[13]~input_o\ & (\inst1|inst|dffs\(11) & 
-- !\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~23\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ADC_in[13]~input_o\,
	datab => \inst1|inst|dffs\(11),
	datad => VCC,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~23\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~24_combout\,
	cout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~25\);

-- Location: LCCOMB_X112_Y52_N26
\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[13]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[13]~26_combout\ = \inst1|inst|dffs\(11) $ (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~25\ $ (\ADC_in[13]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst|dffs\(11),
	datad => \ADC_in[13]~input_o\,
	cin => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~25\,
	combout => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[13]~26_combout\);

-- Location: LCCOMB_X110_Y52_N4
\inst2|inst2|dffs[12]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst2|dffs[12]~feeder_combout\ = \inst1|inst|dffs\(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \inst1|inst|dffs\(10),
	combout => \inst2|inst2|dffs[12]~feeder_combout\);

-- Location: FF_X110_Y52_N5
\inst2|inst2|dffs[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst2|dffs[12]~feeder_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(12));

-- Location: FF_X112_Y52_N7
\inst2|inst2|dffs[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \inst1|inst|dffs\(9),
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(11));

-- Location: FF_X112_Y52_N3
\inst2|inst2|dffs[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \inst1|inst|dffs\(8),
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(10));

-- Location: LCCOMB_X110_Y52_N10
\inst2|inst2|dffs[9]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst2|dffs[9]~feeder_combout\ = \inst1|inst|dffs\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \inst1|inst|dffs\(7),
	combout => \inst2|inst2|dffs[9]~feeder_combout\);

-- Location: FF_X110_Y52_N11
\inst2|inst2|dffs[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst2|dffs[9]~feeder_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(9));

-- Location: FF_X112_Y52_N25
\inst2|inst2|dffs[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \inst1|inst|dffs\(6),
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(8));

-- Location: FF_X112_Y52_N27
\inst2|inst2|dffs[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	asdata => \inst1|inst|dffs\(5),
	clrn => \rst~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(7));

-- Location: LCCOMB_X110_Y52_N12
\inst2|inst2|dffs[6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst2|dffs[6]~feeder_combout\ = \inst1|inst|dffs\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \inst1|inst|dffs\(4),
	combout => \inst2|inst2|dffs[6]~feeder_combout\);

-- Location: FF_X110_Y52_N13
\inst2|inst2|dffs[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst2|dffs[6]~feeder_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(6));

-- Location: LCCOMB_X110_Y52_N30
\inst2|inst2|dffs[5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst2|dffs[5]~feeder_combout\ = \inst1|inst|dffs\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \inst1|inst|dffs\(3),
	combout => \inst2|inst2|dffs[5]~feeder_combout\);

-- Location: FF_X110_Y52_N31
\inst2|inst2|dffs[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst2|dffs[5]~feeder_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(5));

-- Location: LCCOMB_X111_Y52_N0
\inst2|inst2|dffs[4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst2|dffs[4]~feeder_combout\ = \inst1|inst|dffs\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \inst1|inst|dffs\(2),
	combout => \inst2|inst2|dffs[4]~feeder_combout\);

-- Location: FF_X111_Y52_N1
\inst2|inst2|dffs[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst2|dffs[4]~feeder_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(4));

-- Location: LCCOMB_X110_Y52_N20
\inst2|inst2|dffs[3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst2|dffs[3]~feeder_combout\ = \inst1|inst|dffs\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst1|inst|dffs\(1),
	combout => \inst2|inst2|dffs[3]~feeder_combout\);

-- Location: FF_X110_Y52_N21
\inst2|inst2|dffs[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst2|dffs[3]~feeder_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(3));

-- Location: LCCOMB_X111_Y52_N30
\inst2|inst2|dffs[2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst2|dffs[2]~feeder_combout\ = \inst1|inst|dffs\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \inst1|inst|dffs\(0),
	combout => \inst2|inst2|dffs[2]~feeder_combout\);

-- Location: FF_X111_Y52_N31
\inst2|inst2|dffs[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst2|dffs[2]~feeder_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst2|dffs\(2));

-- Location: LCCOMB_X111_Y52_N2
\inst2|inst5|dffs[0]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[0]~14_combout\ = (\inst2|inst2|dffs\(2) & (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~0_combout\ $ (VCC))) # (!\inst2|inst2|dffs\(2) & (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~0_combout\ & VCC))
-- \inst2|inst5|dffs[0]~15\ = CARRY((\inst2|inst2|dffs\(2) & \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(2),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[0]~0_combout\,
	datad => VCC,
	combout => \inst2|inst5|dffs[0]~14_combout\,
	cout => \inst2|inst5|dffs[0]~15\);

-- Location: LCCOMB_X111_Y52_N4
\inst2|inst5|dffs[1]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[1]~16_combout\ = (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2_combout\ & ((\inst2|inst2|dffs\(3) & (\inst2|inst5|dffs[0]~15\ & VCC)) # (!\inst2|inst2|dffs\(3) & (!\inst2|inst5|dffs[0]~15\)))) # 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2_combout\ & ((\inst2|inst2|dffs\(3) & (!\inst2|inst5|dffs[0]~15\)) # (!\inst2|inst2|dffs\(3) & ((\inst2|inst5|dffs[0]~15\) # (GND)))))
-- \inst2|inst5|dffs[1]~17\ = CARRY((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2_combout\ & (!\inst2|inst2|dffs\(3) & !\inst2|inst5|dffs[0]~15\)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2_combout\ & 
-- ((!\inst2|inst5|dffs[0]~15\) # (!\inst2|inst2|dffs\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[1]~2_combout\,
	datab => \inst2|inst2|dffs\(3),
	datad => VCC,
	cin => \inst2|inst5|dffs[0]~15\,
	combout => \inst2|inst5|dffs[1]~16_combout\,
	cout => \inst2|inst5|dffs[1]~17\);

-- Location: LCCOMB_X111_Y52_N6
\inst2|inst5|dffs[2]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[2]~18_combout\ = ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~4_combout\ $ (\inst2|inst2|dffs\(4) $ (!\inst2|inst5|dffs[1]~17\)))) # (GND)
-- \inst2|inst5|dffs[2]~19\ = CARRY((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~4_combout\ & ((\inst2|inst2|dffs\(4)) # (!\inst2|inst5|dffs[1]~17\))) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~4_combout\ & 
-- (\inst2|inst2|dffs\(4) & !\inst2|inst5|dffs[1]~17\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[2]~4_combout\,
	datab => \inst2|inst2|dffs\(4),
	datad => VCC,
	cin => \inst2|inst5|dffs[1]~17\,
	combout => \inst2|inst5|dffs[2]~18_combout\,
	cout => \inst2|inst5|dffs[2]~19\);

-- Location: LCCOMB_X111_Y52_N8
\inst2|inst5|dffs[3]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[3]~20_combout\ = (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6_combout\ & ((\inst2|inst2|dffs\(5) & (\inst2|inst5|dffs[2]~19\ & VCC)) # (!\inst2|inst2|dffs\(5) & (!\inst2|inst5|dffs[2]~19\)))) # 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6_combout\ & ((\inst2|inst2|dffs\(5) & (!\inst2|inst5|dffs[2]~19\)) # (!\inst2|inst2|dffs\(5) & ((\inst2|inst5|dffs[2]~19\) # (GND)))))
-- \inst2|inst5|dffs[3]~21\ = CARRY((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6_combout\ & (!\inst2|inst2|dffs\(5) & !\inst2|inst5|dffs[2]~19\)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6_combout\ & 
-- ((!\inst2|inst5|dffs[2]~19\) # (!\inst2|inst2|dffs\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[3]~6_combout\,
	datab => \inst2|inst2|dffs\(5),
	datad => VCC,
	cin => \inst2|inst5|dffs[2]~19\,
	combout => \inst2|inst5|dffs[3]~20_combout\,
	cout => \inst2|inst5|dffs[3]~21\);

-- Location: LCCOMB_X111_Y52_N10
\inst2|inst5|dffs[4]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[4]~22_combout\ = ((\inst2|inst2|dffs\(6) $ (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~8_combout\ $ (!\inst2|inst5|dffs[3]~21\)))) # (GND)
-- \inst2|inst5|dffs[4]~23\ = CARRY((\inst2|inst2|dffs\(6) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~8_combout\) # (!\inst2|inst5|dffs[3]~21\))) # (!\inst2|inst2|dffs\(6) & 
-- (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~8_combout\ & !\inst2|inst5|dffs[3]~21\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(6),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[4]~8_combout\,
	datad => VCC,
	cin => \inst2|inst5|dffs[3]~21\,
	combout => \inst2|inst5|dffs[4]~22_combout\,
	cout => \inst2|inst5|dffs[4]~23\);

-- Location: LCCOMB_X111_Y52_N12
\inst2|inst5|dffs[5]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[5]~24_combout\ = (\inst2|inst2|dffs\(7) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\ & (\inst2|inst5|dffs[4]~23\ & VCC)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\ & 
-- (!\inst2|inst5|dffs[4]~23\)))) # (!\inst2|inst2|dffs\(7) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\ & (!\inst2|inst5|dffs[4]~23\)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\ & 
-- ((\inst2|inst5|dffs[4]~23\) # (GND)))))
-- \inst2|inst5|dffs[5]~25\ = CARRY((\inst2|inst2|dffs\(7) & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\ & !\inst2|inst5|dffs[4]~23\)) # (!\inst2|inst2|dffs\(7) & ((!\inst2|inst5|dffs[4]~23\) # 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(7),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[5]~10_combout\,
	datad => VCC,
	cin => \inst2|inst5|dffs[4]~23\,
	combout => \inst2|inst5|dffs[5]~24_combout\,
	cout => \inst2|inst5|dffs[5]~25\);

-- Location: LCCOMB_X111_Y52_N14
\inst2|inst5|dffs[6]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[6]~26_combout\ = ((\inst2|inst2|dffs\(8) $ (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~12_combout\ $ (!\inst2|inst5|dffs[5]~25\)))) # (GND)
-- \inst2|inst5|dffs[6]~27\ = CARRY((\inst2|inst2|dffs\(8) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~12_combout\) # (!\inst2|inst5|dffs[5]~25\))) # (!\inst2|inst2|dffs\(8) & 
-- (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~12_combout\ & !\inst2|inst5|dffs[5]~25\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(8),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[6]~12_combout\,
	datad => VCC,
	cin => \inst2|inst5|dffs[5]~25\,
	combout => \inst2|inst5|dffs[6]~26_combout\,
	cout => \inst2|inst5|dffs[6]~27\);

-- Location: LCCOMB_X111_Y52_N16
\inst2|inst5|dffs[7]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[7]~28_combout\ = (\inst2|inst2|dffs\(9) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\ & (\inst2|inst5|dffs[6]~27\ & VCC)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\ & 
-- (!\inst2|inst5|dffs[6]~27\)))) # (!\inst2|inst2|dffs\(9) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\ & (!\inst2|inst5|dffs[6]~27\)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\ & 
-- ((\inst2|inst5|dffs[6]~27\) # (GND)))))
-- \inst2|inst5|dffs[7]~29\ = CARRY((\inst2|inst2|dffs\(9) & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\ & !\inst2|inst5|dffs[6]~27\)) # (!\inst2|inst2|dffs\(9) & ((!\inst2|inst5|dffs[6]~27\) # 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(9),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[7]~14_combout\,
	datad => VCC,
	cin => \inst2|inst5|dffs[6]~27\,
	combout => \inst2|inst5|dffs[7]~28_combout\,
	cout => \inst2|inst5|dffs[7]~29\);

-- Location: LCCOMB_X111_Y52_N18
\inst2|inst5|dffs[8]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[8]~30_combout\ = ((\inst2|inst2|dffs\(10) $ (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~16_combout\ $ (!\inst2|inst5|dffs[7]~29\)))) # (GND)
-- \inst2|inst5|dffs[8]~31\ = CARRY((\inst2|inst2|dffs\(10) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~16_combout\) # (!\inst2|inst5|dffs[7]~29\))) # (!\inst2|inst2|dffs\(10) & 
-- (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~16_combout\ & !\inst2|inst5|dffs[7]~29\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(10),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[8]~16_combout\,
	datad => VCC,
	cin => \inst2|inst5|dffs[7]~29\,
	combout => \inst2|inst5|dffs[8]~30_combout\,
	cout => \inst2|inst5|dffs[8]~31\);

-- Location: LCCOMB_X111_Y52_N20
\inst2|inst5|dffs[9]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[9]~32_combout\ = (\inst2|inst2|dffs\(11) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\ & (\inst2|inst5|dffs[8]~31\ & VCC)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\ & 
-- (!\inst2|inst5|dffs[8]~31\)))) # (!\inst2|inst2|dffs\(11) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\ & (!\inst2|inst5|dffs[8]~31\)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\ & 
-- ((\inst2|inst5|dffs[8]~31\) # (GND)))))
-- \inst2|inst5|dffs[9]~33\ = CARRY((\inst2|inst2|dffs\(11) & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\ & !\inst2|inst5|dffs[8]~31\)) # (!\inst2|inst2|dffs\(11) & ((!\inst2|inst5|dffs[8]~31\) # 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(11),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[9]~18_combout\,
	datad => VCC,
	cin => \inst2|inst5|dffs[8]~31\,
	combout => \inst2|inst5|dffs[9]~32_combout\,
	cout => \inst2|inst5|dffs[9]~33\);

-- Location: LCCOMB_X111_Y52_N22
\inst2|inst5|dffs[10]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[10]~34_combout\ = ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~20_combout\ $ (\inst2|inst2|dffs\(12) $ (!\inst2|inst5|dffs[9]~33\)))) # (GND)
-- \inst2|inst5|dffs[10]~35\ = CARRY((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~20_combout\ & ((\inst2|inst2|dffs\(12)) # (!\inst2|inst5|dffs[9]~33\))) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~20_combout\ & 
-- (\inst2|inst2|dffs\(12) & !\inst2|inst5|dffs[9]~33\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[10]~20_combout\,
	datab => \inst2|inst2|dffs\(12),
	datad => VCC,
	cin => \inst2|inst5|dffs[9]~33\,
	combout => \inst2|inst5|dffs[10]~34_combout\,
	cout => \inst2|inst5|dffs[10]~35\);

-- Location: LCCOMB_X111_Y52_N24
\inst2|inst5|dffs[11]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[11]~36_combout\ = (\inst2|inst2|dffs\(13) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\ & (\inst2|inst5|dffs[10]~35\ & VCC)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\ 
-- & (!\inst2|inst5|dffs[10]~35\)))) # (!\inst2|inst2|dffs\(13) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\ & (!\inst2|inst5|dffs[10]~35\)) # (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\ & 
-- ((\inst2|inst5|dffs[10]~35\) # (GND)))))
-- \inst2|inst5|dffs[11]~37\ = CARRY((\inst2|inst2|dffs\(13) & (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\ & !\inst2|inst5|dffs[10]~35\)) # (!\inst2|inst2|dffs\(13) & ((!\inst2|inst5|dffs[10]~35\) # 
-- (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(13),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[11]~22_combout\,
	datad => VCC,
	cin => \inst2|inst5|dffs[10]~35\,
	combout => \inst2|inst5|dffs[11]~36_combout\,
	cout => \inst2|inst5|dffs[11]~37\);

-- Location: LCCOMB_X111_Y52_N26
\inst2|inst5|dffs[12]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[12]~38_combout\ = ((\inst2|inst2|dffs\(13) $ (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~24_combout\ $ (!\inst2|inst5|dffs[11]~37\)))) # (GND)
-- \inst2|inst5|dffs[12]~39\ = CARRY((\inst2|inst2|dffs\(13) & ((\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~24_combout\) # (!\inst2|inst5|dffs[11]~37\))) # (!\inst2|inst2|dffs\(13) & 
-- (\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~24_combout\ & !\inst2|inst5|dffs[11]~37\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst2|dffs\(13),
	datab => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[12]~24_combout\,
	datad => VCC,
	cin => \inst2|inst5|dffs[11]~37\,
	combout => \inst2|inst5|dffs[12]~38_combout\,
	cout => \inst2|inst5|dffs[12]~39\);

-- Location: LCCOMB_X111_Y52_N28
\inst2|inst5|dffs[13]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|inst5|dffs[13]~40_combout\ = \inst2|inst2|dffs\(13) $ (\inst2|inst5|dffs[12]~39\ $ (!\inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[13]~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst2|inst2|dffs\(13),
	datad => \inst2|inst242|LPM_ADD_SUB_component|auto_generated|result[13]~26_combout\,
	cin => \inst2|inst5|dffs[12]~39\,
	combout => \inst2|inst5|dffs[13]~40_combout\);

-- Location: FF_X111_Y52_N29
\inst2|inst5|dffs[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[13]~40_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(13));

-- Location: LCCOMB_X113_Y51_N20
\inst5|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux0~0_combout\ = (\sel[1]~input_o\ & (((\sel[0]~input_o\)))) # (!\sel[1]~input_o\ & ((\sel[0]~input_o\ & (\inst1|inst5|dffs\(13))) # (!\sel[0]~input_o\ & ((\inst2|inst5|dffs\(13))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[1]~input_o\,
	datab => \inst1|inst5|dffs\(13),
	datac => \inst2|inst5|dffs\(13),
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux0~0_combout\);

-- Location: LCCOMB_X113_Y51_N30
\inst5|Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux0~1_combout\ = (\sel[1]~input_o\ & ((\inst5|Mux0~0_combout\ & ((!\inst|y_unoffset\(13)))) # (!\inst5|Mux0~0_combout\ & (!\inst3|y_unoffset\(13))))) # (!\sel[1]~input_o\ & (((\inst5|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|y_unoffset\(13),
	datab => \inst|y_unoffset\(13),
	datac => \sel[1]~input_o\,
	datad => \inst5|Mux0~0_combout\,
	combout => \inst5|Mux0~1_combout\);

-- Location: FF_X113_Y53_N29
\inst3|y_unoffset[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[12]~38_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(12));

-- Location: FF_X111_Y52_N27
\inst2|inst5|dffs[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[12]~38_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(12));

-- Location: LCCOMB_X113_Y51_N12
\inst5|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux1~0_combout\ = (\sel[1]~input_o\ & ((\inst3|y_unoffset\(12)) # ((\sel[0]~input_o\)))) # (!\sel[1]~input_o\ & (((\inst2|inst5|dffs\(12) & !\sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|y_unoffset\(12),
	datab => \inst2|inst5|dffs\(12),
	datac => \sel[1]~input_o\,
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux1~0_combout\);

-- Location: FF_X114_Y52_N27
\inst1|inst5|dffs[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[12]~38_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(12));

-- Location: FF_X114_Y53_N27
\inst|y_unoffset[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[12]~38_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(12));

-- Location: LCCOMB_X113_Y51_N18
\inst5|Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux1~1_combout\ = (\inst5|Mux1~0_combout\ & (((\inst|y_unoffset\(12)) # (!\sel[0]~input_o\)))) # (!\inst5|Mux1~0_combout\ & (\inst1|inst5|dffs\(12) & ((\sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Mux1~0_combout\,
	datab => \inst1|inst5|dffs\(12),
	datac => \inst|y_unoffset\(12),
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux1~1_combout\);

-- Location: FF_X113_Y53_N27
\inst3|y_unoffset[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[11]~36_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(11));

-- Location: FF_X114_Y52_N25
\inst1|inst5|dffs[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[11]~36_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(11));

-- Location: FF_X111_Y52_N25
\inst2|inst5|dffs[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[11]~36_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(11));

-- Location: LCCOMB_X114_Y51_N20
\inst5|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux2~0_combout\ = (\sel[0]~input_o\ & ((\inst1|inst5|dffs\(11)) # ((\sel[1]~input_o\)))) # (!\sel[0]~input_o\ & (((\inst2|inst5|dffs\(11) & !\sel[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[0]~input_o\,
	datab => \inst1|inst5|dffs\(11),
	datac => \inst2|inst5|dffs\(11),
	datad => \sel[1]~input_o\,
	combout => \inst5|Mux2~0_combout\);

-- Location: FF_X114_Y53_N25
\inst|y_unoffset[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[11]~36_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(11));

-- Location: LCCOMB_X114_Y51_N14
\inst5|Mux2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux2~1_combout\ = (\inst5|Mux2~0_combout\ & (((\inst|y_unoffset\(11)) # (!\sel[1]~input_o\)))) # (!\inst5|Mux2~0_combout\ & (\inst3|y_unoffset\(11) & ((\sel[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|y_unoffset\(11),
	datab => \inst5|Mux2~0_combout\,
	datac => \inst|y_unoffset\(11),
	datad => \sel[1]~input_o\,
	combout => \inst5|Mux2~1_combout\);

-- Location: FF_X113_Y53_N25
\inst3|y_unoffset[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[10]~34_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(10));

-- Location: FF_X111_Y52_N23
\inst2|inst5|dffs[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[10]~34_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(10));

-- Location: LCCOMB_X113_Y51_N0
\inst5|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux3~0_combout\ = (\sel[1]~input_o\ & ((\inst3|y_unoffset\(10)) # ((\sel[0]~input_o\)))) # (!\sel[1]~input_o\ & (((\inst2|inst5|dffs\(10) & !\sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|y_unoffset\(10),
	datab => \inst2|inst5|dffs\(10),
	datac => \sel[1]~input_o\,
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux3~0_combout\);

-- Location: FF_X114_Y53_N23
\inst|y_unoffset[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[10]~34_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(10));

-- Location: FF_X114_Y52_N23
\inst1|inst5|dffs[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[10]~34_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(10));

-- Location: LCCOMB_X113_Y51_N22
\inst5|Mux3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux3~1_combout\ = (\sel[0]~input_o\ & ((\inst5|Mux3~0_combout\ & (\inst|y_unoffset\(10))) # (!\inst5|Mux3~0_combout\ & ((\inst1|inst5|dffs\(10)))))) # (!\sel[0]~input_o\ & (\inst5|Mux3~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[0]~input_o\,
	datab => \inst5|Mux3~0_combout\,
	datac => \inst|y_unoffset\(10),
	datad => \inst1|inst5|dffs\(10),
	combout => \inst5|Mux3~1_combout\);

-- Location: FF_X113_Y53_N23
\inst3|y_unoffset[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[9]~32_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(9));

-- Location: FF_X114_Y53_N21
\inst|y_unoffset[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[9]~32_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(9));

-- Location: FF_X114_Y52_N21
\inst1|inst5|dffs[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[9]~32_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(9));

-- Location: FF_X111_Y52_N21
\inst2|inst5|dffs[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[9]~32_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(9));

-- Location: LCCOMB_X113_Y51_N16
\inst5|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux4~0_combout\ = (\sel[1]~input_o\ & (((\sel[0]~input_o\)))) # (!\sel[1]~input_o\ & ((\sel[0]~input_o\ & (\inst1|inst5|dffs\(9))) # (!\sel[0]~input_o\ & ((\inst2|inst5|dffs\(9))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst5|dffs\(9),
	datab => \inst2|inst5|dffs\(9),
	datac => \sel[1]~input_o\,
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux4~0_combout\);

-- Location: LCCOMB_X113_Y51_N14
\inst5|Mux4~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux4~1_combout\ = (\sel[1]~input_o\ & ((\inst5|Mux4~0_combout\ & ((\inst|y_unoffset\(9)))) # (!\inst5|Mux4~0_combout\ & (\inst3|y_unoffset\(9))))) # (!\sel[1]~input_o\ & (((\inst5|Mux4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[1]~input_o\,
	datab => \inst3|y_unoffset\(9),
	datac => \inst|y_unoffset\(9),
	datad => \inst5|Mux4~0_combout\,
	combout => \inst5|Mux4~1_combout\);

-- Location: FF_X114_Y52_N19
\inst1|inst5|dffs[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[8]~30_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(8));

-- Location: FF_X113_Y53_N21
\inst3|y_unoffset[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[8]~30_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(8));

-- Location: FF_X111_Y52_N19
\inst2|inst5|dffs[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[8]~30_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(8));

-- Location: LCCOMB_X113_Y51_N24
\inst5|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux5~0_combout\ = (\sel[1]~input_o\ & ((\inst3|y_unoffset\(8)) # ((\sel[0]~input_o\)))) # (!\sel[1]~input_o\ & (((\inst2|inst5|dffs\(8) & !\sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[1]~input_o\,
	datab => \inst3|y_unoffset\(8),
	datac => \inst2|inst5|dffs\(8),
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux5~0_combout\);

-- Location: FF_X114_Y53_N19
\inst|y_unoffset[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[8]~30_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(8));

-- Location: LCCOMB_X114_Y51_N24
\inst5|Mux5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux5~1_combout\ = (\inst5|Mux5~0_combout\ & (((\inst|y_unoffset\(8)) # (!\sel[0]~input_o\)))) # (!\inst5|Mux5~0_combout\ & (\inst1|inst5|dffs\(8) & ((\sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst5|dffs\(8),
	datab => \inst5|Mux5~0_combout\,
	datac => \inst|y_unoffset\(8),
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux5~1_combout\);

-- Location: FF_X113_Y53_N19
\inst3|y_unoffset[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[7]~28_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(7));

-- Location: FF_X114_Y52_N17
\inst1|inst5|dffs[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[7]~28_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(7));

-- Location: FF_X111_Y52_N17
\inst2|inst5|dffs[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[7]~28_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(7));

-- Location: LCCOMB_X113_Y51_N2
\inst5|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux6~0_combout\ = (\sel[1]~input_o\ & (((\sel[0]~input_o\)))) # (!\sel[1]~input_o\ & ((\sel[0]~input_o\ & (\inst1|inst5|dffs\(7))) # (!\sel[0]~input_o\ & ((\inst2|inst5|dffs\(7))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst5|dffs\(7),
	datab => \inst2|inst5|dffs\(7),
	datac => \sel[1]~input_o\,
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux6~0_combout\);

-- Location: FF_X114_Y53_N17
\inst|y_unoffset[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[7]~28_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(7));

-- Location: LCCOMB_X113_Y51_N8
\inst5|Mux6~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux6~1_combout\ = (\inst5|Mux6~0_combout\ & (((\inst|y_unoffset\(7)) # (!\sel[1]~input_o\)))) # (!\inst5|Mux6~0_combout\ & (\inst3|y_unoffset\(7) & (\sel[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|y_unoffset\(7),
	datab => \inst5|Mux6~0_combout\,
	datac => \sel[1]~input_o\,
	datad => \inst|y_unoffset\(7),
	combout => \inst5|Mux6~1_combout\);

-- Location: FF_X113_Y53_N17
\inst3|y_unoffset[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[6]~26_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(6));

-- Location: FF_X111_Y52_N15
\inst2|inst5|dffs[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[6]~26_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(6));

-- Location: LCCOMB_X113_Y51_N10
\inst5|Mux7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux7~0_combout\ = (\sel[1]~input_o\ & ((\inst3|y_unoffset\(6)) # ((\sel[0]~input_o\)))) # (!\sel[1]~input_o\ & (((\inst2|inst5|dffs\(6) & !\sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[1]~input_o\,
	datab => \inst3|y_unoffset\(6),
	datac => \inst2|inst5|dffs\(6),
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux7~0_combout\);

-- Location: FF_X114_Y53_N15
\inst|y_unoffset[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[6]~26_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(6));

-- Location: FF_X114_Y52_N15
\inst1|inst5|dffs[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[6]~26_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(6));

-- Location: LCCOMB_X113_Y51_N28
\inst5|Mux7~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux7~1_combout\ = (\inst5|Mux7~0_combout\ & ((\inst|y_unoffset\(6)) # ((!\sel[0]~input_o\)))) # (!\inst5|Mux7~0_combout\ & (((\inst1|inst5|dffs\(6) & \sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Mux7~0_combout\,
	datab => \inst|y_unoffset\(6),
	datac => \inst1|inst5|dffs\(6),
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux7~1_combout\);

-- Location: FF_X111_Y52_N13
\inst2|inst5|dffs[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[5]~24_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(5));

-- Location: FF_X114_Y52_N13
\inst1|inst5|dffs[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[5]~24_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(5));

-- Location: LCCOMB_X114_Y51_N26
\inst5|Mux8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux8~0_combout\ = (\sel[0]~input_o\ & (((\inst1|inst5|dffs\(5)) # (\sel[1]~input_o\)))) # (!\sel[0]~input_o\ & (\inst2|inst5|dffs\(5) & ((!\sel[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[0]~input_o\,
	datab => \inst2|inst5|dffs\(5),
	datac => \inst1|inst5|dffs\(5),
	datad => \sel[1]~input_o\,
	combout => \inst5|Mux8~0_combout\);

-- Location: FF_X114_Y53_N13
\inst|y_unoffset[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[5]~24_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(5));

-- Location: FF_X113_Y53_N15
\inst3|y_unoffset[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[5]~24_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(5));

-- Location: LCCOMB_X114_Y51_N12
\inst5|Mux8~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux8~1_combout\ = (\inst5|Mux8~0_combout\ & ((\inst|y_unoffset\(5)) # ((!\sel[1]~input_o\)))) # (!\inst5|Mux8~0_combout\ & (((\inst3|y_unoffset\(5) & \sel[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Mux8~0_combout\,
	datab => \inst|y_unoffset\(5),
	datac => \inst3|y_unoffset\(5),
	datad => \sel[1]~input_o\,
	combout => \inst5|Mux8~1_combout\);

-- Location: FF_X111_Y52_N11
\inst2|inst5|dffs[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[4]~22_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(4));

-- Location: FF_X113_Y53_N13
\inst3|y_unoffset[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[4]~22_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(4));

-- Location: LCCOMB_X114_Y51_N10
\inst5|Mux9~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux9~0_combout\ = (\sel[0]~input_o\ & (\sel[1]~input_o\)) # (!\sel[0]~input_o\ & ((\sel[1]~input_o\ & ((\inst3|y_unoffset\(4)))) # (!\sel[1]~input_o\ & (\inst2|inst5|dffs\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[0]~input_o\,
	datab => \sel[1]~input_o\,
	datac => \inst2|inst5|dffs\(4),
	datad => \inst3|y_unoffset\(4),
	combout => \inst5|Mux9~0_combout\);

-- Location: FF_X114_Y53_N11
\inst|y_unoffset[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[4]~22_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(4));

-- Location: FF_X114_Y52_N11
\inst1|inst5|dffs[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[4]~22_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(4));

-- Location: LCCOMB_X114_Y51_N28
\inst5|Mux9~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux9~1_combout\ = (\inst5|Mux9~0_combout\ & ((\inst|y_unoffset\(4)) # ((!\sel[0]~input_o\)))) # (!\inst5|Mux9~0_combout\ & (((\inst1|inst5|dffs\(4) & \sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Mux9~0_combout\,
	datab => \inst|y_unoffset\(4),
	datac => \inst1|inst5|dffs\(4),
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux9~1_combout\);

-- Location: FF_X114_Y53_N9
\inst|y_unoffset[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[3]~20_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(3));

-- Location: FF_X113_Y53_N11
\inst3|y_unoffset[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[3]~20_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(3));

-- Location: FF_X114_Y52_N9
\inst1|inst5|dffs[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[3]~20_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(3));

-- Location: FF_X111_Y52_N9
\inst2|inst5|dffs[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[3]~20_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(3));

-- Location: LCCOMB_X114_Y51_N30
\inst5|Mux10~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux10~0_combout\ = (\sel[0]~input_o\ & ((\sel[1]~input_o\) # ((\inst1|inst5|dffs\(3))))) # (!\sel[0]~input_o\ & (!\sel[1]~input_o\ & ((\inst2|inst5|dffs\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[0]~input_o\,
	datab => \sel[1]~input_o\,
	datac => \inst1|inst5|dffs\(3),
	datad => \inst2|inst5|dffs\(3),
	combout => \inst5|Mux10~0_combout\);

-- Location: LCCOMB_X114_Y51_N8
\inst5|Mux10~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux10~1_combout\ = (\inst5|Mux10~0_combout\ & ((\inst|y_unoffset\(3)) # ((!\sel[1]~input_o\)))) # (!\inst5|Mux10~0_combout\ & (((\inst3|y_unoffset\(3) & \sel[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|y_unoffset\(3),
	datab => \inst3|y_unoffset\(3),
	datac => \inst5|Mux10~0_combout\,
	datad => \sel[1]~input_o\,
	combout => \inst5|Mux10~1_combout\);

-- Location: FF_X114_Y52_N7
\inst1|inst5|dffs[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[2]~18_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(2));

-- Location: FF_X111_Y52_N7
\inst2|inst5|dffs[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[2]~18_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(2));

-- Location: FF_X113_Y53_N9
\inst3|y_unoffset[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[2]~18_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(2));

-- Location: LCCOMB_X113_Y51_N6
\inst5|Mux11~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux11~0_combout\ = (\sel[0]~input_o\ & (((\sel[1]~input_o\)))) # (!\sel[0]~input_o\ & ((\sel[1]~input_o\ & ((\inst3|y_unoffset\(2)))) # (!\sel[1]~input_o\ & (\inst2|inst5|dffs\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[0]~input_o\,
	datab => \inst2|inst5|dffs\(2),
	datac => \sel[1]~input_o\,
	datad => \inst3|y_unoffset\(2),
	combout => \inst5|Mux11~0_combout\);

-- Location: FF_X114_Y53_N7
\inst|y_unoffset[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[2]~18_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(2));

-- Location: LCCOMB_X114_Y51_N22
\inst5|Mux11~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux11~1_combout\ = (\sel[0]~input_o\ & ((\inst5|Mux11~0_combout\ & ((\inst|y_unoffset\(2)))) # (!\inst5|Mux11~0_combout\ & (\inst1|inst5|dffs\(2))))) # (!\sel[0]~input_o\ & (((\inst5|Mux11~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[0]~input_o\,
	datab => \inst1|inst5|dffs\(2),
	datac => \inst5|Mux11~0_combout\,
	datad => \inst|y_unoffset\(2),
	combout => \inst5|Mux11~1_combout\);

-- Location: FF_X113_Y53_N7
\inst3|y_unoffset[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[1]~16_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(1));

-- Location: FF_X114_Y53_N5
\inst|y_unoffset[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[1]~16_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(1));

-- Location: FF_X114_Y52_N5
\inst1|inst5|dffs[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[1]~16_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(1));

-- Location: FF_X111_Y52_N5
\inst2|inst5|dffs[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[1]~16_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(1));

-- Location: LCCOMB_X114_Y51_N4
\inst5|Mux12~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux12~0_combout\ = (\sel[0]~input_o\ & ((\inst1|inst5|dffs\(1)) # ((\sel[1]~input_o\)))) # (!\sel[0]~input_o\ & (((\inst2|inst5|dffs\(1) & !\sel[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sel[0]~input_o\,
	datab => \inst1|inst5|dffs\(1),
	datac => \inst2|inst5|dffs\(1),
	datad => \sel[1]~input_o\,
	combout => \inst5|Mux12~0_combout\);

-- Location: LCCOMB_X114_Y51_N6
\inst5|Mux12~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux12~1_combout\ = (\inst5|Mux12~0_combout\ & (((\inst|y_unoffset\(1)) # (!\sel[1]~input_o\)))) # (!\inst5|Mux12~0_combout\ & (\inst3|y_unoffset\(1) & ((\sel[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst3|y_unoffset\(1),
	datab => \inst|y_unoffset\(1),
	datac => \inst5|Mux12~0_combout\,
	datad => \sel[1]~input_o\,
	combout => \inst5|Mux12~1_combout\);

-- Location: FF_X114_Y52_N3
\inst1|inst5|dffs[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst1|inst5|dffs[0]~14_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|inst5|dffs\(0));

-- Location: FF_X114_Y53_N3
\inst|y_unoffset[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst|y_unoffset[0]~14_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|y_unoffset\(0));

-- Location: FF_X111_Y52_N3
\inst2|inst5|dffs[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst2|inst5|dffs[0]~14_combout\,
	clrn => \rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|inst5|dffs\(0));

-- Location: FF_X113_Y53_N5
\inst3|y_unoffset[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \inst7|tmp~clkctrl_outclk\,
	d => \inst3|y_unoffset[0]~14_combout\,
	sclr => \ALT_INV_rst~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst3|y_unoffset\(0));

-- Location: LCCOMB_X113_Y51_N4
\inst5|Mux13~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux13~0_combout\ = (\sel[1]~input_o\ & (((\inst3|y_unoffset\(0)) # (\sel[0]~input_o\)))) # (!\sel[1]~input_o\ & (\inst2|inst5|dffs\(0) & ((!\sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|inst5|dffs\(0),
	datab => \inst3|y_unoffset\(0),
	datac => \sel[1]~input_o\,
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux13~0_combout\);

-- Location: LCCOMB_X114_Y51_N0
\inst5|Mux13~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst5|Mux13~1_combout\ = (\inst5|Mux13~0_combout\ & (((\inst|y_unoffset\(0)) # (!\sel[0]~input_o\)))) # (!\inst5|Mux13~0_combout\ & (\inst1|inst5|dffs\(0) & ((\sel[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst1|inst5|dffs\(0),
	datab => \inst|y_unoffset\(0),
	datac => \inst5|Mux13~0_combout\,
	datad => \sel[0]~input_o\,
	combout => \inst5|Mux13~1_combout\);

-- Location: IOIBUF_X115_Y45_N15
\ADC_in[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_in(0),
	o => \ADC_in[0]~input_o\);

ww_ADC_Clock <= \ADC_Clock~output_o\;

ww_ADC_enable <= \ADC_enable~output_o\;

ww_LED(1) <= \LED[1]~output_o\;

ww_LED(0) <= \LED[0]~output_o\;

ww_y(13) <= \y[13]~output_o\;

ww_y(12) <= \y[12]~output_o\;

ww_y(11) <= \y[11]~output_o\;

ww_y(10) <= \y[10]~output_o\;

ww_y(9) <= \y[9]~output_o\;

ww_y(8) <= \y[8]~output_o\;

ww_y(7) <= \y[7]~output_o\;

ww_y(6) <= \y[6]~output_o\;

ww_y(5) <= \y[5]~output_o\;

ww_y(4) <= \y[4]~output_o\;

ww_y(3) <= \y[3]~output_o\;

ww_y(2) <= \y[2]~output_o\;

ww_y(1) <= \y[1]~output_o\;

ww_y(0) <= \y[0]~output_o\;
END structure;


