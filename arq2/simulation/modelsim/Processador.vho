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
-- VERSION "Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"

-- DATE "07/19/2024 00:03:04"

-- 
-- Device: Altera EP2C20F484C7 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEII;
LIBRARY IEEE;
USE CYCLONEII.CYCLONEII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	Processador IS
    PORT (
	resultadoULA : OUT std_logic_vector(3 DOWNTO 0);
	sinalZero : OUT std_logic;
	clk : IN std_logic;
	reset : IN std_logic;
	confirmar : IN std_logic;
	display1 : OUT std_logic_vector(6 DOWNTO 0);
	display2 : OUT std_logic_vector(6 DOWNTO 0);
	display3 : OUT std_logic_vector(6 DOWNTO 0);
	display4 : OUT std_logic_vector(6 DOWNTO 0);
	habilitaEscrita : IN std_logic;
	A_valor : OUT std_logic_vector(3 DOWNTO 0);
	B_valor : OUT std_logic_vector(3 DOWNTO 0)
	);
END Processador;

-- Design Ports Information
-- resultadoULA[0]	=>  Location: PIN_U22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- resultadoULA[1]	=>  Location: PIN_U21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- resultadoULA[2]	=>  Location: PIN_V22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- resultadoULA[3]	=>  Location: PIN_V21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- sinalZero	=>  Location: PIN_R17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display1[0]	=>  Location: PIN_A5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display1[1]	=>  Location: PIN_D5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display1[2]	=>  Location: PIN_D6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display1[3]	=>  Location: PIN_J4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display1[4]	=>  Location: PIN_L8,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display1[5]	=>  Location: PIN_F3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display1[6]	=>  Location: PIN_D4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display2[0]	=>  Location: PIN_G5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display2[1]	=>  Location: PIN_G6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display2[2]	=>  Location: PIN_C2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display2[3]	=>  Location: PIN_C1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display2[4]	=>  Location: PIN_E3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display2[5]	=>  Location: PIN_E4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display2[6]	=>  Location: PIN_D3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display3[0]	=>  Location: PIN_E1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display3[1]	=>  Location: PIN_H6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display3[2]	=>  Location: PIN_H5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display3[3]	=>  Location: PIN_H4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display3[4]	=>  Location: PIN_G3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display3[5]	=>  Location: PIN_D2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display3[6]	=>  Location: PIN_D1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display4[0]	=>  Location: PIN_J2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display4[1]	=>  Location: PIN_J1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display4[2]	=>  Location: PIN_H2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display4[3]	=>  Location: PIN_H1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display4[4]	=>  Location: PIN_F2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display4[5]	=>  Location: PIN_F1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- display4[6]	=>  Location: PIN_E2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- A_valor[0]	=>  Location: PIN_F4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- A_valor[1]	=>  Location: PIN_H3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- A_valor[2]	=>  Location: PIN_B6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- A_valor[3]	=>  Location: PIN_N2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- B_valor[0]	=>  Location: PIN_M5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- B_valor[1]	=>  Location: PIN_A4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- B_valor[2]	=>  Location: PIN_E7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- B_valor[3]	=>  Location: PIN_G8,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- reset	=>  Location: PIN_T22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- habilitaEscrita	=>  Location: PIN_T21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- clk	=>  Location: PIN_L1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- confirmar	=>  Location: PIN_L2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF Processador IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_resultadoULA : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_sinalZero : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_confirmar : std_logic;
SIGNAL ww_display1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_display2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_display3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_display4 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_habilitaEscrita : std_logic;
SIGNAL ww_A_valor : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_B_valor : std_logic_vector(3 DOWNTO 0);
SIGNAL \controle_inst|sinal_out~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \banco_de_registradores_inst|memoria_registradores~41_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~26_regout\ : std_logic;
SIGNAL \ula_inst|Add0~3_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~47_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~32_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~33_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~190_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~24_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~191_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~44_regout\ : std_logic;
SIGNAL \ula_inst|Add0~21_combout\ : std_logic;
SIGNAL \controle_inst|sinalQ~regout\ : std_logic;
SIGNAL \controle_inst|sinal_out~combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~210_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~213_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~216_combout\ : std_logic;
SIGNAL \controle_inst|sinalQ~0_combout\ : std_logic;
SIGNAL \confirmar~combout\ : std_logic;
SIGNAL \controle_inst|sinal_out~clkctrl_outclk\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~44feeder_combout\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[2]~15_combout\ : std_logic;
SIGNAL \reset~combout\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[3]~5_combout\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[3]~6\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[4]~7_combout\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[4]~8\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[5]~9_combout\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[5]~10\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[6]~11_combout\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[6]~12\ : std_logic;
SIGNAL \pc_inst|reg_inst|sinal_out[7]~13_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~6_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~13_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~7_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~9_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~16_combout\ : std_logic;
SIGNAL \ula_inst|Add0~8_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~209_combout\ : std_logic;
SIGNAL \habilitaEscrita~combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~15_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~14_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~18_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~203_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~46_regout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~10_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~171_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~172_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~11_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~17_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaA[0]~0_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~208_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~21_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~207_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~11_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~173_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~174_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaA[0]~1_combout\ : std_logic;
SIGNAL \ula_inst|Add0~5_cout\ : std_logic;
SIGNAL \ula_inst|Add0~6_combout\ : std_logic;
SIGNAL \ula_inst|Add0~0_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[0]~0_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[0]~1_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~204_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~31_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~175_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~176_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[0]~2_combout\ : std_logic;
SIGNAL \ula_inst|Add0~2_combout\ : std_logic;
SIGNAL \ula_inst|Add0~9_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~212_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~22_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~181_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[0]~3_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[1]~4_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~214_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~205_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~42_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~182_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~183_combout\ : std_logic;
SIGNAL \ula_inst|Add0~11_combout\ : std_logic;
SIGNAL \ula_inst|Add0~7\ : std_logic;
SIGNAL \ula_inst|Add0~12_combout\ : std_logic;
SIGNAL \ula_inst|Add0~1_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[1]~5_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~179_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~180_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~211_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~206_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~27_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~12_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~177_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~178_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaA[1]~2_combout\ : std_logic;
SIGNAL \ula_inst|Add0~10_combout\ : std_logic;
SIGNAL \ula_inst|Add0~14_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~23_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~13_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~184_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~185_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~215_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~48_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~186_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~187_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaA[2]~3_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~189_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~28_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[2]~7_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~12_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~217_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~43_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~188_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[2]~6_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[2]~8_combout\ : std_logic;
SIGNAL \ula_inst|Add0~15_combout\ : std_logic;
SIGNAL \ula_inst|Add0~16_combout\ : std_logic;
SIGNAL \ula_inst|Add0~13\ : std_logic;
SIGNAL \ula_inst|Add0~17_combout\ : std_logic;
SIGNAL \ula_inst|Add0~19_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~49_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~192_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~193_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaA[3]~4_combout\ : std_logic;
SIGNAL \ula_inst|Add0~18\ : std_logic;
SIGNAL \ula_inst|Add0~22_combout\ : std_logic;
SIGNAL \ula_inst|Add0~20_combout\ : std_logic;
SIGNAL \ula_inst|Add0~24_combout\ : std_logic;
SIGNAL \ula_inst|Equal0~0_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~50_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~35_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~198_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~199_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~25_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~15_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~196_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~197_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaA[4]~5_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~30_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~200_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[4]~12_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~45_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~201_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~202_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[4]~13_combout\ : std_logic;
SIGNAL \ula_inst|Add0~25_combout\ : std_logic;
SIGNAL \ula_inst|Add0~26_combout\ : std_logic;
SIGNAL \ula_inst|Add0~23\ : std_logic;
SIGNAL \ula_inst|Add0~27_combout\ : std_logic;
SIGNAL \ula_inst|Add0~29_combout\ : std_logic;
SIGNAL \ula_inst|Equal0~1_combout\ : std_logic;
SIGNAL \clk~combout\ : std_logic;
SIGNAL \clk~clkctrl_outclk\ : std_logic;
SIGNAL \display1_inst|Mux6~0_combout\ : std_logic;
SIGNAL \display1_inst|Mux5~0_combout\ : std_logic;
SIGNAL \display1_inst|Mux4~0_combout\ : std_logic;
SIGNAL \display1_inst|Mux3~0_combout\ : std_logic;
SIGNAL \display1_inst|Mux2~0_combout\ : std_logic;
SIGNAL \display1_inst|Mux1~0_combout\ : std_logic;
SIGNAL \display1_inst|Mux0~0_combout\ : std_logic;
SIGNAL \mux_inst|Mux1~0_combout\ : std_logic;
SIGNAL \display2_inst|Mux6~0_combout\ : std_logic;
SIGNAL \display2_inst|seg[0]~feeder_combout\ : std_logic;
SIGNAL \display2_inst|Mux5~0_combout\ : std_logic;
SIGNAL \display2_inst|Mux4~0_combout\ : std_logic;
SIGNAL \display2_inst|Mux2~0_combout\ : std_logic;
SIGNAL \display2_inst|Mux1~0_combout\ : std_logic;
SIGNAL \display2_inst|Mux0~0_combout\ : std_logic;
SIGNAL \display3_inst|Mux6~0_combout\ : std_logic;
SIGNAL \display3_inst|Mux5~0_combout\ : std_logic;
SIGNAL \display3_inst|Mux4~0_combout\ : std_logic;
SIGNAL \display3_inst|Mux3~0_combout\ : std_logic;
SIGNAL \display3_inst|Mux2~0_combout\ : std_logic;
SIGNAL \display3_inst|Mux1~0_combout\ : std_logic;
SIGNAL \display3_inst|Mux0~0_combout\ : std_logic;
SIGNAL \display4_inst|Mux6~0_combout\ : std_logic;
SIGNAL \display4_inst|Mux5~0_combout\ : std_logic;
SIGNAL \display4_inst|Mux4~0_combout\ : std_logic;
SIGNAL \display4_inst|Mux3~0_combout\ : std_logic;
SIGNAL \display4_inst|Mux2~0_combout\ : std_logic;
SIGNAL \rom_inst|memoria_ROM~8_combout\ : std_logic;
SIGNAL \display4_inst|Mux1~0_combout\ : std_logic;
SIGNAL \display4_inst|Mux0~0_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~34_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~194_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[3]~9_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~29_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~14_regout\ : std_logic;
SIGNAL \banco_de_registradores_inst|memoria_registradores~195_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[3]~10_combout\ : std_logic;
SIGNAL \banco_de_registradores_inst|saidaB[3]~11_combout\ : std_logic;
SIGNAL \display3_inst|seg\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \display2_inst|seg\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \pc_inst|reg_inst|sinal_out\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \display1_inst|seg\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \display4_inst|seg\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \ALT_INV_reset~combout\ : std_logic;
SIGNAL \display4_inst|ALT_INV_seg\ : std_logic_vector(6 DOWNTO 6);
SIGNAL \display3_inst|ALT_INV_seg\ : std_logic_vector(6 DOWNTO 6);
SIGNAL \display2_inst|ALT_INV_seg\ : std_logic_vector(6 DOWNTO 6);
SIGNAL \display1_inst|ALT_INV_seg\ : std_logic_vector(6 DOWNTO 6);

BEGIN

resultadoULA <= ww_resultadoULA;
sinalZero <= ww_sinalZero;
ww_clk <= clk;
ww_reset <= reset;
ww_confirmar <= confirmar;
display1 <= ww_display1;
display2 <= ww_display2;
display3 <= ww_display3;
display4 <= ww_display4;
ww_habilitaEscrita <= habilitaEscrita;
A_valor <= ww_A_valor;
B_valor <= ww_B_valor;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\controle_inst|sinal_out~clkctrl_INCLK_bus\ <= (gnd & gnd & gnd & \controle_inst|sinal_out~combout\);

\clk~clkctrl_INCLK_bus\ <= (gnd & gnd & gnd & \clk~combout\);
\ALT_INV_reset~combout\ <= NOT \reset~combout\;
\display4_inst|ALT_INV_seg\(6) <= NOT \display4_inst|seg\(6);
\display3_inst|ALT_INV_seg\(6) <= NOT \display3_inst|seg\(6);
\display2_inst|ALT_INV_seg\(6) <= NOT \display2_inst|seg\(6);
\display1_inst|ALT_INV_seg\(6) <= NOT \display1_inst|seg\(6);

-- Location: LCFF_X2_Y19_N17
\banco_de_registradores_inst|memoria_registradores~41\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~9_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~205_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~41_regout\);

-- Location: LCFF_X6_Y19_N25
\banco_de_registradores_inst|memoria_registradores~26\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~210_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~206_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~26_regout\);

-- Location: LCCOMB_X5_Y19_N6
\ula_inst|Add0~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~3_combout\ = \rom_inst|memoria_ROM~7_combout\ $ (((\banco_de_registradores_inst|saidaB[0]~1_combout\) # ((\rom_inst|memoria_ROM~12_combout\ & \banco_de_registradores_inst|memoria_registradores~176_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~7_combout\,
	datab => \rom_inst|memoria_ROM~12_combout\,
	datac => \banco_de_registradores_inst|saidaB[0]~1_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~176_combout\,
	combout => \ula_inst|Add0~3_combout\);

-- Location: LCFF_X5_Y19_N27
\banco_de_registradores_inst|memoria_registradores~47\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~213_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~203_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~47_regout\);

-- Location: LCFF_X3_Y19_N9
\banco_de_registradores_inst|memoria_registradores~32\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \ula_inst|Add0~14_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~204_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~32_regout\);

-- Location: LCFF_X9_Y19_N3
\banco_de_registradores_inst|memoria_registradores~33\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~216_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~204_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~33_regout\);

-- Location: LCCOMB_X8_Y19_N10
\banco_de_registradores_inst|memoria_registradores~190\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~190_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~14_regout\) # (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \banco_de_registradores_inst|memoria_registradores~14_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~190_combout\);

-- Location: LCFF_X4_Y19_N21
\banco_de_registradores_inst|memoria_registradores~24\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~24_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~208_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~24_regout\);

-- Location: LCCOMB_X8_Y19_N20
\banco_de_registradores_inst|memoria_registradores~191\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~191_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~190_combout\ & (\banco_de_registradores_inst|memoria_registradores~24_regout\)) # 
-- (!\banco_de_registradores_inst|memoria_registradores~190_combout\ & ((\banco_de_registradores_inst|memoria_registradores~29_regout\))))) # (!\rom_inst|memoria_ROM~10_combout\ & (((\banco_de_registradores_inst|memoria_registradores~190_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~24_regout\,
	datab => \rom_inst|memoria_ROM~10_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~29_regout\,
	datad => \banco_de_registradores_inst|memoria_registradores~190_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~191_combout\);

-- Location: LCFF_X9_Y19_N5
\banco_de_registradores_inst|memoria_registradores~44\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~44feeder_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~205_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~44_regout\);

-- Location: LCCOMB_X4_Y19_N24
\ula_inst|Add0~21\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~21_combout\ = \rom_inst|memoria_ROM~7_combout\ $ (((\banco_de_registradores_inst|saidaB[3]~10_combout\) # (\banco_de_registradores_inst|saidaB[3]~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~7_combout\,
	datab => \banco_de_registradores_inst|saidaB[3]~10_combout\,
	datad => \banco_de_registradores_inst|saidaB[3]~9_combout\,
	combout => \ula_inst|Add0~21_combout\);

-- Location: LCFF_X1_Y13_N21
\controle_inst|sinalQ\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~combout\,
	sdata => \controle_inst|sinalQ~0_combout\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \controle_inst|sinalQ~regout\);

-- Location: LCCOMB_X1_Y13_N20
\controle_inst|sinal_out\ : cycloneii_lcell_comb
-- Equation(s):
-- \controle_inst|sinal_out~combout\ = LCELL((\controle_inst|sinalQ~regout\ & \confirmar~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \controle_inst|sinalQ~regout\,
	datad => \confirmar~combout\,
	combout => \controle_inst|sinal_out~combout\);

-- Location: LCCOMB_X6_Y19_N24
\banco_de_registradores_inst|memoria_registradores~210\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~210_combout\ = !\ula_inst|Add0~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \ula_inst|Add0~9_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~210_combout\);

-- Location: LCCOMB_X5_Y19_N26
\banco_de_registradores_inst|memoria_registradores~213\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~213_combout\ = !\ula_inst|Add0~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \ula_inst|Add0~14_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~213_combout\);

-- Location: LCCOMB_X9_Y19_N2
\banco_de_registradores_inst|memoria_registradores~216\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~216_combout\ = !\ula_inst|Add0~19_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \ula_inst|Add0~19_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~216_combout\);

-- Location: LCCOMB_X1_Y13_N30
\controle_inst|sinalQ~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \controle_inst|sinalQ~0_combout\ = !\confirmar~combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \confirmar~combout\,
	combout => \controle_inst|sinalQ~0_combout\);

-- Location: PIN_L2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\confirmar~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_confirmar,
	combout => \confirmar~combout\);

-- Location: CLKCTRL_G1
\controle_inst|sinal_out~clkctrl\ : cycloneii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \controle_inst|sinal_out~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \controle_inst|sinal_out~clkctrl_outclk\);

-- Location: LCCOMB_X9_Y19_N4
\banco_de_registradores_inst|memoria_registradores~44feeder\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~44feeder_combout\ = \ula_inst|Add0~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \ula_inst|Add0~24_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~44feeder_combout\);

-- Location: LCCOMB_X7_Y19_N12
\pc_inst|reg_inst|sinal_out[2]~15\ : cycloneii_lcell_comb
-- Equation(s):
-- \pc_inst|reg_inst|sinal_out[2]~15_combout\ = !\pc_inst|reg_inst|sinal_out\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \pc_inst|reg_inst|sinal_out\(2),
	combout => \pc_inst|reg_inst|sinal_out[2]~15_combout\);

-- Location: PIN_T22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\reset~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_reset,
	combout => \reset~combout\);

-- Location: LCFF_X7_Y19_N13
\pc_inst|reg_inst|sinal_out[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \pc_inst|reg_inst|sinal_out[2]~15_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \pc_inst|reg_inst|sinal_out\(2));

-- Location: LCCOMB_X7_Y19_N14
\pc_inst|reg_inst|sinal_out[3]~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \pc_inst|reg_inst|sinal_out[3]~5_combout\ = (\pc_inst|reg_inst|sinal_out\(3) & (\pc_inst|reg_inst|sinal_out\(2) $ (VCC))) # (!\pc_inst|reg_inst|sinal_out\(3) & (\pc_inst|reg_inst|sinal_out\(2) & VCC))
-- \pc_inst|reg_inst|sinal_out[3]~6\ = CARRY((\pc_inst|reg_inst|sinal_out\(3) & \pc_inst|reg_inst|sinal_out\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(3),
	datab => \pc_inst|reg_inst|sinal_out\(2),
	datad => VCC,
	combout => \pc_inst|reg_inst|sinal_out[3]~5_combout\,
	cout => \pc_inst|reg_inst|sinal_out[3]~6\);

-- Location: LCFF_X7_Y19_N15
\pc_inst|reg_inst|sinal_out[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \pc_inst|reg_inst|sinal_out[3]~5_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \pc_inst|reg_inst|sinal_out\(3));

-- Location: LCCOMB_X7_Y19_N16
\pc_inst|reg_inst|sinal_out[4]~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \pc_inst|reg_inst|sinal_out[4]~7_combout\ = (\pc_inst|reg_inst|sinal_out\(4) & (!\pc_inst|reg_inst|sinal_out[3]~6\)) # (!\pc_inst|reg_inst|sinal_out\(4) & ((\pc_inst|reg_inst|sinal_out[3]~6\) # (GND)))
-- \pc_inst|reg_inst|sinal_out[4]~8\ = CARRY((!\pc_inst|reg_inst|sinal_out[3]~6\) # (!\pc_inst|reg_inst|sinal_out\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \pc_inst|reg_inst|sinal_out\(4),
	datad => VCC,
	cin => \pc_inst|reg_inst|sinal_out[3]~6\,
	combout => \pc_inst|reg_inst|sinal_out[4]~7_combout\,
	cout => \pc_inst|reg_inst|sinal_out[4]~8\);

-- Location: LCFF_X7_Y19_N17
\pc_inst|reg_inst|sinal_out[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \pc_inst|reg_inst|sinal_out[4]~7_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \pc_inst|reg_inst|sinal_out\(4));

-- Location: LCCOMB_X7_Y19_N18
\pc_inst|reg_inst|sinal_out[5]~9\ : cycloneii_lcell_comb
-- Equation(s):
-- \pc_inst|reg_inst|sinal_out[5]~9_combout\ = (\pc_inst|reg_inst|sinal_out\(5) & (\pc_inst|reg_inst|sinal_out[4]~8\ $ (GND))) # (!\pc_inst|reg_inst|sinal_out\(5) & (!\pc_inst|reg_inst|sinal_out[4]~8\ & VCC))
-- \pc_inst|reg_inst|sinal_out[5]~10\ = CARRY((\pc_inst|reg_inst|sinal_out\(5) & !\pc_inst|reg_inst|sinal_out[4]~8\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \pc_inst|reg_inst|sinal_out\(5),
	datad => VCC,
	cin => \pc_inst|reg_inst|sinal_out[4]~8\,
	combout => \pc_inst|reg_inst|sinal_out[5]~9_combout\,
	cout => \pc_inst|reg_inst|sinal_out[5]~10\);

-- Location: LCFF_X7_Y19_N19
\pc_inst|reg_inst|sinal_out[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \pc_inst|reg_inst|sinal_out[5]~9_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \pc_inst|reg_inst|sinal_out\(5));

-- Location: LCCOMB_X7_Y19_N20
\pc_inst|reg_inst|sinal_out[6]~11\ : cycloneii_lcell_comb
-- Equation(s):
-- \pc_inst|reg_inst|sinal_out[6]~11_combout\ = (\pc_inst|reg_inst|sinal_out\(6) & (!\pc_inst|reg_inst|sinal_out[5]~10\)) # (!\pc_inst|reg_inst|sinal_out\(6) & ((\pc_inst|reg_inst|sinal_out[5]~10\) # (GND)))
-- \pc_inst|reg_inst|sinal_out[6]~12\ = CARRY((!\pc_inst|reg_inst|sinal_out[5]~10\) # (!\pc_inst|reg_inst|sinal_out\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \pc_inst|reg_inst|sinal_out\(6),
	datad => VCC,
	cin => \pc_inst|reg_inst|sinal_out[5]~10\,
	combout => \pc_inst|reg_inst|sinal_out[6]~11_combout\,
	cout => \pc_inst|reg_inst|sinal_out[6]~12\);

-- Location: LCFF_X7_Y19_N21
\pc_inst|reg_inst|sinal_out[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \pc_inst|reg_inst|sinal_out[6]~11_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \pc_inst|reg_inst|sinal_out\(6));

-- Location: LCCOMB_X7_Y19_N22
\pc_inst|reg_inst|sinal_out[7]~13\ : cycloneii_lcell_comb
-- Equation(s):
-- \pc_inst|reg_inst|sinal_out[7]~13_combout\ = \pc_inst|reg_inst|sinal_out[6]~12\ $ (!\pc_inst|reg_inst|sinal_out\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \pc_inst|reg_inst|sinal_out\(7),
	cin => \pc_inst|reg_inst|sinal_out[6]~12\,
	combout => \pc_inst|reg_inst|sinal_out[7]~13_combout\);

-- Location: LCFF_X7_Y19_N23
\pc_inst|reg_inst|sinal_out[7]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \pc_inst|reg_inst|sinal_out[7]~13_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \pc_inst|reg_inst|sinal_out\(7));

-- Location: LCCOMB_X7_Y19_N30
\rom_inst|memoria_ROM~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~6_combout\ = (!\pc_inst|reg_inst|sinal_out\(5) & (!\pc_inst|reg_inst|sinal_out\(6) & !\pc_inst|reg_inst|sinal_out\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \pc_inst|reg_inst|sinal_out\(5),
	datac => \pc_inst|reg_inst|sinal_out\(6),
	datad => \pc_inst|reg_inst|sinal_out\(7),
	combout => \rom_inst|memoria_ROM~6_combout\);

-- Location: LCCOMB_X6_Y19_N0
\rom_inst|memoria_ROM~13\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~13_combout\ = (\pc_inst|reg_inst|sinal_out\(4) & (!\pc_inst|reg_inst|sinal_out\(2) & (!\pc_inst|reg_inst|sinal_out\(3) & \rom_inst|memoria_ROM~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(4),
	datab => \pc_inst|reg_inst|sinal_out\(2),
	datac => \pc_inst|reg_inst|sinal_out\(3),
	datad => \rom_inst|memoria_ROM~6_combout\,
	combout => \rom_inst|memoria_ROM~13_combout\);

-- Location: LCCOMB_X7_Y19_N24
\rom_inst|memoria_ROM~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~7_combout\ = (!\pc_inst|reg_inst|sinal_out\(4) & (\pc_inst|reg_inst|sinal_out\(3) & \rom_inst|memoria_ROM~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(4),
	datab => \pc_inst|reg_inst|sinal_out\(3),
	datad => \rom_inst|memoria_ROM~6_combout\,
	combout => \rom_inst|memoria_ROM~7_combout\);

-- Location: LCCOMB_X7_Y19_N26
\rom_inst|memoria_ROM~9\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~9_combout\ = (!\pc_inst|reg_inst|sinal_out\(5) & ((\pc_inst|reg_inst|sinal_out\(2) & (!\pc_inst|reg_inst|sinal_out\(3) & !\pc_inst|reg_inst|sinal_out\(4))) # (!\pc_inst|reg_inst|sinal_out\(2) & (\pc_inst|reg_inst|sinal_out\(3) $ 
-- (\pc_inst|reg_inst|sinal_out\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \pc_inst|reg_inst|sinal_out\(3),
	datac => \pc_inst|reg_inst|sinal_out\(4),
	datad => \pc_inst|reg_inst|sinal_out\(5),
	combout => \rom_inst|memoria_ROM~9_combout\);

-- Location: LCCOMB_X7_Y19_N0
\rom_inst|memoria_ROM~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~16_combout\ = (!\pc_inst|reg_inst|sinal_out\(7) & (!\pc_inst|reg_inst|sinal_out\(6) & \rom_inst|memoria_ROM~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \pc_inst|reg_inst|sinal_out\(7),
	datac => \pc_inst|reg_inst|sinal_out\(6),
	datad => \rom_inst|memoria_ROM~9_combout\,
	combout => \rom_inst|memoria_ROM~16_combout\);

-- Location: LCCOMB_X5_Y19_N12
\ula_inst|Add0~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~8_combout\ = (!\rom_inst|memoria_ROM~13_combout\ & (\rom_inst|memoria_ROM~16_combout\ & ((!\rom_inst|memoria_ROM~7_combout\) # (!\pc_inst|reg_inst|sinal_out\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~13_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \ula_inst|Add0~8_combout\);

-- Location: LCCOMB_X5_Y19_N10
\banco_de_registradores_inst|memoria_registradores~209\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~209_combout\ = !\ula_inst|Add0~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \ula_inst|Add0~9_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~209_combout\);

-- Location: PIN_T21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\habilitaEscrita~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_habilitaEscrita,
	combout => \habilitaEscrita~combout\);

-- Location: LCCOMB_X6_Y19_N26
\rom_inst|memoria_ROM~15\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~15_combout\ = (!\pc_inst|reg_inst|sinal_out\(4) & (\pc_inst|reg_inst|sinal_out\(2) & \rom_inst|memoria_ROM~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(4),
	datab => \pc_inst|reg_inst|sinal_out\(2),
	datad => \rom_inst|memoria_ROM~6_combout\,
	combout => \rom_inst|memoria_ROM~15_combout\);

-- Location: LCCOMB_X7_Y19_N10
\rom_inst|memoria_ROM~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~14_combout\ = (!\pc_inst|reg_inst|sinal_out\(5) & (\pc_inst|reg_inst|sinal_out\(4) $ (((\pc_inst|reg_inst|sinal_out\(2)) # (\pc_inst|reg_inst|sinal_out\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(4),
	datab => \pc_inst|reg_inst|sinal_out\(5),
	datac => \pc_inst|reg_inst|sinal_out\(2),
	datad => \pc_inst|reg_inst|sinal_out\(3),
	combout => \rom_inst|memoria_ROM~14_combout\);

-- Location: LCCOMB_X9_Y19_N28
\rom_inst|memoria_ROM~18\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~18_combout\ = (!\pc_inst|reg_inst|sinal_out\(7) & (!\pc_inst|reg_inst|sinal_out\(6) & \rom_inst|memoria_ROM~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \pc_inst|reg_inst|sinal_out\(7),
	datac => \pc_inst|reg_inst|sinal_out\(6),
	datad => \rom_inst|memoria_ROM~14_combout\,
	combout => \rom_inst|memoria_ROM~18_combout\);

-- Location: LCCOMB_X9_Y19_N8
\banco_de_registradores_inst|memoria_registradores~203\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~203_combout\ = (!\pc_inst|reg_inst|sinal_out\(3) & (\habilitaEscrita~combout\ & (\rom_inst|memoria_ROM~15_combout\ & \rom_inst|memoria_ROM~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(3),
	datab => \habilitaEscrita~combout\,
	datac => \rom_inst|memoria_ROM~15_combout\,
	datad => \rom_inst|memoria_ROM~18_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~203_combout\);

-- Location: LCFF_X5_Y19_N11
\banco_de_registradores_inst|memoria_registradores~46\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~209_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~203_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~46_regout\);

-- Location: LCCOMB_X7_Y19_N28
\rom_inst|memoria_ROM~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~10_combout\ = (!\pc_inst|reg_inst|sinal_out\(2) & (\pc_inst|reg_inst|sinal_out\(3) & (!\pc_inst|reg_inst|sinal_out\(4) & \rom_inst|memoria_ROM~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \pc_inst|reg_inst|sinal_out\(3),
	datac => \pc_inst|reg_inst|sinal_out\(4),
	datad => \rom_inst|memoria_ROM~6_combout\,
	combout => \rom_inst|memoria_ROM~10_combout\);

-- Location: LCCOMB_X4_Y19_N20
\banco_de_registradores_inst|memoria_registradores~171\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~171_combout\ = (\rom_inst|memoria_ROM~16_combout\ & ((!\rom_inst|memoria_ROM~10_combout\))) # (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~31_regout\) # 
-- (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~31_regout\,
	datab => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~171_combout\);

-- Location: LCCOMB_X4_Y19_N2
\banco_de_registradores_inst|memoria_registradores~172\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~172_combout\ = (\banco_de_registradores_inst|memoria_registradores~171_combout\ & ((\banco_de_registradores_inst|memoria_registradores~41_regout\) # ((!\rom_inst|memoria_ROM~10_combout\)))) # 
-- (!\banco_de_registradores_inst|memoria_registradores~171_combout\ & (((!\banco_de_registradores_inst|memoria_registradores~46_regout\ & \rom_inst|memoria_ROM~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~41_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~46_regout\,
	datac => \banco_de_registradores_inst|memoria_registradores~171_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~172_combout\);

-- Location: LCCOMB_X7_Y19_N6
\rom_inst|memoria_ROM~11\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~11_combout\ = (!\pc_inst|reg_inst|sinal_out\(5) & ((\pc_inst|reg_inst|sinal_out\(3) & ((!\pc_inst|reg_inst|sinal_out\(4)))) # (!\pc_inst|reg_inst|sinal_out\(3) & (!\pc_inst|reg_inst|sinal_out\(2) & \pc_inst|reg_inst|sinal_out\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \pc_inst|reg_inst|sinal_out\(3),
	datac => \pc_inst|reg_inst|sinal_out\(4),
	datad => \pc_inst|reg_inst|sinal_out\(5),
	combout => \rom_inst|memoria_ROM~11_combout\);

-- Location: LCCOMB_X7_Y19_N2
\rom_inst|memoria_ROM~17\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~17_combout\ = (!\pc_inst|reg_inst|sinal_out\(7) & (!\pc_inst|reg_inst|sinal_out\(6) & \rom_inst|memoria_ROM~11_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \pc_inst|reg_inst|sinal_out\(7),
	datac => \pc_inst|reg_inst|sinal_out\(6),
	datad => \rom_inst|memoria_ROM~11_combout\,
	combout => \rom_inst|memoria_ROM~17_combout\);

-- Location: LCCOMB_X4_Y19_N4
\banco_de_registradores_inst|saidaA[0]~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaA[0]~0_combout\ = (!\rom_inst|memoria_ROM~17_combout\ & ((\rom_inst|memoria_ROM~10_combout\) # (\rom_inst|memoria_ROM~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~10_combout\,
	datab => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \banco_de_registradores_inst|saidaA[0]~0_combout\);

-- Location: LCCOMB_X9_Y19_N14
\banco_de_registradores_inst|memoria_registradores~208\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~208_combout\ = (\pc_inst|reg_inst|sinal_out\(3) & (\habilitaEscrita~combout\ & (\rom_inst|memoria_ROM~15_combout\ & !\rom_inst|memoria_ROM~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(3),
	datab => \habilitaEscrita~combout\,
	datac => \rom_inst|memoria_ROM~15_combout\,
	datad => \rom_inst|memoria_ROM~18_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~208_combout\);

-- Location: LCFF_X6_Y19_N27
\banco_de_registradores_inst|memoria_registradores~21\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~9_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~208_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~21_regout\);

-- Location: LCCOMB_X9_Y19_N16
\banco_de_registradores_inst|memoria_registradores~207\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~207_combout\ = (\habilitaEscrita~combout\ & (!\rom_inst|memoria_ROM~15_combout\ & !\rom_inst|memoria_ROM~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \habilitaEscrita~combout\,
	datac => \rom_inst|memoria_ROM~15_combout\,
	datad => \rom_inst|memoria_ROM~18_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~207_combout\);

-- Location: LCFF_X2_Y19_N15
\banco_de_registradores_inst|memoria_registradores~11\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~9_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~207_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~11_regout\);

-- Location: LCCOMB_X2_Y19_N14
\banco_de_registradores_inst|memoria_registradores~173\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~173_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((!\rom_inst|memoria_ROM~16_combout\))) # (!\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~11_regout\) # 
-- (\rom_inst|memoria_ROM~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~10_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~11_regout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~173_combout\);

-- Location: LCCOMB_X3_Y19_N14
\banco_de_registradores_inst|memoria_registradores~174\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~174_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~173_combout\ & ((\banco_de_registradores_inst|memoria_registradores~21_regout\))) # 
-- (!\banco_de_registradores_inst|memoria_registradores~173_combout\ & (!\banco_de_registradores_inst|memoria_registradores~26_regout\)))) # (!\rom_inst|memoria_ROM~10_combout\ & (((\banco_de_registradores_inst|memoria_registradores~173_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~26_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~21_regout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~173_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~174_combout\);

-- Location: LCCOMB_X4_Y19_N22
\banco_de_registradores_inst|saidaA[0]~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaA[0]~1_combout\ = (\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~172_combout\) # ((\banco_de_registradores_inst|saidaA[0]~0_combout\ & 
-- \banco_de_registradores_inst|memoria_registradores~174_combout\)))) # (!\rom_inst|memoria_ROM~17_combout\ & (((\banco_de_registradores_inst|saidaA[0]~0_combout\ & \banco_de_registradores_inst|memoria_registradores~174_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \banco_de_registradores_inst|memoria_registradores~172_combout\,
	datac => \banco_de_registradores_inst|saidaA[0]~0_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~174_combout\,
	combout => \banco_de_registradores_inst|saidaA[0]~1_combout\);

-- Location: LCCOMB_X4_Y19_N6
\ula_inst|Add0~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~5_cout\ = CARRY(\rom_inst|memoria_ROM~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~7_combout\,
	datad => VCC,
	cout => \ula_inst|Add0~5_cout\);

-- Location: LCCOMB_X4_Y19_N8
\ula_inst|Add0~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~6_combout\ = (\ula_inst|Add0~3_combout\ & ((\banco_de_registradores_inst|saidaA[0]~1_combout\ & (\ula_inst|Add0~5_cout\ & VCC)) # (!\banco_de_registradores_inst|saidaA[0]~1_combout\ & (!\ula_inst|Add0~5_cout\)))) # 
-- (!\ula_inst|Add0~3_combout\ & ((\banco_de_registradores_inst|saidaA[0]~1_combout\ & (!\ula_inst|Add0~5_cout\)) # (!\banco_de_registradores_inst|saidaA[0]~1_combout\ & ((\ula_inst|Add0~5_cout\) # (GND)))))
-- \ula_inst|Add0~7\ = CARRY((\ula_inst|Add0~3_combout\ & (!\banco_de_registradores_inst|saidaA[0]~1_combout\ & !\ula_inst|Add0~5_cout\)) # (!\ula_inst|Add0~3_combout\ & ((!\ula_inst|Add0~5_cout\) # (!\banco_de_registradores_inst|saidaA[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~3_combout\,
	datab => \banco_de_registradores_inst|saidaA[0]~1_combout\,
	datad => VCC,
	cin => \ula_inst|Add0~5_cout\,
	combout => \ula_inst|Add0~6_combout\,
	cout => \ula_inst|Add0~7\);

-- Location: LCCOMB_X5_Y19_N24
\ula_inst|Add0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~0_combout\ = (\pc_inst|reg_inst|sinal_out\(2) & (\rom_inst|memoria_ROM~7_combout\ & !\rom_inst|memoria_ROM~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \ula_inst|Add0~0_combout\);

-- Location: LCCOMB_X6_Y19_N28
\banco_de_registradores_inst|saidaB[0]~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[0]~0_combout\ = (\rom_inst|memoria_ROM~16_combout\ & ((\rom_inst|memoria_ROM~17_combout\ & (!\banco_de_registradores_inst|memoria_registradores~26_regout\)) # (!\rom_inst|memoria_ROM~17_combout\ & 
-- ((\banco_de_registradores_inst|memoria_registradores~21_regout\))))) # (!\rom_inst|memoria_ROM~16_combout\ & (((\rom_inst|memoria_ROM~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~26_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~21_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \banco_de_registradores_inst|saidaB[0]~0_combout\);

-- Location: LCCOMB_X6_Y19_N14
\banco_de_registradores_inst|saidaB[0]~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[0]~1_combout\ = (\banco_de_registradores_inst|saidaB[0]~0_combout\ & ((!\pc_inst|reg_inst|sinal_out\(2)) # (!\rom_inst|memoria_ROM~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~7_combout\,
	datac => \pc_inst|reg_inst|sinal_out\(2),
	datad => \banco_de_registradores_inst|saidaB[0]~0_combout\,
	combout => \banco_de_registradores_inst|saidaB[0]~1_combout\);

-- Location: LCCOMB_X9_Y19_N6
\banco_de_registradores_inst|memoria_registradores~204\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~204_combout\ = (\habilitaEscrita~combout\ & (!\rom_inst|memoria_ROM~15_combout\ & \rom_inst|memoria_ROM~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \habilitaEscrita~combout\,
	datac => \rom_inst|memoria_ROM~15_combout\,
	datad => \rom_inst|memoria_ROM~18_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~204_combout\);

-- Location: LCFF_X3_Y19_N1
\banco_de_registradores_inst|memoria_registradores~31\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \ula_inst|Add0~9_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~204_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~31_regout\);

-- Location: LCCOMB_X4_Y19_N28
\banco_de_registradores_inst|memoria_registradores~175\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~175_combout\ = (\rom_inst|memoria_ROM~16_combout\ & (\banco_de_registradores_inst|memoria_registradores~41_regout\ & ((!\rom_inst|memoria_ROM~17_combout\)))) # (!\rom_inst|memoria_ROM~16_combout\ & 
-- (((\banco_de_registradores_inst|memoria_registradores~31_regout\) # (\rom_inst|memoria_ROM~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~41_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~31_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~175_combout\);

-- Location: LCCOMB_X4_Y19_N18
\banco_de_registradores_inst|memoria_registradores~176\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~176_combout\ = (\banco_de_registradores_inst|memoria_registradores~175_combout\) # ((\rom_inst|memoria_ROM~17_combout\ & !\banco_de_registradores_inst|memoria_registradores~46_regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \banco_de_registradores_inst|memoria_registradores~46_regout\,
	datad => \banco_de_registradores_inst|memoria_registradores~175_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~176_combout\);

-- Location: LCCOMB_X3_Y19_N20
\banco_de_registradores_inst|saidaB[0]~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[0]~2_combout\ = (\banco_de_registradores_inst|saidaB[0]~1_combout\) # ((\rom_inst|memoria_ROM~12_combout\ & \banco_de_registradores_inst|memoria_registradores~176_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~12_combout\,
	datac => \banco_de_registradores_inst|saidaB[0]~1_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~176_combout\,
	combout => \banco_de_registradores_inst|saidaB[0]~2_combout\);

-- Location: LCCOMB_X3_Y19_N30
\ula_inst|Add0~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~2_combout\ = (\ula_inst|Add0~0_combout\ & (((\banco_de_registradores_inst|saidaB[0]~2_combout\) # (\banco_de_registradores_inst|saidaA[0]~1_combout\)))) # (!\ula_inst|Add0~0_combout\ & (\ula_inst|Add0~1_combout\ & 
-- (\banco_de_registradores_inst|saidaB[0]~2_combout\ & \banco_de_registradores_inst|saidaA[0]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~1_combout\,
	datab => \ula_inst|Add0~0_combout\,
	datac => \banco_de_registradores_inst|saidaB[0]~2_combout\,
	datad => \banco_de_registradores_inst|saidaA[0]~1_combout\,
	combout => \ula_inst|Add0~2_combout\);

-- Location: LCCOMB_X3_Y19_N0
\ula_inst|Add0~9\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~9_combout\ = (\ula_inst|Add0~2_combout\) # ((\ula_inst|Add0~8_combout\ & \ula_inst|Add0~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~8_combout\,
	datac => \ula_inst|Add0~6_combout\,
	datad => \ula_inst|Add0~2_combout\,
	combout => \ula_inst|Add0~9_combout\);

-- Location: LCCOMB_X6_Y19_N12
\banco_de_registradores_inst|memoria_registradores~212\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~212_combout\ = !\ula_inst|Add0~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \ula_inst|Add0~14_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~212_combout\);

-- Location: LCFF_X6_Y19_N13
\banco_de_registradores_inst|memoria_registradores~22\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~212_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~208_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~22_regout\);

-- Location: LCCOMB_X3_Y19_N4
\banco_de_registradores_inst|memoria_registradores~181\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~181_combout\ = (\rom_inst|memoria_ROM~17_combout\ & (((!\rom_inst|memoria_ROM~16_combout\)))) # (!\rom_inst|memoria_ROM~17_combout\ & ((\rom_inst|memoria_ROM~16_combout\ & 
-- ((!\banco_de_registradores_inst|memoria_registradores~22_regout\))) # (!\rom_inst|memoria_ROM~16_combout\ & (\banco_de_registradores_inst|memoria_registradores~12_regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~12_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~22_regout\,
	datac => \rom_inst|memoria_ROM~17_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~181_combout\);

-- Location: LCCOMB_X7_Y19_N8
\banco_de_registradores_inst|saidaB[0]~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[0]~3_combout\ = (\pc_inst|reg_inst|sinal_out\(2) & (!\rom_inst|memoria_ROM~7_combout\ & ((\rom_inst|memoria_ROM~16_combout\) # (\rom_inst|memoria_ROM~17_combout\)))) # (!\pc_inst|reg_inst|sinal_out\(2) & 
-- ((\rom_inst|memoria_ROM~16_combout\) # ((\rom_inst|memoria_ROM~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \banco_de_registradores_inst|saidaB[0]~3_combout\);

-- Location: LCCOMB_X3_Y19_N18
\banco_de_registradores_inst|saidaB[1]~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[1]~4_combout\ = (\banco_de_registradores_inst|saidaB[0]~3_combout\ & ((\rom_inst|memoria_ROM~17_combout\ & (!\banco_de_registradores_inst|memoria_registradores~27_regout\ & 
-- !\banco_de_registradores_inst|memoria_registradores~181_combout\)) # (!\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~181_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~27_regout\,
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~181_combout\,
	datad => \banco_de_registradores_inst|saidaB[0]~3_combout\,
	combout => \banco_de_registradores_inst|saidaB[1]~4_combout\);

-- Location: LCCOMB_X2_Y19_N28
\banco_de_registradores_inst|memoria_registradores~214\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~214_combout\ = !\ula_inst|Add0~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \ula_inst|Add0~14_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~214_combout\);

-- Location: LCCOMB_X9_Y19_N24
\banco_de_registradores_inst|memoria_registradores~205\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~205_combout\ = (\pc_inst|reg_inst|sinal_out\(3) & (\habilitaEscrita~combout\ & (\rom_inst|memoria_ROM~15_combout\ & \rom_inst|memoria_ROM~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(3),
	datab => \habilitaEscrita~combout\,
	datac => \rom_inst|memoria_ROM~15_combout\,
	datad => \rom_inst|memoria_ROM~18_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~205_combout\);

-- Location: LCFF_X2_Y19_N29
\banco_de_registradores_inst|memoria_registradores~42\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~214_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~205_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~42_regout\);

-- Location: LCCOMB_X2_Y19_N0
\banco_de_registradores_inst|memoria_registradores~182\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~182_combout\ = (\rom_inst|memoria_ROM~17_combout\ & (((!\rom_inst|memoria_ROM~16_combout\)))) # (!\rom_inst|memoria_ROM~17_combout\ & ((\rom_inst|memoria_ROM~16_combout\ & 
-- ((!\banco_de_registradores_inst|memoria_registradores~42_regout\))) # (!\rom_inst|memoria_ROM~16_combout\ & (\banco_de_registradores_inst|memoria_registradores~32_regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~32_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~42_regout\,
	datac => \rom_inst|memoria_ROM~17_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~182_combout\);

-- Location: LCCOMB_X2_Y19_N18
\banco_de_registradores_inst|memoria_registradores~183\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~183_combout\ = (\rom_inst|memoria_ROM~17_combout\ & (!\banco_de_registradores_inst|memoria_registradores~47_regout\ & !\banco_de_registradores_inst|memoria_registradores~182_combout\)) # 
-- (!\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~182_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~47_regout\,
	datac => \rom_inst|memoria_ROM~17_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~182_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~183_combout\);

-- Location: LCCOMB_X3_Y19_N24
\ula_inst|Add0~11\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~11_combout\ = \rom_inst|memoria_ROM~7_combout\ $ (((\banco_de_registradores_inst|saidaB[1]~4_combout\) # ((\rom_inst|memoria_ROM~12_combout\ & \banco_de_registradores_inst|memoria_registradores~183_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~12_combout\,
	datab => \banco_de_registradores_inst|saidaB[1]~4_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~183_combout\,
	combout => \ula_inst|Add0~11_combout\);

-- Location: LCCOMB_X4_Y19_N10
\ula_inst|Add0~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~12_combout\ = ((\banco_de_registradores_inst|saidaA[1]~2_combout\ $ (\ula_inst|Add0~11_combout\ $ (!\ula_inst|Add0~7\)))) # (GND)
-- \ula_inst|Add0~13\ = CARRY((\banco_de_registradores_inst|saidaA[1]~2_combout\ & ((\ula_inst|Add0~11_combout\) # (!\ula_inst|Add0~7\))) # (!\banco_de_registradores_inst|saidaA[1]~2_combout\ & (\ula_inst|Add0~11_combout\ & !\ula_inst|Add0~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|saidaA[1]~2_combout\,
	datab => \ula_inst|Add0~11_combout\,
	datad => VCC,
	cin => \ula_inst|Add0~7\,
	combout => \ula_inst|Add0~12_combout\,
	cout => \ula_inst|Add0~13\);

-- Location: LCCOMB_X5_Y19_N20
\ula_inst|Add0~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~1_combout\ = (\rom_inst|memoria_ROM~13_combout\ & (\rom_inst|memoria_ROM~16_combout\ $ (((\pc_inst|reg_inst|sinal_out\(2) & \rom_inst|memoria_ROM~7_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~13_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \ula_inst|Add0~1_combout\);

-- Location: LCCOMB_X2_Y19_N8
\banco_de_registradores_inst|saidaB[1]~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[1]~5_combout\ = (\banco_de_registradores_inst|saidaB[1]~4_combout\) # ((\rom_inst|memoria_ROM~12_combout\ & \banco_de_registradores_inst|memoria_registradores~183_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~12_combout\,
	datab => \banco_de_registradores_inst|saidaB[1]~4_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~183_combout\,
	combout => \banco_de_registradores_inst|saidaB[1]~5_combout\);

-- Location: LCCOMB_X2_Y19_N22
\banco_de_registradores_inst|memoria_registradores~179\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~179_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~32_regout\) # (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~32_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~179_combout\);

-- Location: LCCOMB_X2_Y19_N30
\banco_de_registradores_inst|memoria_registradores~180\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~180_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~179_combout\ & ((!\banco_de_registradores_inst|memoria_registradores~42_regout\))) # 
-- (!\banco_de_registradores_inst|memoria_registradores~179_combout\ & (!\banco_de_registradores_inst|memoria_registradores~47_regout\)))) # (!\rom_inst|memoria_ROM~10_combout\ & (((\banco_de_registradores_inst|memoria_registradores~179_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~47_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~42_regout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~179_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~180_combout\);

-- Location: LCCOMB_X6_Y19_N18
\banco_de_registradores_inst|memoria_registradores~211\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~211_combout\ = !\ula_inst|Add0~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \ula_inst|Add0~14_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~211_combout\);

-- Location: LCCOMB_X9_Y19_N26
\banco_de_registradores_inst|memoria_registradores~206\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~206_combout\ = (!\pc_inst|reg_inst|sinal_out\(3) & (\habilitaEscrita~combout\ & (\rom_inst|memoria_ROM~15_combout\ & !\rom_inst|memoria_ROM~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(3),
	datab => \habilitaEscrita~combout\,
	datac => \rom_inst|memoria_ROM~15_combout\,
	datad => \rom_inst|memoria_ROM~18_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~206_combout\);

-- Location: LCFF_X6_Y19_N19
\banco_de_registradores_inst|memoria_registradores~27\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~211_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~206_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~27_regout\);

-- Location: LCFF_X2_Y19_N5
\banco_de_registradores_inst|memoria_registradores~12\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~14_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~207_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~12_regout\);

-- Location: LCCOMB_X2_Y19_N6
\banco_de_registradores_inst|memoria_registradores~177\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~177_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~12_regout\) # (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \banco_de_registradores_inst|memoria_registradores~12_regout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~177_combout\);

-- Location: LCCOMB_X2_Y19_N24
\banco_de_registradores_inst|memoria_registradores~178\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~178_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~177_combout\ & (!\banco_de_registradores_inst|memoria_registradores~22_regout\)) # 
-- (!\banco_de_registradores_inst|memoria_registradores~177_combout\ & ((!\banco_de_registradores_inst|memoria_registradores~27_regout\))))) # (!\rom_inst|memoria_ROM~10_combout\ & (((\banco_de_registradores_inst|memoria_registradores~177_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~22_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~27_regout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~177_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~178_combout\);

-- Location: LCCOMB_X3_Y19_N10
\banco_de_registradores_inst|saidaA[1]~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaA[1]~2_combout\ = (\banco_de_registradores_inst|saidaA[0]~0_combout\ & ((\banco_de_registradores_inst|memoria_registradores~178_combout\) # ((\rom_inst|memoria_ROM~17_combout\ & 
-- \banco_de_registradores_inst|memoria_registradores~180_combout\)))) # (!\banco_de_registradores_inst|saidaA[0]~0_combout\ & (\rom_inst|memoria_ROM~17_combout\ & (\banco_de_registradores_inst|memoria_registradores~180_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|saidaA[0]~0_combout\,
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~180_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~178_combout\,
	combout => \banco_de_registradores_inst|saidaA[1]~2_combout\);

-- Location: LCCOMB_X2_Y19_N10
\ula_inst|Add0~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~10_combout\ = (\ula_inst|Add0~0_combout\ & (((\banco_de_registradores_inst|saidaB[1]~5_combout\) # (\banco_de_registradores_inst|saidaA[1]~2_combout\)))) # (!\ula_inst|Add0~0_combout\ & (\ula_inst|Add0~1_combout\ & 
-- (\banco_de_registradores_inst|saidaB[1]~5_combout\ & \banco_de_registradores_inst|saidaA[1]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~0_combout\,
	datab => \ula_inst|Add0~1_combout\,
	datac => \banco_de_registradores_inst|saidaB[1]~5_combout\,
	datad => \banco_de_registradores_inst|saidaA[1]~2_combout\,
	combout => \ula_inst|Add0~10_combout\);

-- Location: LCCOMB_X3_Y19_N8
\ula_inst|Add0~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~14_combout\ = (\ula_inst|Add0~10_combout\) # ((\ula_inst|Add0~8_combout\ & \ula_inst|Add0~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~8_combout\,
	datac => \ula_inst|Add0~12_combout\,
	datad => \ula_inst|Add0~10_combout\,
	combout => \ula_inst|Add0~14_combout\);

-- Location: LCFF_X4_Y19_N27
\banco_de_registradores_inst|memoria_registradores~23\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \ula_inst|Add0~19_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~208_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~23_regout\);

-- Location: LCFF_X4_Y19_N25
\banco_de_registradores_inst|memoria_registradores~13\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~19_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~207_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~13_regout\);

-- Location: LCCOMB_X5_Y19_N0
\banco_de_registradores_inst|memoria_registradores~184\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~184_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~13_regout\) # (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \banco_de_registradores_inst|memoria_registradores~13_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~184_combout\);

-- Location: LCCOMB_X5_Y19_N2
\banco_de_registradores_inst|memoria_registradores~185\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~185_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~184_combout\ & ((\banco_de_registradores_inst|memoria_registradores~23_regout\))) # 
-- (!\banco_de_registradores_inst|memoria_registradores~184_combout\ & (\banco_de_registradores_inst|memoria_registradores~28_regout\)))) # (!\rom_inst|memoria_ROM~10_combout\ & (((\banco_de_registradores_inst|memoria_registradores~184_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~28_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~23_regout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~184_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~185_combout\);

-- Location: LCCOMB_X8_Y19_N2
\banco_de_registradores_inst|memoria_registradores~215\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~215_combout\ = !\ula_inst|Add0~19_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \ula_inst|Add0~19_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~215_combout\);

-- Location: LCFF_X8_Y19_N3
\banco_de_registradores_inst|memoria_registradores~48\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~215_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~203_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~48_regout\);

-- Location: LCCOMB_X6_Y19_N30
\banco_de_registradores_inst|memoria_registradores~186\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~186_combout\ = (\rom_inst|memoria_ROM~16_combout\ & ((!\rom_inst|memoria_ROM~10_combout\))) # (!\rom_inst|memoria_ROM~16_combout\ & ((\rom_inst|memoria_ROM~10_combout\) # 
-- (!\banco_de_registradores_inst|memoria_registradores~33_regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~33_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~186_combout\);

-- Location: LCCOMB_X6_Y19_N8
\banco_de_registradores_inst|memoria_registradores~187\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~187_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~186_combout\ & (!\banco_de_registradores_inst|memoria_registradores~43_regout\)) # 
-- (!\banco_de_registradores_inst|memoria_registradores~186_combout\ & ((!\banco_de_registradores_inst|memoria_registradores~48_regout\))))) # (!\rom_inst|memoria_ROM~10_combout\ & (((\banco_de_registradores_inst|memoria_registradores~186_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~43_regout\,
	datab => \rom_inst|memoria_ROM~10_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~48_regout\,
	datad => \banco_de_registradores_inst|memoria_registradores~186_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~187_combout\);

-- Location: LCCOMB_X5_Y19_N16
\banco_de_registradores_inst|saidaA[2]~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaA[2]~3_combout\ = (\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~187_combout\) # ((\banco_de_registradores_inst|memoria_registradores~185_combout\ & 
-- \banco_de_registradores_inst|saidaA[0]~0_combout\)))) # (!\rom_inst|memoria_ROM~17_combout\ & (\banco_de_registradores_inst|memoria_registradores~185_combout\ & ((\banco_de_registradores_inst|saidaA[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \banco_de_registradores_inst|memoria_registradores~185_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~187_combout\,
	datad => \banco_de_registradores_inst|saidaA[0]~0_combout\,
	combout => \banco_de_registradores_inst|saidaA[2]~3_combout\);

-- Location: LCCOMB_X8_Y19_N8
\banco_de_registradores_inst|memoria_registradores~189\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~189_combout\ = (\rom_inst|memoria_ROM~16_combout\ & (((\banco_de_registradores_inst|memoria_registradores~23_regout\ & !\rom_inst|memoria_ROM~17_combout\)))) # (!\rom_inst|memoria_ROM~16_combout\ & 
-- ((\banco_de_registradores_inst|memoria_registradores~13_regout\) # ((\rom_inst|memoria_ROM~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~13_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~23_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~189_combout\);

-- Location: LCFF_X8_Y19_N25
\banco_de_registradores_inst|memoria_registradores~28\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~19_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~206_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~28_regout\);

-- Location: LCCOMB_X8_Y19_N24
\banco_de_registradores_inst|saidaB[2]~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[2]~7_combout\ = (\banco_de_registradores_inst|saidaB[0]~3_combout\ & ((\rom_inst|memoria_ROM~17_combout\ & (!\banco_de_registradores_inst|memoria_registradores~189_combout\ & 
-- \banco_de_registradores_inst|memoria_registradores~28_regout\)) # (!\rom_inst|memoria_ROM~17_combout\ & (\banco_de_registradores_inst|memoria_registradores~189_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \banco_de_registradores_inst|memoria_registradores~189_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~28_regout\,
	datad => \banco_de_registradores_inst|saidaB[0]~3_combout\,
	combout => \banco_de_registradores_inst|saidaB[2]~7_combout\);

-- Location: LCCOMB_X7_Y19_N4
\rom_inst|memoria_ROM~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~12_combout\ = (\pc_inst|reg_inst|sinal_out\(3) & (\pc_inst|reg_inst|sinal_out\(2) & (!\pc_inst|reg_inst|sinal_out\(4) & \rom_inst|memoria_ROM~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(3),
	datab => \pc_inst|reg_inst|sinal_out\(2),
	datac => \pc_inst|reg_inst|sinal_out\(4),
	datad => \rom_inst|memoria_ROM~6_combout\,
	combout => \rom_inst|memoria_ROM~12_combout\);

-- Location: LCCOMB_X9_Y19_N20
\banco_de_registradores_inst|memoria_registradores~217\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~217_combout\ = !\ula_inst|Add0~19_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \ula_inst|Add0~19_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~217_combout\);

-- Location: LCFF_X9_Y19_N21
\banco_de_registradores_inst|memoria_registradores~43\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \banco_de_registradores_inst|memoria_registradores~217_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~205_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~43_regout\);

-- Location: LCCOMB_X8_Y19_N12
\banco_de_registradores_inst|memoria_registradores~188\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~188_combout\ = (\rom_inst|memoria_ROM~16_combout\ & (((!\banco_de_registradores_inst|memoria_registradores~43_regout\ & !\rom_inst|memoria_ROM~17_combout\)))) # (!\rom_inst|memoria_ROM~16_combout\ & 
-- (((\rom_inst|memoria_ROM~17_combout\)) # (!\banco_de_registradores_inst|memoria_registradores~33_regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~33_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~43_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~188_combout\);

-- Location: LCCOMB_X8_Y19_N30
\banco_de_registradores_inst|saidaB[2]~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[2]~6_combout\ = (\rom_inst|memoria_ROM~12_combout\ & ((\banco_de_registradores_inst|memoria_registradores~188_combout\) # ((\rom_inst|memoria_ROM~17_combout\ & 
-- !\banco_de_registradores_inst|memoria_registradores~48_regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \banco_de_registradores_inst|memoria_registradores~48_regout\,
	datac => \rom_inst|memoria_ROM~12_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~188_combout\,
	combout => \banco_de_registradores_inst|saidaB[2]~6_combout\);

-- Location: LCCOMB_X8_Y19_N18
\banco_de_registradores_inst|saidaB[2]~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[2]~8_combout\ = (\banco_de_registradores_inst|saidaB[2]~7_combout\) # (\banco_de_registradores_inst|saidaB[2]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \banco_de_registradores_inst|saidaB[2]~7_combout\,
	datad => \banco_de_registradores_inst|saidaB[2]~6_combout\,
	combout => \banco_de_registradores_inst|saidaB[2]~8_combout\);

-- Location: LCCOMB_X5_Y19_N14
\ula_inst|Add0~15\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~15_combout\ = (\ula_inst|Add0~0_combout\ & (((\banco_de_registradores_inst|saidaA[2]~3_combout\) # (\banco_de_registradores_inst|saidaB[2]~8_combout\)))) # (!\ula_inst|Add0~0_combout\ & (\ula_inst|Add0~1_combout\ & 
-- (\banco_de_registradores_inst|saidaA[2]~3_combout\ & \banco_de_registradores_inst|saidaB[2]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~0_combout\,
	datab => \ula_inst|Add0~1_combout\,
	datac => \banco_de_registradores_inst|saidaA[2]~3_combout\,
	datad => \banco_de_registradores_inst|saidaB[2]~8_combout\,
	combout => \ula_inst|Add0~15_combout\);

-- Location: LCCOMB_X4_Y19_N0
\ula_inst|Add0~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~16_combout\ = \rom_inst|memoria_ROM~7_combout\ $ (((\banco_de_registradores_inst|saidaB[2]~7_combout\) # (\banco_de_registradores_inst|saidaB[2]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \banco_de_registradores_inst|saidaB[2]~7_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \banco_de_registradores_inst|saidaB[2]~6_combout\,
	combout => \ula_inst|Add0~16_combout\);

-- Location: LCCOMB_X4_Y19_N12
\ula_inst|Add0~17\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~17_combout\ = (\banco_de_registradores_inst|saidaA[2]~3_combout\ & ((\ula_inst|Add0~16_combout\ & (\ula_inst|Add0~13\ & VCC)) # (!\ula_inst|Add0~16_combout\ & (!\ula_inst|Add0~13\)))) # (!\banco_de_registradores_inst|saidaA[2]~3_combout\ & 
-- ((\ula_inst|Add0~16_combout\ & (!\ula_inst|Add0~13\)) # (!\ula_inst|Add0~16_combout\ & ((\ula_inst|Add0~13\) # (GND)))))
-- \ula_inst|Add0~18\ = CARRY((\banco_de_registradores_inst|saidaA[2]~3_combout\ & (!\ula_inst|Add0~16_combout\ & !\ula_inst|Add0~13\)) # (!\banco_de_registradores_inst|saidaA[2]~3_combout\ & ((!\ula_inst|Add0~13\) # (!\ula_inst|Add0~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|saidaA[2]~3_combout\,
	datab => \ula_inst|Add0~16_combout\,
	datad => VCC,
	cin => \ula_inst|Add0~13\,
	combout => \ula_inst|Add0~17_combout\,
	cout => \ula_inst|Add0~18\);

-- Location: LCCOMB_X4_Y19_N26
\ula_inst|Add0~19\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~19_combout\ = (\ula_inst|Add0~15_combout\) # ((\ula_inst|Add0~8_combout\ & \ula_inst|Add0~17_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ula_inst|Add0~8_combout\,
	datac => \ula_inst|Add0~15_combout\,
	datad => \ula_inst|Add0~17_combout\,
	combout => \ula_inst|Add0~19_combout\);

-- Location: LCFF_X8_Y19_N29
\banco_de_registradores_inst|memoria_registradores~49\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~24_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~203_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~49_regout\);

-- Location: LCCOMB_X9_Y19_N30
\banco_de_registradores_inst|memoria_registradores~192\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~192_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~34_regout\) # (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~34_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~192_combout\);

-- Location: LCCOMB_X8_Y19_N28
\banco_de_registradores_inst|memoria_registradores~193\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~193_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~192_combout\ & (\banco_de_registradores_inst|memoria_registradores~44_regout\)) # 
-- (!\banco_de_registradores_inst|memoria_registradores~192_combout\ & ((\banco_de_registradores_inst|memoria_registradores~49_regout\))))) # (!\rom_inst|memoria_ROM~10_combout\ & (((\banco_de_registradores_inst|memoria_registradores~192_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~44_regout\,
	datab => \rom_inst|memoria_ROM~10_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~49_regout\,
	datad => \banco_de_registradores_inst|memoria_registradores~192_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~193_combout\);

-- Location: LCCOMB_X8_Y19_N26
\banco_de_registradores_inst|saidaA[3]~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaA[3]~4_combout\ = (\banco_de_registradores_inst|memoria_registradores~191_combout\ & ((\banco_de_registradores_inst|saidaA[0]~0_combout\) # ((\rom_inst|memoria_ROM~17_combout\ & 
-- \banco_de_registradores_inst|memoria_registradores~193_combout\)))) # (!\banco_de_registradores_inst|memoria_registradores~191_combout\ & (\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~193_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~191_combout\,
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \banco_de_registradores_inst|saidaA[0]~0_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~193_combout\,
	combout => \banco_de_registradores_inst|saidaA[3]~4_combout\);

-- Location: LCCOMB_X4_Y19_N14
\ula_inst|Add0~22\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~22_combout\ = ((\ula_inst|Add0~21_combout\ $ (\banco_de_registradores_inst|saidaA[3]~4_combout\ $ (!\ula_inst|Add0~18\)))) # (GND)
-- \ula_inst|Add0~23\ = CARRY((\ula_inst|Add0~21_combout\ & ((\banco_de_registradores_inst|saidaA[3]~4_combout\) # (!\ula_inst|Add0~18\))) # (!\ula_inst|Add0~21_combout\ & (\banco_de_registradores_inst|saidaA[3]~4_combout\ & !\ula_inst|Add0~18\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~21_combout\,
	datab => \banco_de_registradores_inst|saidaA[3]~4_combout\,
	datad => VCC,
	cin => \ula_inst|Add0~18\,
	combout => \ula_inst|Add0~22_combout\,
	cout => \ula_inst|Add0~23\);

-- Location: LCCOMB_X8_Y19_N6
\ula_inst|Add0~20\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~20_combout\ = (\banco_de_registradores_inst|saidaB[3]~11_combout\ & ((\ula_inst|Add0~0_combout\) # ((\ula_inst|Add0~1_combout\ & \banco_de_registradores_inst|saidaA[3]~4_combout\)))) # (!\banco_de_registradores_inst|saidaB[3]~11_combout\ & 
-- (\ula_inst|Add0~0_combout\ & ((\banco_de_registradores_inst|saidaA[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|saidaB[3]~11_combout\,
	datab => \ula_inst|Add0~0_combout\,
	datac => \ula_inst|Add0~1_combout\,
	datad => \banco_de_registradores_inst|saidaA[3]~4_combout\,
	combout => \ula_inst|Add0~20_combout\);

-- Location: LCCOMB_X4_Y19_N30
\ula_inst|Add0~24\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~24_combout\ = (\ula_inst|Add0~20_combout\) # ((\ula_inst|Add0~8_combout\ & \ula_inst|Add0~22_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ula_inst|Add0~8_combout\,
	datac => \ula_inst|Add0~22_combout\,
	datad => \ula_inst|Add0~20_combout\,
	combout => \ula_inst|Add0~24_combout\);

-- Location: LCCOMB_X2_Y19_N12
\ula_inst|Equal0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Equal0~0_combout\ = (!\ula_inst|Add0~9_combout\ & (!\ula_inst|Add0~10_combout\ & ((!\ula_inst|Add0~12_combout\) # (!\ula_inst|Add0~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~8_combout\,
	datab => \ula_inst|Add0~12_combout\,
	datac => \ula_inst|Add0~9_combout\,
	datad => \ula_inst|Add0~10_combout\,
	combout => \ula_inst|Equal0~0_combout\);

-- Location: LCFF_X5_Y19_N29
\banco_de_registradores_inst|memoria_registradores~50\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~29_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~203_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~50_regout\);

-- Location: LCFF_X7_Y19_N25
\banco_de_registradores_inst|memoria_registradores~35\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~29_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~204_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~35_regout\);

-- Location: LCCOMB_X6_Y19_N22
\banco_de_registradores_inst|memoria_registradores~198\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~198_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~35_regout\) # (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~35_regout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~198_combout\);

-- Location: LCCOMB_X6_Y19_N16
\banco_de_registradores_inst|memoria_registradores~199\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~199_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\banco_de_registradores_inst|memoria_registradores~198_combout\ & (\banco_de_registradores_inst|memoria_registradores~45_regout\)) # 
-- (!\banco_de_registradores_inst|memoria_registradores~198_combout\ & ((\banco_de_registradores_inst|memoria_registradores~50_regout\))))) # (!\rom_inst|memoria_ROM~10_combout\ & (((\banco_de_registradores_inst|memoria_registradores~198_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~45_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~50_regout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~198_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~199_combout\);

-- Location: LCFF_X6_Y19_N3
\banco_de_registradores_inst|memoria_registradores~25\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~29_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~208_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~25_regout\);

-- Location: LCFF_X4_Y19_N19
\banco_de_registradores_inst|memoria_registradores~15\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~29_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~207_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~15_regout\);

-- Location: LCCOMB_X6_Y19_N20
\banco_de_registradores_inst|memoria_registradores~196\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~196_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~15_regout\) # (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \banco_de_registradores_inst|memoria_registradores~15_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~196_combout\);

-- Location: LCCOMB_X6_Y19_N4
\banco_de_registradores_inst|memoria_registradores~197\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~197_combout\ = (\banco_de_registradores_inst|memoria_registradores~196_combout\ & (((\banco_de_registradores_inst|memoria_registradores~25_regout\) # (!\rom_inst|memoria_ROM~10_combout\)))) # 
-- (!\banco_de_registradores_inst|memoria_registradores~196_combout\ & (\banco_de_registradores_inst|memoria_registradores~30_regout\ & ((\rom_inst|memoria_ROM~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~30_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~25_regout\,
	datac => \banco_de_registradores_inst|memoria_registradores~196_combout\,
	datad => \rom_inst|memoria_ROM~10_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~197_combout\);

-- Location: LCCOMB_X5_Y19_N4
\banco_de_registradores_inst|saidaA[4]~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaA[4]~5_combout\ = (\banco_de_registradores_inst|saidaA[0]~0_combout\ & ((\banco_de_registradores_inst|memoria_registradores~197_combout\) # ((\rom_inst|memoria_ROM~17_combout\ & 
-- \banco_de_registradores_inst|memoria_registradores~199_combout\)))) # (!\banco_de_registradores_inst|saidaA[0]~0_combout\ & (\rom_inst|memoria_ROM~17_combout\ & (\banco_de_registradores_inst|memoria_registradores~199_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|saidaA[0]~0_combout\,
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~199_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~197_combout\,
	combout => \banco_de_registradores_inst|saidaA[4]~5_combout\);

-- Location: LCFF_X6_Y19_N11
\banco_de_registradores_inst|memoria_registradores~30\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~29_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~206_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~30_regout\);

-- Location: LCCOMB_X6_Y19_N2
\banco_de_registradores_inst|memoria_registradores~200\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~200_combout\ = (\rom_inst|memoria_ROM~17_combout\ & (!\rom_inst|memoria_ROM~16_combout\)) # (!\rom_inst|memoria_ROM~17_combout\ & ((\rom_inst|memoria_ROM~16_combout\ & 
-- (\banco_de_registradores_inst|memoria_registradores~25_regout\)) # (!\rom_inst|memoria_ROM~16_combout\ & ((\banco_de_registradores_inst|memoria_registradores~15_regout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001101100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~25_regout\,
	datad => \banco_de_registradores_inst|memoria_registradores~15_regout\,
	combout => \banco_de_registradores_inst|memoria_registradores~200_combout\);

-- Location: LCCOMB_X6_Y19_N10
\banco_de_registradores_inst|saidaB[4]~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[4]~12_combout\ = (\banco_de_registradores_inst|saidaB[0]~3_combout\ & ((\rom_inst|memoria_ROM~17_combout\ & (\banco_de_registradores_inst|memoria_registradores~30_regout\ & 
-- !\banco_de_registradores_inst|memoria_registradores~200_combout\)) # (!\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~200_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \banco_de_registradores_inst|saidaB[0]~3_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~30_regout\,
	datad => \banco_de_registradores_inst|memoria_registradores~200_combout\,
	combout => \banco_de_registradores_inst|saidaB[4]~12_combout\);

-- Location: LCFF_X5_Y19_N31
\banco_de_registradores_inst|memoria_registradores~45\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	datain => \ula_inst|Add0~29_combout\,
	ena => \banco_de_registradores_inst|memoria_registradores~205_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~45_regout\);

-- Location: LCCOMB_X6_Y19_N6
\banco_de_registradores_inst|memoria_registradores~201\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~201_combout\ = (\rom_inst|memoria_ROM~17_combout\ & (!\rom_inst|memoria_ROM~16_combout\)) # (!\rom_inst|memoria_ROM~17_combout\ & ((\rom_inst|memoria_ROM~16_combout\ & 
-- ((\banco_de_registradores_inst|memoria_registradores~45_regout\))) # (!\rom_inst|memoria_ROM~16_combout\ & (\banco_de_registradores_inst|memoria_registradores~35_regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~35_regout\,
	datad => \banco_de_registradores_inst|memoria_registradores~45_regout\,
	combout => \banco_de_registradores_inst|memoria_registradores~201_combout\);

-- Location: LCCOMB_X5_Y19_N28
\banco_de_registradores_inst|memoria_registradores~202\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~202_combout\ = (\rom_inst|memoria_ROM~17_combout\ & (\banco_de_registradores_inst|memoria_registradores~50_regout\ & !\banco_de_registradores_inst|memoria_registradores~201_combout\)) # 
-- (!\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~201_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datac => \banco_de_registradores_inst|memoria_registradores~50_regout\,
	datad => \banco_de_registradores_inst|memoria_registradores~201_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~202_combout\);

-- Location: LCCOMB_X5_Y19_N18
\banco_de_registradores_inst|saidaB[4]~13\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[4]~13_combout\ = (\banco_de_registradores_inst|saidaB[4]~12_combout\) # ((\rom_inst|memoria_ROM~12_combout\ & \banco_de_registradores_inst|memoria_registradores~202_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~12_combout\,
	datac => \banco_de_registradores_inst|saidaB[4]~12_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~202_combout\,
	combout => \banco_de_registradores_inst|saidaB[4]~13_combout\);

-- Location: LCCOMB_X5_Y19_N8
\ula_inst|Add0~25\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~25_combout\ = (\ula_inst|Add0~0_combout\ & ((\banco_de_registradores_inst|saidaA[4]~5_combout\) # ((\banco_de_registradores_inst|saidaB[4]~13_combout\)))) # (!\ula_inst|Add0~0_combout\ & (\banco_de_registradores_inst|saidaA[4]~5_combout\ & 
-- (\ula_inst|Add0~1_combout\ & \banco_de_registradores_inst|saidaB[4]~13_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~0_combout\,
	datab => \banco_de_registradores_inst|saidaA[4]~5_combout\,
	datac => \ula_inst|Add0~1_combout\,
	datad => \banco_de_registradores_inst|saidaB[4]~13_combout\,
	combout => \ula_inst|Add0~25_combout\);

-- Location: LCCOMB_X5_Y19_N22
\ula_inst|Add0~26\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~26_combout\ = \rom_inst|memoria_ROM~7_combout\ $ (((\banco_de_registradores_inst|saidaB[4]~12_combout\) # ((\rom_inst|memoria_ROM~12_combout\ & \banco_de_registradores_inst|memoria_registradores~202_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~7_combout\,
	datab => \rom_inst|memoria_ROM~12_combout\,
	datac => \banco_de_registradores_inst|saidaB[4]~12_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~202_combout\,
	combout => \ula_inst|Add0~26_combout\);

-- Location: LCCOMB_X4_Y19_N16
\ula_inst|Add0~27\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~27_combout\ = \ula_inst|Add0~26_combout\ $ (\ula_inst|Add0~23\ $ (\banco_de_registradores_inst|saidaA[4]~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ula_inst|Add0~26_combout\,
	datad => \banco_de_registradores_inst|saidaA[4]~5_combout\,
	cin => \ula_inst|Add0~23\,
	combout => \ula_inst|Add0~27_combout\);

-- Location: LCCOMB_X5_Y19_N30
\ula_inst|Add0~29\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Add0~29_combout\ = (\ula_inst|Add0~25_combout\) # ((\ula_inst|Add0~8_combout\ & \ula_inst|Add0~27_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~8_combout\,
	datac => \ula_inst|Add0~25_combout\,
	datad => \ula_inst|Add0~27_combout\,
	combout => \ula_inst|Add0~29_combout\);

-- Location: LCCOMB_X9_Y19_N22
\ula_inst|Equal0~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \ula_inst|Equal0~1_combout\ = (\ula_inst|Equal0~0_combout\ & (!\ula_inst|Add0~29_combout\ & (!\ula_inst|Add0~24_combout\ & !\ula_inst|Add0~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Equal0~0_combout\,
	datab => \ula_inst|Add0~29_combout\,
	datac => \ula_inst|Add0~24_combout\,
	datad => \ula_inst|Add0~19_combout\,
	combout => \ula_inst|Equal0~1_combout\);

-- Location: PIN_L1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\clk~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_clk,
	combout => \clk~combout\);

-- Location: CLKCTRL_G2
\clk~clkctrl\ : cycloneii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~clkctrl_outclk\);

-- Location: LCCOMB_X3_Y19_N2
\display1_inst|Mux6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display1_inst|Mux6~0_combout\ = (\ula_inst|Add0~19_combout\ & (!\ula_inst|Add0~14_combout\ & (\ula_inst|Add0~9_combout\ $ (!\ula_inst|Add0~24_combout\)))) # (!\ula_inst|Add0~19_combout\ & (\ula_inst|Add0~9_combout\ & (\ula_inst|Add0~14_combout\ $ 
-- (!\ula_inst|Add0~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~19_combout\,
	datab => \ula_inst|Add0~9_combout\,
	datac => \ula_inst|Add0~14_combout\,
	datad => \ula_inst|Add0~24_combout\,
	combout => \display1_inst|Mux6~0_combout\);

-- Location: LCFF_X3_Y19_N3
\display1_inst|seg[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display1_inst|Mux6~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display1_inst|seg\(0));

-- Location: LCCOMB_X3_Y19_N28
\display1_inst|Mux5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display1_inst|Mux5~0_combout\ = (\ula_inst|Add0~14_combout\ & ((\ula_inst|Add0~9_combout\ & ((\ula_inst|Add0~24_combout\))) # (!\ula_inst|Add0~9_combout\ & (\ula_inst|Add0~19_combout\)))) # (!\ula_inst|Add0~14_combout\ & (\ula_inst|Add0~19_combout\ & 
-- (\ula_inst|Add0~9_combout\ $ (\ula_inst|Add0~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~19_combout\,
	datab => \ula_inst|Add0~9_combout\,
	datac => \ula_inst|Add0~14_combout\,
	datad => \ula_inst|Add0~24_combout\,
	combout => \display1_inst|Mux5~0_combout\);

-- Location: LCFF_X3_Y19_N29
\display1_inst|seg[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display1_inst|Mux5~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display1_inst|seg\(1));

-- Location: LCCOMB_X3_Y19_N22
\display1_inst|Mux4~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display1_inst|Mux4~0_combout\ = (\ula_inst|Add0~19_combout\ & (\ula_inst|Add0~24_combout\ & ((\ula_inst|Add0~14_combout\) # (!\ula_inst|Add0~9_combout\)))) # (!\ula_inst|Add0~19_combout\ & (!\ula_inst|Add0~9_combout\ & (\ula_inst|Add0~14_combout\ & 
-- !\ula_inst|Add0~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~9_combout\,
	datab => \ula_inst|Add0~14_combout\,
	datac => \ula_inst|Add0~19_combout\,
	datad => \ula_inst|Add0~24_combout\,
	combout => \display1_inst|Mux4~0_combout\);

-- Location: LCFF_X3_Y19_N23
\display1_inst|seg[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display1_inst|Mux4~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display1_inst|seg\(2));

-- Location: LCCOMB_X3_Y19_N16
\display1_inst|Mux3~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display1_inst|Mux3~0_combout\ = (\ula_inst|Add0~14_combout\ & ((\ula_inst|Add0~19_combout\ & (\ula_inst|Add0~9_combout\)) # (!\ula_inst|Add0~19_combout\ & (!\ula_inst|Add0~9_combout\ & \ula_inst|Add0~24_combout\)))) # (!\ula_inst|Add0~14_combout\ & 
-- (!\ula_inst|Add0~24_combout\ & (\ula_inst|Add0~19_combout\ $ (\ula_inst|Add0~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~19_combout\,
	datab => \ula_inst|Add0~9_combout\,
	datac => \ula_inst|Add0~14_combout\,
	datad => \ula_inst|Add0~24_combout\,
	combout => \display1_inst|Mux3~0_combout\);

-- Location: LCFF_X3_Y19_N17
\display1_inst|seg[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display1_inst|Mux3~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display1_inst|seg\(3));

-- Location: LCCOMB_X3_Y19_N26
\display1_inst|Mux2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display1_inst|Mux2~0_combout\ = (\ula_inst|Add0~14_combout\ & (((\ula_inst|Add0~9_combout\ & !\ula_inst|Add0~24_combout\)))) # (!\ula_inst|Add0~14_combout\ & ((\ula_inst|Add0~19_combout\ & ((!\ula_inst|Add0~24_combout\))) # (!\ula_inst|Add0~19_combout\ & 
-- (\ula_inst|Add0~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~19_combout\,
	datab => \ula_inst|Add0~9_combout\,
	datac => \ula_inst|Add0~14_combout\,
	datad => \ula_inst|Add0~24_combout\,
	combout => \display1_inst|Mux2~0_combout\);

-- Location: LCFF_X3_Y19_N27
\display1_inst|seg[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display1_inst|Mux2~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display1_inst|seg\(4));

-- Location: LCCOMB_X3_Y19_N12
\display1_inst|Mux1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display1_inst|Mux1~0_combout\ = (\ula_inst|Add0~9_combout\ & (\ula_inst|Add0~24_combout\ $ (((\ula_inst|Add0~14_combout\) # (!\ula_inst|Add0~19_combout\))))) # (!\ula_inst|Add0~9_combout\ & (\ula_inst|Add0~14_combout\ & (!\ula_inst|Add0~19_combout\ & 
-- !\ula_inst|Add0~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~9_combout\,
	datab => \ula_inst|Add0~14_combout\,
	datac => \ula_inst|Add0~19_combout\,
	datad => \ula_inst|Add0~24_combout\,
	combout => \display1_inst|Mux1~0_combout\);

-- Location: LCFF_X3_Y19_N13
\display1_inst|seg[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display1_inst|Mux1~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display1_inst|seg\(5));

-- Location: LCCOMB_X3_Y19_N6
\display1_inst|Mux0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display1_inst|Mux0~0_combout\ = (\ula_inst|Add0~9_combout\ & ((\ula_inst|Add0~24_combout\) # (\ula_inst|Add0~19_combout\ $ (\ula_inst|Add0~14_combout\)))) # (!\ula_inst|Add0~9_combout\ & ((\ula_inst|Add0~14_combout\) # (\ula_inst|Add0~19_combout\ $ 
-- (\ula_inst|Add0~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110101111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ula_inst|Add0~19_combout\,
	datab => \ula_inst|Add0~9_combout\,
	datac => \ula_inst|Add0~14_combout\,
	datad => \ula_inst|Add0~24_combout\,
	combout => \display1_inst|Mux0~0_combout\);

-- Location: LCFF_X3_Y19_N7
\display1_inst|seg[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display1_inst|Mux0~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display1_inst|seg\(6));

-- Location: LCCOMB_X2_Y19_N2
\mux_inst|Mux1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \mux_inst|Mux1~0_combout\ = (\rom_inst|memoria_ROM~16_combout\ & ((\rom_inst|memoria_ROM~13_combout\ & ((!\rom_inst|memoria_ROM~7_combout\))) # (!\rom_inst|memoria_ROM~13_combout\ & (!\pc_inst|reg_inst|sinal_out\(2) & \rom_inst|memoria_ROM~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~13_combout\,
	datad => \rom_inst|memoria_ROM~7_combout\,
	combout => \mux_inst|Mux1~0_combout\);

-- Location: LCCOMB_X1_Y19_N26
\display2_inst|Mux6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display2_inst|Mux6~0_combout\ = (!\mux_inst|Mux1~0_combout\ & ((\rom_inst|memoria_ROM~16_combout\ & (!\rom_inst|memoria_ROM~12_combout\ & !\rom_inst|memoria_ROM~7_combout\)) # (!\rom_inst|memoria_ROM~16_combout\ & (\rom_inst|memoria_ROM~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~16_combout\,
	datab => \rom_inst|memoria_ROM~12_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \mux_inst|Mux1~0_combout\,
	combout => \display2_inst|Mux6~0_combout\);

-- Location: LCCOMB_X1_Y19_N4
\display2_inst|seg[0]~feeder\ : cycloneii_lcell_comb
-- Equation(s):
-- \display2_inst|seg[0]~feeder_combout\ = \display2_inst|Mux6~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \display2_inst|Mux6~0_combout\,
	combout => \display2_inst|seg[0]~feeder_combout\);

-- Location: LCFF_X1_Y19_N5
\display2_inst|seg[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display2_inst|seg[0]~feeder_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display2_inst|seg\(0));

-- Location: LCCOMB_X1_Y19_N14
\display2_inst|Mux5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display2_inst|Mux5~0_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & (\rom_inst|memoria_ROM~12_combout\ & \mux_inst|Mux1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~12_combout\,
	datad => \mux_inst|Mux1~0_combout\,
	combout => \display2_inst|Mux5~0_combout\);

-- Location: LCFF_X1_Y19_N15
\display2_inst|seg[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display2_inst|Mux5~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display2_inst|seg\(1));

-- Location: LCCOMB_X1_Y19_N8
\display2_inst|Mux4~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display2_inst|Mux4~0_combout\ = (\mux_inst|Mux1~0_combout\ & ((\rom_inst|memoria_ROM~16_combout\ & ((\rom_inst|memoria_ROM~12_combout\) # (\rom_inst|memoria_ROM~7_combout\))) # (!\rom_inst|memoria_ROM~16_combout\ & (!\rom_inst|memoria_ROM~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~16_combout\,
	datab => \rom_inst|memoria_ROM~12_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \mux_inst|Mux1~0_combout\,
	combout => \display2_inst|Mux4~0_combout\);

-- Location: LCFF_X1_Y19_N9
\display2_inst|seg[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display2_inst|Mux4~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display2_inst|seg\(2));

-- Location: LCFF_X1_Y19_N27
\display2_inst|seg[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display2_inst|Mux6~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display2_inst|seg\(3));

-- Location: LCCOMB_X1_Y19_N28
\display2_inst|Mux2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display2_inst|Mux2~0_combout\ = (\rom_inst|memoria_ROM~16_combout\ & (!\rom_inst|memoria_ROM~12_combout\ & (!\rom_inst|memoria_ROM~7_combout\))) # (!\rom_inst|memoria_ROM~16_combout\ & (\rom_inst|memoria_ROM~12_combout\ & ((!\mux_inst|Mux1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001001000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~16_combout\,
	datab => \rom_inst|memoria_ROM~12_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \mux_inst|Mux1~0_combout\,
	combout => \display2_inst|Mux2~0_combout\);

-- Location: LCFF_X1_Y19_N29
\display2_inst|seg[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display2_inst|Mux2~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display2_inst|seg\(4));

-- Location: LCCOMB_X1_Y19_N18
\display2_inst|Mux1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display2_inst|Mux1~0_combout\ = (\rom_inst|memoria_ROM~16_combout\ & ((\mux_inst|Mux1~0_combout\) # ((!\rom_inst|memoria_ROM~12_combout\ & !\rom_inst|memoria_ROM~7_combout\)))) # (!\rom_inst|memoria_ROM~16_combout\ & (!\rom_inst|memoria_ROM~12_combout\ & 
-- ((\mux_inst|Mux1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~16_combout\,
	datab => \rom_inst|memoria_ROM~12_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \mux_inst|Mux1~0_combout\,
	combout => \display2_inst|Mux1~0_combout\);

-- Location: LCFF_X1_Y19_N19
\display2_inst|seg[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display2_inst|Mux1~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display2_inst|seg\(5));

-- Location: LCCOMB_X1_Y19_N20
\display2_inst|Mux0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display2_inst|Mux0~0_combout\ = (\mux_inst|Mux1~0_combout\) # ((!\rom_inst|memoria_ROM~16_combout\ & \rom_inst|memoria_ROM~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~12_combout\,
	datad => \mux_inst|Mux1~0_combout\,
	combout => \display2_inst|Mux0~0_combout\);

-- Location: LCFF_X1_Y19_N21
\display2_inst|seg[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display2_inst|Mux0~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display2_inst|seg\(6));

-- Location: LCCOMB_X1_Y19_N30
\display3_inst|Mux6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display3_inst|Mux6~0_combout\ = (!\rom_inst|memoria_ROM~10_combout\ & (\rom_inst|memoria_ROM~17_combout\ $ (\rom_inst|memoria_ROM~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~10_combout\,
	datac => \rom_inst|memoria_ROM~17_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \display3_inst|Mux6~0_combout\);

-- Location: LCFF_X1_Y19_N31
\display3_inst|seg[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display3_inst|Mux6~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display3_inst|seg\(0));

-- Location: LCCOMB_X1_Y21_N16
\display3_inst|Mux5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display3_inst|Mux5~0_combout\ = (\rom_inst|memoria_ROM~17_combout\ & (\rom_inst|memoria_ROM~16_combout\ $ (\rom_inst|memoria_ROM~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \display3_inst|Mux5~0_combout\);

-- Location: LCFF_X1_Y21_N17
\display3_inst|seg[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display3_inst|Mux5~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display3_inst|seg\(1));

-- Location: LCCOMB_X1_Y21_N26
\display3_inst|Mux4~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display3_inst|Mux4~0_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & (\rom_inst|memoria_ROM~10_combout\ & !\rom_inst|memoria_ROM~17_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \display3_inst|Mux4~0_combout\);

-- Location: LCFF_X1_Y21_N27
\display3_inst|seg[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display3_inst|Mux4~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display3_inst|seg\(2));

-- Location: LCCOMB_X1_Y21_N28
\display3_inst|Mux3~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display3_inst|Mux3~0_combout\ = (\rom_inst|memoria_ROM~16_combout\ & (\rom_inst|memoria_ROM~10_combout\ $ (!\rom_inst|memoria_ROM~17_combout\))) # (!\rom_inst|memoria_ROM~16_combout\ & (!\rom_inst|memoria_ROM~10_combout\ & 
-- \rom_inst|memoria_ROM~17_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \display3_inst|Mux3~0_combout\);

-- Location: LCFF_X1_Y21_N29
\display3_inst|seg[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display3_inst|Mux3~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display3_inst|seg\(3));

-- Location: LCCOMB_X1_Y21_N10
\display3_inst|Mux2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display3_inst|Mux2~0_combout\ = (\rom_inst|memoria_ROM~16_combout\) # ((!\rom_inst|memoria_ROM~10_combout\ & \rom_inst|memoria_ROM~17_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \display3_inst|Mux2~0_combout\);

-- Location: LCFF_X1_Y21_N11
\display3_inst|seg[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display3_inst|Mux2~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display3_inst|seg\(4));

-- Location: LCCOMB_X1_Y19_N24
\display3_inst|Mux1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display3_inst|Mux1~0_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((\rom_inst|memoria_ROM~16_combout\) # (!\rom_inst|memoria_ROM~17_combout\))) # (!\rom_inst|memoria_ROM~10_combout\ & (!\rom_inst|memoria_ROM~17_combout\ & 
-- \rom_inst|memoria_ROM~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~10_combout\,
	datac => \rom_inst|memoria_ROM~17_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \display3_inst|Mux1~0_combout\);

-- Location: LCFF_X1_Y19_N25
\display3_inst|seg[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display3_inst|Mux1~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display3_inst|seg\(5));

-- Location: LCCOMB_X1_Y21_N0
\display3_inst|Mux0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display3_inst|Mux0~0_combout\ = (\rom_inst|memoria_ROM~10_combout\ & ((!\rom_inst|memoria_ROM~17_combout\) # (!\rom_inst|memoria_ROM~16_combout\))) # (!\rom_inst|memoria_ROM~10_combout\ & ((\rom_inst|memoria_ROM~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rom_inst|memoria_ROM~16_combout\,
	datac => \rom_inst|memoria_ROM~10_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \display3_inst|Mux0~0_combout\);

-- Location: LCFF_X1_Y21_N1
\display3_inst|seg[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display3_inst|Mux0~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display3_inst|seg\(6));

-- Location: LCCOMB_X1_Y19_N10
\display4_inst|Mux6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display4_inst|Mux6~0_combout\ = (!\rom_inst|memoria_ROM~16_combout\ & (\rom_inst|memoria_ROM~17_combout\ $ (((\pc_inst|reg_inst|sinal_out\(2) & \rom_inst|memoria_ROM~7_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \display4_inst|Mux6~0_combout\);

-- Location: LCFF_X1_Y19_N11
\display4_inst|seg[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display4_inst|Mux6~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display4_inst|seg\(0));

-- Location: LCCOMB_X1_Y19_N16
\display4_inst|Mux5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display4_inst|Mux5~0_combout\ = (\pc_inst|reg_inst|sinal_out\(2) & (\rom_inst|memoria_ROM~7_combout\ & (\rom_inst|memoria_ROM~17_combout\ $ (\rom_inst|memoria_ROM~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \display4_inst|Mux5~0_combout\);

-- Location: LCFF_X1_Y19_N17
\display4_inst|seg[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display4_inst|Mux5~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display4_inst|seg\(1));

-- Location: LCCOMB_X1_Y19_N22
\display4_inst|Mux4~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display4_inst|Mux4~0_combout\ = (!\rom_inst|memoria_ROM~17_combout\ & (\rom_inst|memoria_ROM~16_combout\ & ((!\rom_inst|memoria_ROM~7_combout\) # (!\pc_inst|reg_inst|sinal_out\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \display4_inst|Mux4~0_combout\);

-- Location: LCFF_X1_Y19_N23
\display4_inst|seg[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display4_inst|Mux4~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display4_inst|seg\(2));

-- Location: LCCOMB_X1_Y19_N12
\display4_inst|Mux3~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display4_inst|Mux3~0_combout\ = (\rom_inst|memoria_ROM~17_combout\ & (\rom_inst|memoria_ROM~16_combout\ $ (((!\rom_inst|memoria_ROM~7_combout\) # (!\pc_inst|reg_inst|sinal_out\(2)))))) # (!\rom_inst|memoria_ROM~17_combout\ & 
-- (\pc_inst|reg_inst|sinal_out\(2) & (\rom_inst|memoria_ROM~7_combout\ & !\rom_inst|memoria_ROM~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \display4_inst|Mux3~0_combout\);

-- Location: LCFF_X1_Y19_N13
\display4_inst|seg[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display4_inst|Mux3~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display4_inst|seg\(3));

-- Location: LCCOMB_X1_Y19_N2
\display4_inst|Mux2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display4_inst|Mux2~0_combout\ = (\rom_inst|memoria_ROM~17_combout\) # ((\pc_inst|reg_inst|sinal_out\(2) & (\rom_inst|memoria_ROM~7_combout\ & !\rom_inst|memoria_ROM~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(2),
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \rom_inst|memoria_ROM~7_combout\,
	datad => \rom_inst|memoria_ROM~16_combout\,
	combout => \display4_inst|Mux2~0_combout\);

-- Location: LCFF_X1_Y19_N3
\display4_inst|seg[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display4_inst|Mux2~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display4_inst|seg\(4));

-- Location: LCCOMB_X9_Y19_N12
\rom_inst|memoria_ROM~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \rom_inst|memoria_ROM~8_combout\ = (!\pc_inst|reg_inst|sinal_out\(6) & !\pc_inst|reg_inst|sinal_out\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \pc_inst|reg_inst|sinal_out\(6),
	datad => \pc_inst|reg_inst|sinal_out\(7),
	combout => \rom_inst|memoria_ROM~8_combout\);

-- Location: LCCOMB_X1_Y19_N0
\display4_inst|Mux1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display4_inst|Mux1~0_combout\ = (\rom_inst|memoria_ROM~8_combout\ & ((\rom_inst|memoria_ROM~11_combout\ & ((\rom_inst|memoria_ROM~9_combout\) # (!\rom_inst|memoria_ROM~12_combout\))) # (!\rom_inst|memoria_ROM~11_combout\ & 
-- (!\rom_inst|memoria_ROM~12_combout\ & \rom_inst|memoria_ROM~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~11_combout\,
	datab => \rom_inst|memoria_ROM~12_combout\,
	datac => \rom_inst|memoria_ROM~9_combout\,
	datad => \rom_inst|memoria_ROM~8_combout\,
	combout => \display4_inst|Mux1~0_combout\);

-- Location: LCFF_X1_Y19_N1
\display4_inst|seg[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display4_inst|Mux1~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display4_inst|seg\(5));

-- Location: LCCOMB_X1_Y19_N6
\display4_inst|Mux0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \display4_inst|Mux0~0_combout\ = (\rom_inst|memoria_ROM~12_combout\ & (((!\rom_inst|memoria_ROM~9_combout\) # (!\rom_inst|memoria_ROM~17_combout\)))) # (!\rom_inst|memoria_ROM~12_combout\ & (\rom_inst|memoria_ROM~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~16_combout\,
	datab => \rom_inst|memoria_ROM~17_combout\,
	datac => \rom_inst|memoria_ROM~9_combout\,
	datad => \rom_inst|memoria_ROM~12_combout\,
	combout => \display4_inst|Mux0~0_combout\);

-- Location: LCFF_X1_Y19_N7
\display4_inst|seg[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \clk~clkctrl_outclk\,
	datain => \display4_inst|Mux0~0_combout\,
	aclr => \ALT_INV_reset~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \display4_inst|seg\(6));

-- Location: LCFF_X9_Y19_N13
\banco_de_registradores_inst|memoria_registradores~34\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~24_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~204_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~34_regout\);

-- Location: LCCOMB_X8_Y19_N0
\banco_de_registradores_inst|memoria_registradores~194\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~194_combout\ = (\rom_inst|memoria_ROM~16_combout\ & (\banco_de_registradores_inst|memoria_registradores~44_regout\ & ((!\rom_inst|memoria_ROM~17_combout\)))) # (!\rom_inst|memoria_ROM~16_combout\ & 
-- (((\banco_de_registradores_inst|memoria_registradores~34_regout\) # (\rom_inst|memoria_ROM~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~44_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~34_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~194_combout\);

-- Location: LCCOMB_X8_Y19_N14
\banco_de_registradores_inst|saidaB[3]~9\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[3]~9_combout\ = (\rom_inst|memoria_ROM~12_combout\ & ((\rom_inst|memoria_ROM~17_combout\ & (\banco_de_registradores_inst|memoria_registradores~49_regout\ & 
-- !\banco_de_registradores_inst|memoria_registradores~194_combout\)) # (!\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~194_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \banco_de_registradores_inst|memoria_registradores~49_regout\,
	datac => \rom_inst|memoria_ROM~12_combout\,
	datad => \banco_de_registradores_inst|memoria_registradores~194_combout\,
	combout => \banco_de_registradores_inst|saidaB[3]~9_combout\);

-- Location: LCFF_X8_Y19_N21
\banco_de_registradores_inst|memoria_registradores~29\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~24_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~206_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~29_regout\);

-- Location: LCFF_X4_Y19_N5
\banco_de_registradores_inst|memoria_registradores~14\ : cycloneii_lcell_ff
PORT MAP (
	clk => \controle_inst|sinal_out~clkctrl_outclk\,
	sdata => \ula_inst|Add0~24_combout\,
	sload => VCC,
	ena => \banco_de_registradores_inst|memoria_registradores~207_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \banco_de_registradores_inst|memoria_registradores~14_regout\);

-- Location: LCCOMB_X8_Y19_N4
\banco_de_registradores_inst|memoria_registradores~195\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|memoria_registradores~195_combout\ = (\rom_inst|memoria_ROM~16_combout\ & (\banco_de_registradores_inst|memoria_registradores~24_regout\ & ((!\rom_inst|memoria_ROM~17_combout\)))) # (!\rom_inst|memoria_ROM~16_combout\ & 
-- (((\banco_de_registradores_inst|memoria_registradores~14_regout\) # (\rom_inst|memoria_ROM~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \banco_de_registradores_inst|memoria_registradores~24_regout\,
	datab => \banco_de_registradores_inst|memoria_registradores~14_regout\,
	datac => \rom_inst|memoria_ROM~16_combout\,
	datad => \rom_inst|memoria_ROM~17_combout\,
	combout => \banco_de_registradores_inst|memoria_registradores~195_combout\);

-- Location: LCCOMB_X8_Y19_N22
\banco_de_registradores_inst|saidaB[3]~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[3]~10_combout\ = (\banco_de_registradores_inst|saidaB[0]~3_combout\ & ((\rom_inst|memoria_ROM~17_combout\ & (\banco_de_registradores_inst|memoria_registradores~29_regout\ & 
-- !\banco_de_registradores_inst|memoria_registradores~195_combout\)) # (!\rom_inst|memoria_ROM~17_combout\ & ((\banco_de_registradores_inst|memoria_registradores~195_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rom_inst|memoria_ROM~17_combout\,
	datab => \banco_de_registradores_inst|memoria_registradores~29_regout\,
	datac => \banco_de_registradores_inst|memoria_registradores~195_combout\,
	datad => \banco_de_registradores_inst|saidaB[0]~3_combout\,
	combout => \banco_de_registradores_inst|saidaB[3]~10_combout\);

-- Location: LCCOMB_X8_Y19_N16
\banco_de_registradores_inst|saidaB[3]~11\ : cycloneii_lcell_comb
-- Equation(s):
-- \banco_de_registradores_inst|saidaB[3]~11_combout\ = (\banco_de_registradores_inst|saidaB[3]~9_combout\) # (\banco_de_registradores_inst|saidaB[3]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \banco_de_registradores_inst|saidaB[3]~9_combout\,
	datad => \banco_de_registradores_inst|saidaB[3]~10_combout\,
	combout => \banco_de_registradores_inst|saidaB[3]~11_combout\);

-- Location: PIN_U22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\resultadoULA[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \ula_inst|Add0~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_resultadoULA(0));

-- Location: PIN_U21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\resultadoULA[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \ula_inst|Add0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_resultadoULA(1));

-- Location: PIN_V22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\resultadoULA[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \ula_inst|Add0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_resultadoULA(2));

-- Location: PIN_V21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\resultadoULA[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \ula_inst|Add0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_resultadoULA(3));

-- Location: PIN_R17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\sinalZero~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \ula_inst|Equal0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_sinalZero);

-- Location: PIN_A5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display1[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display1_inst|seg\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display1(0));

-- Location: PIN_D5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display1[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display1_inst|seg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display1(1));

-- Location: PIN_D6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display1[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display1_inst|seg\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display1(2));

-- Location: PIN_J4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display1[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display1_inst|seg\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display1(3));

-- Location: PIN_L8,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display1[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display1_inst|seg\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display1(4));

-- Location: PIN_F3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display1[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display1_inst|seg\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display1(5));

-- Location: PIN_D4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display1[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display1_inst|ALT_INV_seg\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display1(6));

-- Location: PIN_G5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display2[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display2_inst|seg\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display2(0));

-- Location: PIN_G6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display2[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display2_inst|seg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display2(1));

-- Location: PIN_C2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display2[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display2_inst|seg\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display2(2));

-- Location: PIN_C1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display2[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display2_inst|seg\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display2(3));

-- Location: PIN_E3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display2[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display2_inst|seg\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display2(4));

-- Location: PIN_E4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display2[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display2_inst|seg\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display2(5));

-- Location: PIN_D3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display2[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display2_inst|ALT_INV_seg\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display2(6));

-- Location: PIN_E1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display3[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display3_inst|seg\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display3(0));

-- Location: PIN_H6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display3[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display3_inst|seg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display3(1));

-- Location: PIN_H5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display3[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display3_inst|seg\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display3(2));

-- Location: PIN_H4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display3[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display3_inst|seg\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display3(3));

-- Location: PIN_G3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display3[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display3_inst|seg\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display3(4));

-- Location: PIN_D2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display3[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display3_inst|seg\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display3(5));

-- Location: PIN_D1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display3[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display3_inst|ALT_INV_seg\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display3(6));

-- Location: PIN_J2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display4[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display4_inst|seg\(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display4(0));

-- Location: PIN_J1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display4[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display4_inst|seg\(1),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display4(1));

-- Location: PIN_H2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display4[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display4_inst|seg\(2),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display4(2));

-- Location: PIN_H1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display4[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display4_inst|seg\(3),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display4(3));

-- Location: PIN_F2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display4[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display4_inst|seg\(4),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display4(4));

-- Location: PIN_F1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display4[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display4_inst|seg\(5),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display4(5));

-- Location: PIN_E2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\display4[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \display4_inst|ALT_INV_seg\(6),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_display4(6));

-- Location: PIN_F4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\A_valor[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \banco_de_registradores_inst|saidaA[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_A_valor(0));

-- Location: PIN_H3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\A_valor[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \banco_de_registradores_inst|saidaA[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_A_valor(1));

-- Location: PIN_B6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\A_valor[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \banco_de_registradores_inst|saidaA[2]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_A_valor(2));

-- Location: PIN_N2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\A_valor[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \banco_de_registradores_inst|saidaA[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_A_valor(3));

-- Location: PIN_M5,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\B_valor[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \banco_de_registradores_inst|saidaB[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_B_valor(0));

-- Location: PIN_A4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\B_valor[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \banco_de_registradores_inst|saidaB[1]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_B_valor(1));

-- Location: PIN_E7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\B_valor[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \banco_de_registradores_inst|saidaB[2]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_B_valor(2));

-- Location: PIN_G8,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\B_valor[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \banco_de_registradores_inst|saidaB[3]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_B_valor(3));
END structure;


