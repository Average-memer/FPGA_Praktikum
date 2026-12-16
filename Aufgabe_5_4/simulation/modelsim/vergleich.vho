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

-- DATE "11/02/2026 23:08:22"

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

ENTITY 	vergleich IS
    PORT (
	out_ahdl : OUT std_logic_vector(1 DOWNTO 0);
	clk : IN std_logic;
	rst : IN std_logic;
	x : IN std_logic;
	out_block : OUT std_logic_vector(1 DOWNTO 0);
	out_vhdl : OUT std_logic_vector(1 DOWNTO 0)
	);
END vergleich;

-- Design Ports Information
-- out_ahdl[1]	=>  Location: PIN_T4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- out_ahdl[0]	=>  Location: PIN_R6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- out_block[1]	=>  Location: PIN_R7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- out_block[0]	=>  Location: PIN_U3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- out_vhdl[1]	=>  Location: PIN_R3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- out_vhdl[0]	=>  Location: PIN_U4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- x	=>  Location: PIN_R2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF vergleich IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_out_ahdl : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_x : std_logic;
SIGNAL ww_out_block : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_out_vhdl : std_logic_vector(1 DOWNTO 0);
SIGNAL \rst~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \out_ahdl[1]~output_o\ : std_logic;
SIGNAL \out_ahdl[0]~output_o\ : std_logic;
SIGNAL \out_block[1]~output_o\ : std_logic;
SIGNAL \out_block[0]~output_o\ : std_logic;
SIGNAL \out_vhdl[1]~output_o\ : std_logic;
SIGNAL \out_vhdl[0]~output_o\ : std_logic;
SIGNAL \x~input_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \inst2|register[1]~1_combout\ : std_logic;
SIGNAL \inst2|register[0]~0_combout\ : std_logic;
SIGNAL \inst2|y_0~0_combout\ : std_logic;
SIGNAL \inst2|y_1~combout\ : std_logic;
SIGNAL \rst~inputclkctrl_outclk\ : std_logic;
SIGNAL \inst|inst~q\ : std_logic;
SIGNAL \inst|inst1~feeder_combout\ : std_logic;
SIGNAL \inst|inst1~q\ : std_logic;
SIGNAL \inst|inst6|1~combout\ : std_logic;
SIGNAL \inst|inst4~0_combout\ : std_logic;
SIGNAL \inst1|State~0_combout\ : std_logic;
SIGNAL \inst1|y[1]~0_combout\ : std_logic;
SIGNAL \inst2|register\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \inst1|y\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \inst1|State\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \ALT_INV_rst~inputclkctrl_outclk\ : std_logic;

BEGIN

out_ahdl <= ww_out_ahdl;
ww_clk <= clk;
ww_rst <= rst;
ww_x <= x;
out_block <= ww_out_block;
out_vhdl <= ww_out_vhdl;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\rst~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rst~input_o\);

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\ALT_INV_rst~inputclkctrl_outclk\ <= NOT \rst~inputclkctrl_outclk\;

-- Location: IOOBUF_X0_Y33_N23
\out_ahdl[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst2|y_0~0_combout\,
	devoe => ww_devoe,
	o => \out_ahdl[1]~output_o\);

-- Location: IOOBUF_X0_Y34_N2
\out_ahdl[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst2|y_1~combout\,
	devoe => ww_devoe,
	o => \out_ahdl[0]~output_o\);

-- Location: IOOBUF_X0_Y35_N16
\out_block[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst|inst6|1~combout\,
	devoe => ww_devoe,
	o => \out_block[1]~output_o\);

-- Location: IOOBUF_X0_Y34_N9
\out_block[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst|inst4~0_combout\,
	devoe => ww_devoe,
	o => \out_block[0]~output_o\);

-- Location: IOOBUF_X0_Y34_N23
\out_vhdl[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst1|y[1]~0_combout\,
	devoe => ww_devoe,
	o => \out_vhdl[1]~output_o\);

-- Location: IOOBUF_X0_Y34_N16
\out_vhdl[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \inst1|y\(0),
	devoe => ww_devoe,
	o => \out_vhdl[0]~output_o\);

-- Location: IOIBUF_X0_Y35_N1
\x~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_x,
	o => \x~input_o\);

-- Location: IOIBUF_X0_Y36_N8
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G2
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

-- Location: IOIBUF_X0_Y36_N15
\rst~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: LCCOMB_X1_Y34_N8
\inst2|register[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|register[1]~1_combout\ = (!\rst~input_o\ & \x~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst~input_o\,
	datac => \x~input_o\,
	combout => \inst2|register[1]~1_combout\);

-- Location: FF_X1_Y34_N21
\inst2|register[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \inst2|register[1]~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|register\(1));

-- Location: LCCOMB_X1_Y34_N12
\inst2|register[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|register[0]~0_combout\ = (!\rst~input_o\ & \inst2|register\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \inst2|register\(1),
	combout => \inst2|register[0]~0_combout\);

-- Location: FF_X1_Y34_N13
\inst2|register[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst2|register[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst2|register\(0));

-- Location: LCCOMB_X1_Y34_N30
\inst2|y_0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|y_0~0_combout\ = \x~input_o\ $ (\inst2|register\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \x~input_o\,
	datad => \inst2|register\(0),
	combout => \inst2|y_0~0_combout\);

-- Location: LCCOMB_X1_Y34_N10
\inst2|y_1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst2|y_1~combout\ = \inst2|register\(1) $ (\x~input_o\ $ (\inst2|register\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst2|register\(1),
	datac => \x~input_o\,
	datad => \inst2|register\(0),
	combout => \inst2|y_1~combout\);

-- Location: CLKCTRL_G4
\rst~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rst~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rst~inputclkctrl_outclk\);

-- Location: FF_X1_Y34_N25
\inst|inst\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \x~input_o\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|inst~q\);

-- Location: LCCOMB_X1_Y34_N6
\inst|inst1~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|inst1~feeder_combout\ = \inst|inst~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \inst|inst~q\,
	combout => \inst|inst1~feeder_combout\);

-- Location: FF_X1_Y34_N7
\inst|inst1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst|inst1~feeder_combout\,
	clrn => \ALT_INV_rst~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst|inst1~q\);

-- Location: LCCOMB_X1_Y34_N0
\inst|inst6|1\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|inst6|1~combout\ = \inst|inst~q\ $ (\x~input_o\ $ (\inst|inst1~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst|inst~q\,
	datac => \x~input_o\,
	datad => \inst|inst1~q\,
	combout => \inst|inst6|1~combout\);

-- Location: LCCOMB_X1_Y34_N14
\inst|inst4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst|inst4~0_combout\ = \x~input_o\ $ (\inst|inst1~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \x~input_o\,
	datad => \inst|inst1~q\,
	combout => \inst|inst4~0_combout\);

-- Location: FF_X1_Y34_N29
\inst1|State[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \inst2|register[1]~1_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|State\(1));

-- Location: LCCOMB_X1_Y34_N16
\inst1|State~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|State~0_combout\ = (!\rst~input_o\ & \inst1|State\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rst~input_o\,
	datad => \inst1|State\(1),
	combout => \inst1|State~0_combout\);

-- Location: FF_X1_Y34_N17
\inst1|State[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \inst1|State~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \inst1|State\(0));

-- Location: LCCOMB_X1_Y34_N18
\inst1|y[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|y[1]~0_combout\ = \x~input_o\ $ (\inst1|State\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \x~input_o\,
	datad => \inst1|State\(0),
	combout => \inst1|y[1]~0_combout\);

-- Location: LCCOMB_X1_Y34_N22
\inst1|y[0]\ : cycloneive_lcell_comb
-- Equation(s):
-- \inst1|y\(0) = \inst1|State\(1) $ (\x~input_o\ $ (\inst1|State\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst1|State\(1),
	datac => \x~input_o\,
	datad => \inst1|State\(0),
	combout => \inst1|y\(0));

ww_out_ahdl(1) <= \out_ahdl[1]~output_o\;

ww_out_ahdl(0) <= \out_ahdl[0]~output_o\;

ww_out_block(1) <= \out_block[1]~output_o\;

ww_out_block(0) <= \out_block[0]~output_o\;

ww_out_vhdl(1) <= \out_vhdl[1]~output_o\;

ww_out_vhdl(0) <= \out_vhdl[0]~output_o\;
END structure;


