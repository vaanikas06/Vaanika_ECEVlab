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

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 15.0.2 Build 153 07/15/2015 SJ Web Edition"

-- DATE "11/19/2026 17:00:04"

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

ENTITY 	PC IS
    PORT (
	clk : IN std_logic;
	rst : IN std_logic;
	instruction_A : IN std_logic_vector(2 DOWNTO 0);
	RegWrite : IN std_logic;
	MemWrite : IN std_logic;
	beq_sw : IN std_logic_vector(3 DOWNTO 0);
	reg_probe_segments : BUFFER std_logic_vector(13 DOWNTO 0);
	data_probe_segments : BUFFER std_logic_vector(13 DOWNTO 0)
	);
END PC;

-- Design Ports Information
-- reg_probe_segments[0]	=>  Location: PIN_G18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[1]	=>  Location: PIN_F22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[2]	=>  Location: PIN_E17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[3]	=>  Location: PIN_L26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[4]	=>  Location: PIN_L25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[5]	=>  Location: PIN_J22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[6]	=>  Location: PIN_H22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[7]	=>  Location: PIN_M24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[8]	=>  Location: PIN_Y22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[9]	=>  Location: PIN_W21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[10]	=>  Location: PIN_W22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[11]	=>  Location: PIN_W25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[12]	=>  Location: PIN_U23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- reg_probe_segments[13]	=>  Location: PIN_U24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[0]	=>  Location: PIN_AA25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[1]	=>  Location: PIN_AA26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[2]	=>  Location: PIN_Y25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[3]	=>  Location: PIN_W26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[4]	=>  Location: PIN_Y26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[5]	=>  Location: PIN_W27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[6]	=>  Location: PIN_W28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[7]	=>  Location: PIN_V21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[8]	=>  Location: PIN_U21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[9]	=>  Location: PIN_AB20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[10]	=>  Location: PIN_AA21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[11]	=>  Location: PIN_AD24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[12]	=>  Location: PIN_AF23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- data_probe_segments[13]	=>  Location: PIN_Y19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- beq_sw[1]	=>  Location: PIN_AD26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- beq_sw[0]	=>  Location: PIN_AC26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- beq_sw[2]	=>  Location: PIN_AB26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- beq_sw[3]	=>  Location: PIN_AC25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- instruction_A[0]	=>  Location: PIN_AB28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- instruction_A[1]	=>  Location: PIN_AC28,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- instruction_A[2]	=>  Location: PIN_AC27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- clk	=>  Location: PIN_M23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- rst	=>  Location: PIN_Y23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- RegWrite	=>  Location: PIN_AD27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- MemWrite	=>  Location: PIN_AB27,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF PC IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_rst : std_logic;
SIGNAL ww_instruction_A : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_RegWrite : std_logic;
SIGNAL ww_MemWrite : std_logic;
SIGNAL ww_beq_sw : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_reg_probe_segments : std_logic_vector(13 DOWNTO 0);
SIGNAL ww_data_probe_segments : std_logic_vector(13 DOWNTO 0);
SIGNAL \reg_probe_segments[0]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[1]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[2]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[3]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[4]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[5]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[6]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[7]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[8]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[9]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[10]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[11]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[12]~output_o\ : std_logic;
SIGNAL \reg_probe_segments[13]~output_o\ : std_logic;
SIGNAL \data_probe_segments[0]~output_o\ : std_logic;
SIGNAL \data_probe_segments[1]~output_o\ : std_logic;
SIGNAL \data_probe_segments[2]~output_o\ : std_logic;
SIGNAL \data_probe_segments[3]~output_o\ : std_logic;
SIGNAL \data_probe_segments[4]~output_o\ : std_logic;
SIGNAL \data_probe_segments[5]~output_o\ : std_logic;
SIGNAL \data_probe_segments[6]~output_o\ : std_logic;
SIGNAL \data_probe_segments[7]~output_o\ : std_logic;
SIGNAL \data_probe_segments[8]~output_o\ : std_logic;
SIGNAL \data_probe_segments[9]~output_o\ : std_logic;
SIGNAL \data_probe_segments[10]~output_o\ : std_logic;
SIGNAL \data_probe_segments[11]~output_o\ : std_logic;
SIGNAL \data_probe_segments[12]~output_o\ : std_logic;
SIGNAL \data_probe_segments[13]~output_o\ : std_logic;
SIGNAL \beq_sw[0]~input_o\ : std_logic;
SIGNAL \beq_sw[1]~input_o\ : std_logic;
SIGNAL \beq_sw[3]~input_o\ : std_logic;
SIGNAL \beq_sw[2]~input_o\ : std_logic;
SIGNAL \im|Equal1~0_combout\ : std_logic;
SIGNAL \instruction_A[0]~input_o\ : std_logic;
SIGNAL \instruction_A[2]~input_o\ : std_logic;
SIGNAL \instruction_A[1]~input_o\ : std_logic;
SIGNAL \im|internal_addr~1_combout\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \cu|Decoder0~5_combout\ : std_logic;
SIGNAL \im|instruction~1_combout\ : std_logic;
SIGNAL \m_rd|WriteReg[1]~1_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][7]~feeder_combout\ : std_logic;
SIGNAL \rst~input_o\ : std_logic;
SIGNAL \RegWrite~input_o\ : std_logic;
SIGNAL \rf|rf_regs[2][7]~15_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][7]~q\ : std_logic;
SIGNAL \im|instruction[14]~3_combout\ : std_logic;
SIGNAL \rf|RD1[7]~5_combout\ : std_logic;
SIGNAL \cu|Decoder0~0_combout\ : std_logic;
SIGNAL \cu|Decoder0~1_combout\ : std_logic;
SIGNAL \cu|Decoder0~2_combout\ : std_logic;
SIGNAL \m_rd|WriteReg[1]~4_combout\ : std_logic;
SIGNAL \cu|ALUControl[2]~0_combout\ : std_logic;
SIGNAL \cu|Decoder0~3_combout\ : std_logic;
SIGNAL \m_rd|WriteReg[3]~3_combout\ : std_logic;
SIGNAL \im|instruction[17]~2_combout\ : std_logic;
SIGNAL \m_rd|WriteReg[1]~2_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][7]~12_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][7]~14_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][7]~q\ : std_logic;
SIGNAL \im|instruction~0_combout\ : std_logic;
SIGNAL \rf|Mux16~3_combout\ : std_logic;
SIGNAL \rf|Mux16~4_combout\ : std_logic;
SIGNAL \cu|Decoder0~4_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][7]~10_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][7]~q\ : std_logic;
SIGNAL \rf|Mux16~1_combout\ : std_logic;
SIGNAL \rf|RD2[7]~22_combout\ : std_logic;
SIGNAL \rf|RD2[0]~8_combout\ : std_logic;
SIGNAL \rf|RD2[7]~23_combout\ : std_logic;
SIGNAL \rf|RD2[7]~24_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~9_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][7]~11_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][6]~q\ : std_logic;
SIGNAL \rf|Mux17~0_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][6]~q\ : std_logic;
SIGNAL \rf|Mux17~3_combout\ : std_logic;
SIGNAL \rf|Mux17~4_combout\ : std_logic;
SIGNAL \rf|RD2[6]~25_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][6]~q\ : std_logic;
SIGNAL \rf|Mux17~1_combout\ : std_logic;
SIGNAL \rf|RD2[6]~26_combout\ : std_logic;
SIGNAL \rf|RD2[6]~27_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~10_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][5]~q\ : std_logic;
SIGNAL \rf|Mux18~3_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][5]~q\ : std_logic;
SIGNAL \rf|Mux18~1_combout\ : std_logic;
SIGNAL \rf|RD2[5]~28_combout\ : std_logic;
SIGNAL \rf|Mux18~4_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][5]~q\ : std_logic;
SIGNAL \rf|Mux18~0_combout\ : std_logic;
SIGNAL \rf|RD2[5]~29_combout\ : std_logic;
SIGNAL \rf|RD2[5]~30_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~11_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][4]~q\ : std_logic;
SIGNAL \rf|RD1[4]~4_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][3]~18_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][3]~q\ : std_logic;
SIGNAL \rf|Mux20~0_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][3]~q\ : std_logic;
SIGNAL \rf|Mux20~8_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][3]~19_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][3]~q\ : std_logic;
SIGNAL \rf|Mux20~1_combout\ : std_logic;
SIGNAL \rf|RD2[3]~9_combout\ : std_logic;
SIGNAL \rf|RD2[3]~10_combout\ : std_logic;
SIGNAL \rf|RD2[3]~11_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~4_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][2]~q\ : std_logic;
SIGNAL \rf|RD1[2]~1_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][1]~24_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][1]~q\ : std_logic;
SIGNAL \rf|RD1[1]~2_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~12_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][0]~q\ : std_logic;
SIGNAL \rf|RD1[0]~3_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[0]~1_cout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[1]~2_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[0]~0_combout\ : std_logic;
SIGNAL \rf|RD2[0]~31_combout\ : std_logic;
SIGNAL \dm|data_regs[10][0]~feeder_combout\ : std_logic;
SIGNAL \MemWrite~input_o\ : std_logic;
SIGNAL \dm|Decoder0~0_combout\ : std_logic;
SIGNAL \dm|Decoder0~24_combout\ : std_logic;
SIGNAL \dm|data_regs[10][0]~q\ : std_logic;
SIGNAL \dm|data_regs[11][0]~9_combout\ : std_logic;
SIGNAL \dm|Decoder0~18_combout\ : std_logic;
SIGNAL \dm|Decoder0~27_combout\ : std_logic;
SIGNAL \dm|data_regs[11][0]~q\ : std_logic;
SIGNAL \dm|data_regs[9][0]~8_combout\ : std_logic;
SIGNAL \dm|Decoder0~6_combout\ : std_logic;
SIGNAL \dm|Decoder0~25_combout\ : std_logic;
SIGNAL \dm|data_regs[9][0]~q\ : std_logic;
SIGNAL \dm|data_regs[8][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~12_combout\ : std_logic;
SIGNAL \dm|Decoder0~26_combout\ : std_logic;
SIGNAL \dm|data_regs[8][0]~q\ : std_logic;
SIGNAL \dm|Mux15~10_combout\ : std_logic;
SIGNAL \dm|Mux15~11_combout\ : std_logic;
SIGNAL \dm|data_regs[13][0]~14_combout\ : std_logic;
SIGNAL \dm|Decoder0~9_combout\ : std_logic;
SIGNAL \dm|Decoder0~36_combout\ : std_logic;
SIGNAL \dm|data_regs[13][0]~q\ : std_logic;
SIGNAL \dm|data_regs[15][0]~15_combout\ : std_logic;
SIGNAL \dm|Decoder0~20_combout\ : std_logic;
SIGNAL \dm|Decoder0~39_combout\ : std_logic;
SIGNAL \dm|data_regs[15][0]~q\ : std_logic;
SIGNAL \dm|Decoder0~15_combout\ : std_logic;
SIGNAL \dm|Decoder0~38_combout\ : std_logic;
SIGNAL \dm|data_regs[12][0]~q\ : std_logic;
SIGNAL \dm|data_regs[14][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~2_combout\ : std_logic;
SIGNAL \dm|Decoder0~37_combout\ : std_logic;
SIGNAL \dm|data_regs[14][0]~q\ : std_logic;
SIGNAL \dm|Mux15~17_combout\ : std_logic;
SIGNAL \dm|Mux15~18_combout\ : std_logic;
SIGNAL \dm|data_regs[3][0]~13_combout\ : std_logic;
SIGNAL \dm|Decoder0~35_combout\ : std_logic;
SIGNAL \dm|data_regs[3][0]~q\ : std_logic;
SIGNAL \dm|data_regs[2][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~32_combout\ : std_logic;
SIGNAL \dm|data_regs[2][0]~q\ : std_logic;
SIGNAL \dm|data_regs[1][0]~12_combout\ : std_logic;
SIGNAL \dm|Decoder0~33_combout\ : std_logic;
SIGNAL \dm|data_regs[1][0]~q\ : std_logic;
SIGNAL \dm|Decoder0~34_combout\ : std_logic;
SIGNAL \dm|data_regs[0][0]~q\ : std_logic;
SIGNAL \dm|Mux15~14_combout\ : std_logic;
SIGNAL \dm|Mux15~15_combout\ : std_logic;
SIGNAL \dm|data_regs[5][0]~10_combout\ : std_logic;
SIGNAL \dm|Decoder0~28_combout\ : std_logic;
SIGNAL \dm|data_regs[5][0]~q\ : std_logic;
SIGNAL \dm|data_regs[7][0]~11_combout\ : std_logic;
SIGNAL \dm|Decoder0~31_combout\ : std_logic;
SIGNAL \dm|data_regs[7][0]~q\ : std_logic;
SIGNAL \dm|data_regs[4][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~30_combout\ : std_logic;
SIGNAL \dm|data_regs[4][0]~q\ : std_logic;
SIGNAL \dm|data_regs[6][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~29_combout\ : std_logic;
SIGNAL \dm|data_regs[6][0]~q\ : std_logic;
SIGNAL \dm|Mux15~12_combout\ : std_logic;
SIGNAL \dm|Mux15~13_combout\ : std_logic;
SIGNAL \dm|Mux15~16_combout\ : std_logic;
SIGNAL \dm|Mux15~19_combout\ : std_logic;
SIGNAL \dm|Decoder0~5_combout\ : std_logic;
SIGNAL \dm|data_regs[30][0]~q\ : std_logic;
SIGNAL \dm|data_regs[26][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~1_combout\ : std_logic;
SIGNAL \dm|data_regs[26][0]~q\ : std_logic;
SIGNAL \dm|data_regs[18][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~4_combout\ : std_logic;
SIGNAL \dm|data_regs[18][0]~q\ : std_logic;
SIGNAL \dm|data_regs[22][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~3_combout\ : std_logic;
SIGNAL \dm|data_regs[22][0]~q\ : std_logic;
SIGNAL \dm|Mux15~0_combout\ : std_logic;
SIGNAL \dm|Mux15~1_combout\ : std_logic;
SIGNAL \dm|data_regs[27][0]~4_combout\ : std_logic;
SIGNAL \dm|Decoder0~19_combout\ : std_logic;
SIGNAL \dm|data_regs[27][0]~q\ : std_logic;
SIGNAL \dm|data_regs[31][0]~7_combout\ : std_logic;
SIGNAL \dm|Decoder0~23_combout\ : std_logic;
SIGNAL \dm|data_regs[31][0]~q\ : std_logic;
SIGNAL \dm|data_regs[19][0]~6_combout\ : std_logic;
SIGNAL \dm|Decoder0~22_combout\ : std_logic;
SIGNAL \dm|data_regs[19][0]~q\ : std_logic;
SIGNAL \dm|data_regs[23][0]~5_combout\ : std_logic;
SIGNAL \dm|Decoder0~21_combout\ : std_logic;
SIGNAL \dm|data_regs[23][0]~q\ : std_logic;
SIGNAL \dm|Mux15~7_combout\ : std_logic;
SIGNAL \dm|Mux15~8_combout\ : std_logic;
SIGNAL \dm|data_regs[17][0]~1_combout\ : std_logic;
SIGNAL \dm|Decoder0~8_combout\ : std_logic;
SIGNAL \dm|data_regs[17][0]~q\ : std_logic;
SIGNAL \dm|data_regs[25][0]~0_combout\ : std_logic;
SIGNAL \dm|Decoder0~7_combout\ : std_logic;
SIGNAL \dm|data_regs[25][0]~q\ : std_logic;
SIGNAL \dm|data_regs[21][0]~3_combout\ : std_logic;
SIGNAL \dm|Decoder0~11_combout\ : std_logic;
SIGNAL \dm|data_regs[21][0]~q\ : std_logic;
SIGNAL \dm|data_regs[29][0]~2_combout\ : std_logic;
SIGNAL \dm|Decoder0~10_combout\ : std_logic;
SIGNAL \dm|data_regs[29][0]~q\ : std_logic;
SIGNAL \dm|Mux15~2_combout\ : std_logic;
SIGNAL \dm|Mux15~3_combout\ : std_logic;
SIGNAL \dm|data_regs[24][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~13_combout\ : std_logic;
SIGNAL \dm|data_regs[24][0]~q\ : std_logic;
SIGNAL \dm|Decoder0~14_combout\ : std_logic;
SIGNAL \dm|data_regs[16][0]~q\ : std_logic;
SIGNAL \dm|data_regs[20][0]~feeder_combout\ : std_logic;
SIGNAL \dm|Decoder0~17_combout\ : std_logic;
SIGNAL \dm|data_regs[20][0]~q\ : std_logic;
SIGNAL \dm|Decoder0~16_combout\ : std_logic;
SIGNAL \dm|data_regs[28][0]~q\ : std_logic;
SIGNAL \dm|Mux15~4_combout\ : std_logic;
SIGNAL \dm|Mux15~5_combout\ : std_logic;
SIGNAL \dm|Mux15~6_combout\ : std_logic;
SIGNAL \dm|Mux15~9_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[0]~1_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][0]~q\ : std_logic;
SIGNAL \rf|Mux23~1_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][0]~q\ : std_logic;
SIGNAL \rf|RD2[0]~17_combout\ : std_logic;
SIGNAL \im|internal_addr~0_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][0]~17_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][0]~q\ : std_logic;
SIGNAL \rf|Mux23~4_combout\ : std_logic;
SIGNAL \rf|RD2[0]~18_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~7_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[1]~3\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[2]~4_combout\ : std_logic;
SIGNAL \dm|data_regs[10][1]~72_combout\ : std_logic;
SIGNAL \dm|data_regs[10][1]~q\ : std_logic;
SIGNAL \dm|data_regs[11][1]~73_combout\ : std_logic;
SIGNAL \dm|data_regs[11][1]~q\ : std_logic;
SIGNAL \dm|data_regs[8][1]~q\ : std_logic;
SIGNAL \dm|data_regs[9][1]~q\ : std_logic;
SIGNAL \dm|Mux14~10_combout\ : std_logic;
SIGNAL \dm|Mux14~11_combout\ : std_logic;
SIGNAL \dm|data_regs[14][1]~78_combout\ : std_logic;
SIGNAL \dm|data_regs[14][1]~q\ : std_logic;
SIGNAL \dm|data_regs[15][1]~79_combout\ : std_logic;
SIGNAL \dm|data_regs[15][1]~q\ : std_logic;
SIGNAL \dm|data_regs[12][1]~q\ : std_logic;
SIGNAL \dm|data_regs[13][1]~q\ : std_logic;
SIGNAL \dm|Mux14~17_combout\ : std_logic;
SIGNAL \dm|Mux14~18_combout\ : std_logic;
SIGNAL \dm|data_regs[3][1]~77_combout\ : std_logic;
SIGNAL \dm|data_regs[3][1]~q\ : std_logic;
SIGNAL \dm|data_regs[2][1]~76_combout\ : std_logic;
SIGNAL \dm|data_regs[2][1]~q\ : std_logic;
SIGNAL \dm|data_regs[1][1]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[1][1]~q\ : std_logic;
SIGNAL \dm|data_regs[0][1]~q\ : std_logic;
SIGNAL \dm|Mux14~14_combout\ : std_logic;
SIGNAL \dm|Mux14~15_combout\ : std_logic;
SIGNAL \dm|data_regs[6][1]~74_combout\ : std_logic;
SIGNAL \dm|data_regs[6][1]~q\ : std_logic;
SIGNAL \dm|data_regs[7][1]~75_combout\ : std_logic;
SIGNAL \dm|data_regs[7][1]~q\ : std_logic;
SIGNAL \dm|data_regs[5][1]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[5][1]~q\ : std_logic;
SIGNAL \dm|data_regs[4][1]~q\ : std_logic;
SIGNAL \dm|Mux14~12_combout\ : std_logic;
SIGNAL \dm|Mux14~13_combout\ : std_logic;
SIGNAL \dm|Mux14~16_combout\ : std_logic;
SIGNAL \dm|Mux14~19_combout\ : std_logic;
SIGNAL \dm|data_regs[27][1]~68_combout\ : std_logic;
SIGNAL \dm|data_regs[27][1]~q\ : std_logic;
SIGNAL \dm|data_regs[31][1]~71_combout\ : std_logic;
SIGNAL \dm|data_regs[31][1]~q\ : std_logic;
SIGNAL \dm|data_regs[19][1]~70_combout\ : std_logic;
SIGNAL \dm|data_regs[19][1]~q\ : std_logic;
SIGNAL \dm|data_regs[23][1]~69_combout\ : std_logic;
SIGNAL \dm|data_regs[23][1]~q\ : std_logic;
SIGNAL \dm|Mux14~7_combout\ : std_logic;
SIGNAL \dm|Mux14~8_combout\ : std_logic;
SIGNAL \dm|data_regs[25][1]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[25][1]~q\ : std_logic;
SIGNAL \dm|data_regs[17][1]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[17][1]~q\ : std_logic;
SIGNAL \dm|data_regs[21][1]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[21][1]~q\ : std_logic;
SIGNAL \dm|Mux14~0_combout\ : std_logic;
SIGNAL \dm|data_regs[29][1]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[29][1]~q\ : std_logic;
SIGNAL \dm|Mux14~1_combout\ : std_logic;
SIGNAL \dm|data_regs[30][1]~67_combout\ : std_logic;
SIGNAL \dm|data_regs[30][1]~q\ : std_logic;
SIGNAL \dm|data_regs[26][1]~64_combout\ : std_logic;
SIGNAL \dm|data_regs[26][1]~q\ : std_logic;
SIGNAL \dm|data_regs[22][1]~65_combout\ : std_logic;
SIGNAL \dm|data_regs[22][1]~q\ : std_logic;
SIGNAL \dm|data_regs[18][1]~66_combout\ : std_logic;
SIGNAL \dm|data_regs[18][1]~q\ : std_logic;
SIGNAL \dm|Mux14~2_combout\ : std_logic;
SIGNAL \dm|Mux14~3_combout\ : std_logic;
SIGNAL \dm|data_regs[24][1]~q\ : std_logic;
SIGNAL \dm|data_regs[28][1]~q\ : std_logic;
SIGNAL \dm|data_regs[20][1]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[20][1]~q\ : std_logic;
SIGNAL \dm|data_regs[16][1]~q\ : std_logic;
SIGNAL \dm|Mux14~4_combout\ : std_logic;
SIGNAL \dm|Mux14~5_combout\ : std_logic;
SIGNAL \dm|Mux14~6_combout\ : std_logic;
SIGNAL \dm|Mux14~9_combout\ : std_logic;
SIGNAL \dm|Mux14~20_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[1]~9_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][1]~21_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][1]~q\ : std_logic;
SIGNAL \rf|Mux22~1_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][1]~q\ : std_logic;
SIGNAL \rf|RD2[1]~32_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][1]~23_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][1]~q\ : std_logic;
SIGNAL \rf|Mux22~7_combout\ : std_logic;
SIGNAL \rf|RD2[1]~15_combout\ : std_logic;
SIGNAL \rf|RD2[1]~16_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~6_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[2]~5\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[3]~6_combout\ : std_logic;
SIGNAL \dm|data_regs[15][2]~63_combout\ : std_logic;
SIGNAL \dm|data_regs[15][2]~q\ : std_logic;
SIGNAL \dm|data_regs[13][2]~62_combout\ : std_logic;
SIGNAL \dm|data_regs[13][2]~q\ : std_logic;
SIGNAL \dm|data_regs[9][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[9][2]~q\ : std_logic;
SIGNAL \dm|data_regs[11][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[11][2]~q\ : std_logic;
SIGNAL \dm|Mux13~17_combout\ : std_logic;
SIGNAL \dm|Mux13~18_combout\ : std_logic;
SIGNAL \dm|data_regs[14][2]~57_combout\ : std_logic;
SIGNAL \dm|data_regs[14][2]~q\ : std_logic;
SIGNAL \dm|data_regs[12][2]~56_combout\ : std_logic;
SIGNAL \dm|data_regs[12][2]~q\ : std_logic;
SIGNAL \dm|data_regs[8][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[8][2]~q\ : std_logic;
SIGNAL \dm|data_regs[10][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[10][2]~q\ : std_logic;
SIGNAL \dm|Mux13~10_combout\ : std_logic;
SIGNAL \dm|Mux13~11_combout\ : std_logic;
SIGNAL \dm|data_regs[4][2]~60_combout\ : std_logic;
SIGNAL \dm|data_regs[4][2]~q\ : std_logic;
SIGNAL \dm|data_regs[0][2]~q\ : std_logic;
SIGNAL \dm|data_regs[6][2]~61_combout\ : std_logic;
SIGNAL \dm|data_regs[6][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[6][2]~q\ : std_logic;
SIGNAL \dm|data_regs[2][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[2][2]~q\ : std_logic;
SIGNAL \dm|Mux13~14_combout\ : std_logic;
SIGNAL \dm|Mux13~15_combout\ : std_logic;
SIGNAL \dm|data_regs[7][2]~59_combout\ : std_logic;
SIGNAL \dm|data_regs[7][2]~q\ : std_logic;
SIGNAL \dm|data_regs[5][2]~58_combout\ : std_logic;
SIGNAL \dm|data_regs[5][2]~q\ : std_logic;
SIGNAL \dm|data_regs[3][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[3][2]~q\ : std_logic;
SIGNAL \dm|data_regs[1][2]~q\ : std_logic;
SIGNAL \dm|Mux13~12_combout\ : std_logic;
SIGNAL \dm|Mux13~13_combout\ : std_logic;
SIGNAL \dm|Mux13~16_combout\ : std_logic;
SIGNAL \dm|Mux13~19_combout\ : std_logic;
SIGNAL \dm|data_regs[31][2]~55_combout\ : std_logic;
SIGNAL \dm|data_regs[31][2]~q\ : std_logic;
SIGNAL \dm|data_regs[27][2]~q\ : std_logic;
SIGNAL \dm|data_regs[26][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[26][2]~q\ : std_logic;
SIGNAL \dm|data_regs[30][2]~54_combout\ : std_logic;
SIGNAL \dm|data_regs[30][2]~q\ : std_logic;
SIGNAL \dm|Mux13~7_combout\ : std_logic;
SIGNAL \dm|Mux13~8_combout\ : std_logic;
SIGNAL \dm|data_regs[25][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[25][2]~q\ : std_logic;
SIGNAL \dm|data_regs[29][2]~49_combout\ : std_logic;
SIGNAL \dm|data_regs[29][2]~q\ : std_logic;
SIGNAL \dm|data_regs[28][2]~48_combout\ : std_logic;
SIGNAL \dm|data_regs[28][2]~q\ : std_logic;
SIGNAL \dm|data_regs[24][2]~q\ : std_logic;
SIGNAL \dm|Mux13~0_combout\ : std_logic;
SIGNAL \dm|Mux13~1_combout\ : std_logic;
SIGNAL \dm|data_regs[21][2]~53_combout\ : std_logic;
SIGNAL \dm|data_regs[21][2]~q\ : std_logic;
SIGNAL \dm|data_regs[17][2]~q\ : std_logic;
SIGNAL \dm|data_regs[16][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[16][2]~q\ : std_logic;
SIGNAL \dm|data_regs[20][2]~52_combout\ : std_logic;
SIGNAL \dm|data_regs[20][2]~q\ : std_logic;
SIGNAL \dm|Mux13~4_combout\ : std_logic;
SIGNAL \dm|Mux13~5_combout\ : std_logic;
SIGNAL \dm|data_regs[19][2]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[19][2]~q\ : std_logic;
SIGNAL \dm|data_regs[23][2]~51_combout\ : std_logic;
SIGNAL \dm|data_regs[23][2]~q\ : std_logic;
SIGNAL \dm|data_regs[22][2]~50_combout\ : std_logic;
SIGNAL \dm|data_regs[22][2]~q\ : std_logic;
SIGNAL \dm|data_regs[18][2]~q\ : std_logic;
SIGNAL \dm|Mux13~2_combout\ : std_logic;
SIGNAL \dm|Mux13~3_combout\ : std_logic;
SIGNAL \dm|Mux13~6_combout\ : std_logic;
SIGNAL \dm|Mux13~9_combout\ : std_logic;
SIGNAL \dm|Mux13~20_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[2]~8_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][2]~q\ : std_logic;
SIGNAL \rf|Mux21~0_combout\ : std_logic;
SIGNAL \rf|Mux21~4_combout\ : std_logic;
SIGNAL \rf|RD2[2]~12_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][2]~q\ : std_logic;
SIGNAL \rf|Mux21~1_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][2]~q\ : std_logic;
SIGNAL \rf|Mux21~3_combout\ : std_logic;
SIGNAL \rf|RD2[2]~13_combout\ : std_logic;
SIGNAL \rf|RD2[2]~14_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~5_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[3]~7\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[4]~8_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[3]~6_combout\ : std_logic;
SIGNAL \dm|data_regs[11][3]~44_combout\ : std_logic;
SIGNAL \dm|data_regs[11][3]~q\ : std_logic;
SIGNAL \dm|data_regs[15][3]~47_combout\ : std_logic;
SIGNAL \dm|data_regs[15][3]~q\ : std_logic;
SIGNAL \dm|data_regs[10][3]~46_combout\ : std_logic;
SIGNAL \dm|data_regs[10][3]~q\ : std_logic;
SIGNAL \dm|data_regs[14][3]~45_combout\ : std_logic;
SIGNAL \dm|data_regs[14][3]~q\ : std_logic;
SIGNAL \dm|Mux12~17_combout\ : std_logic;
SIGNAL \dm|Mux12~18_combout\ : std_logic;
SIGNAL \dm|data_regs[9][3]~40_combout\ : std_logic;
SIGNAL \dm|data_regs[9][3]~q\ : std_logic;
SIGNAL \dm|data_regs[13][3]~43_combout\ : std_logic;
SIGNAL \dm|data_regs[13][3]~q\ : std_logic;
SIGNAL \dm|data_regs[12][3]~41_combout\ : std_logic;
SIGNAL \dm|data_regs[12][3]~q\ : std_logic;
SIGNAL \dm|data_regs[8][3]~42_combout\ : std_logic;
SIGNAL \dm|data_regs[8][3]~q\ : std_logic;
SIGNAL \dm|Mux12~10_combout\ : std_logic;
SIGNAL \dm|Mux12~11_combout\ : std_logic;
SIGNAL \dm|data_regs[1][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[1][3]~q\ : std_logic;
SIGNAL \dm|data_regs[5][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[5][3]~q\ : std_logic;
SIGNAL \dm|data_regs[0][3]~q\ : std_logic;
SIGNAL \dm|data_regs[4][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[4][3]~q\ : std_logic;
SIGNAL \dm|Mux12~14_combout\ : std_logic;
SIGNAL \dm|Mux12~15_combout\ : std_logic;
SIGNAL \dm|data_regs[3][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[3][3]~q\ : std_logic;
SIGNAL \dm|data_regs[7][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[7][3]~q\ : std_logic;
SIGNAL \dm|data_regs[6][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[6][3]~q\ : std_logic;
SIGNAL \dm|data_regs[2][3]~q\ : std_logic;
SIGNAL \dm|Mux12~12_combout\ : std_logic;
SIGNAL \dm|Mux12~13_combout\ : std_logic;
SIGNAL \dm|Mux12~16_combout\ : std_logic;
SIGNAL \dm|Mux12~19_combout\ : std_logic;
SIGNAL \dm|data_regs[30][3]~36_combout\ : std_logic;
SIGNAL \dm|data_regs[30][3]~q\ : std_logic;
SIGNAL \dm|data_regs[31][3]~39_combout\ : std_logic;
SIGNAL \dm|data_regs[31][3]~q\ : std_logic;
SIGNAL \dm|data_regs[28][3]~38_combout\ : std_logic;
SIGNAL \dm|data_regs[28][3]~q\ : std_logic;
SIGNAL \dm|data_regs[29][3]~37_combout\ : std_logic;
SIGNAL \dm|data_regs[29][3]~q\ : std_logic;
SIGNAL \dm|Mux12~7_combout\ : std_logic;
SIGNAL \dm|Mux12~8_combout\ : std_logic;
SIGNAL \dm|data_regs[26][3]~32_combout\ : std_logic;
SIGNAL \dm|data_regs[26][3]~q\ : std_logic;
SIGNAL \dm|data_regs[27][3]~35_combout\ : std_logic;
SIGNAL \dm|data_regs[27][3]~q\ : std_logic;
SIGNAL \dm|data_regs[24][3]~34_combout\ : std_logic;
SIGNAL \dm|data_regs[24][3]~q\ : std_logic;
SIGNAL \dm|data_regs[25][3]~33_combout\ : std_logic;
SIGNAL \dm|data_regs[25][3]~q\ : std_logic;
SIGNAL \dm|Mux12~0_combout\ : std_logic;
SIGNAL \dm|Mux12~1_combout\ : std_logic;
SIGNAL \dm|data_regs[19][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[19][3]~q\ : std_logic;
SIGNAL \dm|data_regs[18][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[18][3]~q\ : std_logic;
SIGNAL \dm|data_regs[17][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[17][3]~q\ : std_logic;
SIGNAL \dm|data_regs[16][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[16][3]~q\ : std_logic;
SIGNAL \dm|Mux12~4_combout\ : std_logic;
SIGNAL \dm|Mux12~5_combout\ : std_logic;
SIGNAL \dm|data_regs[22][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[22][3]~q\ : std_logic;
SIGNAL \dm|data_regs[23][3]~q\ : std_logic;
SIGNAL \dm|data_regs[21][3]~q\ : std_logic;
SIGNAL \dm|data_regs[20][3]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[20][3]~q\ : std_logic;
SIGNAL \dm|Mux12~2_combout\ : std_logic;
SIGNAL \dm|Mux12~3_combout\ : std_logic;
SIGNAL \dm|Mux12~6_combout\ : std_logic;
SIGNAL \dm|Mux12~9_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[3]~7_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][3]~q\ : std_logic;
SIGNAL \rf|RD1[3]~0_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[4]~9\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[5]~10_combout\ : std_logic;
SIGNAL \dm|data_regs[29][4]~28_combout\ : std_logic;
SIGNAL \dm|data_regs[29][4]~q\ : std_logic;
SIGNAL \dm|data_regs[31][4]~31_combout\ : std_logic;
SIGNAL \dm|data_regs[31][4]~q\ : std_logic;
SIGNAL \dm|data_regs[27][4]~29_combout\ : std_logic;
SIGNAL \dm|data_regs[27][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[27][4]~q\ : std_logic;
SIGNAL \dm|data_regs[25][4]~30_combout\ : std_logic;
SIGNAL \dm|data_regs[25][4]~q\ : std_logic;
SIGNAL \dm|Mux11~7_combout\ : std_logic;
SIGNAL \dm|Mux11~8_combout\ : std_logic;
SIGNAL \dm|data_regs[30][4]~19_combout\ : std_logic;
SIGNAL \dm|data_regs[30][4]~q\ : std_logic;
SIGNAL \dm|data_regs[28][4]~16_combout\ : std_logic;
SIGNAL \dm|data_regs[28][4]~q\ : std_logic;
SIGNAL \dm|data_regs[24][4]~18_combout\ : std_logic;
SIGNAL \dm|data_regs[24][4]~q\ : std_logic;
SIGNAL \dm|data_regs[26][4]~17_combout\ : std_logic;
SIGNAL \dm|data_regs[26][4]~q\ : std_logic;
SIGNAL \dm|Mux11~0_combout\ : std_logic;
SIGNAL \dm|Mux11~1_combout\ : std_logic;
SIGNAL \dm|data_regs[22][4]~27_combout\ : std_logic;
SIGNAL \dm|data_regs[22][4]~q\ : std_logic;
SIGNAL \dm|data_regs[20][4]~24_combout\ : std_logic;
SIGNAL \dm|data_regs[20][4]~q\ : std_logic;
SIGNAL \dm|data_regs[16][4]~26_combout\ : std_logic;
SIGNAL \dm|data_regs[16][4]~q\ : std_logic;
SIGNAL \dm|data_regs[18][4]~25_combout\ : std_logic;
SIGNAL \dm|data_regs[18][4]~q\ : std_logic;
SIGNAL \dm|Mux11~4_combout\ : std_logic;
SIGNAL \dm|Mux11~5_combout\ : std_logic;
SIGNAL \dm|data_regs[21][4]~20_combout\ : std_logic;
SIGNAL \dm|data_regs[21][4]~q\ : std_logic;
SIGNAL \dm|data_regs[23][4]~23_combout\ : std_logic;
SIGNAL \dm|data_regs[23][4]~q\ : std_logic;
SIGNAL \dm|data_regs[19][4]~21_combout\ : std_logic;
SIGNAL \dm|data_regs[19][4]~q\ : std_logic;
SIGNAL \dm|data_regs[17][4]~22_combout\ : std_logic;
SIGNAL \dm|data_regs[17][4]~q\ : std_logic;
SIGNAL \dm|Mux11~2_combout\ : std_logic;
SIGNAL \dm|Mux11~3_combout\ : std_logic;
SIGNAL \dm|Mux11~6_combout\ : std_logic;
SIGNAL \dm|Mux11~9_combout\ : std_logic;
SIGNAL \dm|data_regs[11][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[11][4]~q\ : std_logic;
SIGNAL \dm|data_regs[10][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[10][4]~q\ : std_logic;
SIGNAL \dm|data_regs[9][4]~q\ : std_logic;
SIGNAL \dm|data_regs[8][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[8][4]~q\ : std_logic;
SIGNAL \dm|Mux11~10_combout\ : std_logic;
SIGNAL \dm|Mux11~11_combout\ : std_logic;
SIGNAL \dm|data_regs[15][4]~q\ : std_logic;
SIGNAL \dm|data_regs[14][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[14][4]~q\ : std_logic;
SIGNAL \dm|data_regs[13][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[13][4]~q\ : std_logic;
SIGNAL \dm|data_regs[12][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[12][4]~q\ : std_logic;
SIGNAL \dm|Mux11~17_combout\ : std_logic;
SIGNAL \dm|Mux11~18_combout\ : std_logic;
SIGNAL \dm|data_regs[3][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[3][4]~q\ : std_logic;
SIGNAL \dm|data_regs[2][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[2][4]~q\ : std_logic;
SIGNAL \dm|data_regs[0][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[0][4]~q\ : std_logic;
SIGNAL \dm|data_regs[1][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[1][4]~q\ : std_logic;
SIGNAL \dm|Mux11~14_combout\ : std_logic;
SIGNAL \dm|Mux11~15_combout\ : std_logic;
SIGNAL \dm|data_regs[6][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[6][4]~q\ : std_logic;
SIGNAL \dm|data_regs[7][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[7][4]~q\ : std_logic;
SIGNAL \dm|data_regs[5][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[5][4]~q\ : std_logic;
SIGNAL \dm|data_regs[4][4]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[4][4]~q\ : std_logic;
SIGNAL \dm|Mux11~12_combout\ : std_logic;
SIGNAL \dm|Mux11~13_combout\ : std_logic;
SIGNAL \dm|Mux11~16_combout\ : std_logic;
SIGNAL \dm|Mux11~19_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[4]~5_combout\ : std_logic;
SIGNAL \rf|rf_regs[3][4]~q\ : std_logic;
SIGNAL \rf|Mux19~3_combout\ : std_logic;
SIGNAL \rf|Mux19~4_combout\ : std_logic;
SIGNAL \rf|RD2[4]~19_combout\ : std_logic;
SIGNAL \rf|rf_regs[8][4]~q\ : std_logic;
SIGNAL \rf|Mux19~1_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][4]~q\ : std_logic;
SIGNAL \rf|Mux19~0_combout\ : std_logic;
SIGNAL \rf|RD2[4]~20_combout\ : std_logic;
SIGNAL \rf|RD2[4]~21_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|_~8_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[5]~11\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[6]~12_combout\ : std_logic;
SIGNAL \dm|data_regs[27][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[27][5]~q\ : std_logic;
SIGNAL \dm|data_regs[31][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[31][5]~q\ : std_logic;
SIGNAL \dm|data_regs[26][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[26][5]~q\ : std_logic;
SIGNAL \dm|data_regs[30][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[30][5]~q\ : std_logic;
SIGNAL \dm|Mux10~7_combout\ : std_logic;
SIGNAL \dm|Mux10~8_combout\ : std_logic;
SIGNAL \dm|data_regs[25][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[25][5]~q\ : std_logic;
SIGNAL \dm|data_regs[29][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[29][5]~q\ : std_logic;
SIGNAL \dm|data_regs[28][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[28][5]~q\ : std_logic;
SIGNAL \dm|data_regs[24][5]~q\ : std_logic;
SIGNAL \dm|Mux10~0_combout\ : std_logic;
SIGNAL \dm|Mux10~1_combout\ : std_logic;
SIGNAL \dm|data_regs[23][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[23][5]~q\ : std_logic;
SIGNAL \dm|data_regs[19][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[19][5]~q\ : std_logic;
SIGNAL \dm|data_regs[22][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[22][5]~q\ : std_logic;
SIGNAL \dm|data_regs[18][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[18][5]~q\ : std_logic;
SIGNAL \dm|Mux10~2_combout\ : std_logic;
SIGNAL \dm|Mux10~3_combout\ : std_logic;
SIGNAL \dm|data_regs[21][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[21][5]~q\ : std_logic;
SIGNAL \dm|data_regs[17][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[17][5]~q\ : std_logic;
SIGNAL \dm|data_regs[20][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[20][5]~q\ : std_logic;
SIGNAL \dm|data_regs[16][5]~q\ : std_logic;
SIGNAL \dm|Mux10~4_combout\ : std_logic;
SIGNAL \dm|Mux10~5_combout\ : std_logic;
SIGNAL \dm|Mux10~6_combout\ : std_logic;
SIGNAL \dm|Mux10~9_combout\ : std_logic;
SIGNAL \dm|data_regs[13][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[13][5]~q\ : std_logic;
SIGNAL \dm|data_regs[15][5]~q\ : std_logic;
SIGNAL \dm|data_regs[11][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[11][5]~q\ : std_logic;
SIGNAL \dm|data_regs[9][5]~q\ : std_logic;
SIGNAL \dm|Mux10~17_combout\ : std_logic;
SIGNAL \dm|Mux10~18_combout\ : std_logic;
SIGNAL \dm|data_regs[14][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[14][5]~q\ : std_logic;
SIGNAL \dm|data_regs[12][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[12][5]~q\ : std_logic;
SIGNAL \dm|data_regs[8][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[8][5]~q\ : std_logic;
SIGNAL \dm|data_regs[10][5]~q\ : std_logic;
SIGNAL \dm|Mux10~10_combout\ : std_logic;
SIGNAL \dm|Mux10~11_combout\ : std_logic;
SIGNAL \dm|data_regs[7][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[7][5]~q\ : std_logic;
SIGNAL \dm|data_regs[5][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[5][5]~q\ : std_logic;
SIGNAL \dm|data_regs[3][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[3][5]~q\ : std_logic;
SIGNAL \dm|data_regs[1][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[1][5]~q\ : std_logic;
SIGNAL \dm|Mux10~12_combout\ : std_logic;
SIGNAL \dm|Mux10~13_combout\ : std_logic;
SIGNAL \dm|data_regs[4][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[4][5]~q\ : std_logic;
SIGNAL \dm|data_regs[0][5]~q\ : std_logic;
SIGNAL \dm|data_regs[6][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[6][5]~q\ : std_logic;
SIGNAL \dm|data_regs[2][5]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[2][5]~q\ : std_logic;
SIGNAL \dm|Mux10~14_combout\ : std_logic;
SIGNAL \dm|Mux10~15_combout\ : std_logic;
SIGNAL \dm|Mux10~16_combout\ : std_logic;
SIGNAL \dm|Mux10~19_combout\ : std_logic;
SIGNAL \dm|Mux10~20_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[5]~4_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][5]~q\ : std_logic;
SIGNAL \rf|RD1[5]~7_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[6]~13\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[7]~14_combout\ : std_logic;
SIGNAL \dm|data_regs[26][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[26][6]~q\ : std_logic;
SIGNAL \dm|data_regs[27][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[27][6]~q\ : std_logic;
SIGNAL \dm|data_regs[24][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[24][6]~q\ : std_logic;
SIGNAL \dm|data_regs[25][6]~q\ : std_logic;
SIGNAL \dm|Mux9~0_combout\ : std_logic;
SIGNAL \dm|Mux9~1_combout\ : std_logic;
SIGNAL \dm|data_regs[31][6]~q\ : std_logic;
SIGNAL \dm|data_regs[30][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[30][6]~q\ : std_logic;
SIGNAL \dm|data_regs[29][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[29][6]~q\ : std_logic;
SIGNAL \dm|data_regs[28][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[28][6]~q\ : std_logic;
SIGNAL \dm|Mux9~7_combout\ : std_logic;
SIGNAL \dm|Mux9~8_combout\ : std_logic;
SIGNAL \dm|data_regs[19][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[19][6]~q\ : std_logic;
SIGNAL \dm|data_regs[18][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[18][6]~q\ : std_logic;
SIGNAL \dm|data_regs[16][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[16][6]~q\ : std_logic;
SIGNAL \dm|data_regs[17][6]~q\ : std_logic;
SIGNAL \dm|Mux9~4_combout\ : std_logic;
SIGNAL \dm|Mux9~5_combout\ : std_logic;
SIGNAL \dm|data_regs[22][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[22][6]~q\ : std_logic;
SIGNAL \dm|data_regs[23][6]~q\ : std_logic;
SIGNAL \dm|data_regs[20][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[20][6]~q\ : std_logic;
SIGNAL \dm|data_regs[21][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[21][6]~q\ : std_logic;
SIGNAL \dm|Mux9~2_combout\ : std_logic;
SIGNAL \dm|Mux9~3_combout\ : std_logic;
SIGNAL \dm|Mux9~6_combout\ : std_logic;
SIGNAL \dm|Mux9~9_combout\ : std_logic;
SIGNAL \dm|data_regs[12][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[12][6]~q\ : std_logic;
SIGNAL \dm|data_regs[13][6]~q\ : std_logic;
SIGNAL \dm|data_regs[8][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[8][6]~q\ : std_logic;
SIGNAL \dm|data_regs[9][6]~q\ : std_logic;
SIGNAL \dm|Mux9~10_combout\ : std_logic;
SIGNAL \dm|Mux9~11_combout\ : std_logic;
SIGNAL \dm|data_regs[15][6]~q\ : std_logic;
SIGNAL \dm|data_regs[11][6]~q\ : std_logic;
SIGNAL \dm|data_regs[14][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[14][6]~q\ : std_logic;
SIGNAL \dm|data_regs[10][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[10][6]~q\ : std_logic;
SIGNAL \dm|Mux9~17_combout\ : std_logic;
SIGNAL \dm|Mux9~18_combout\ : std_logic;
SIGNAL \dm|data_regs[1][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[1][6]~q\ : std_logic;
SIGNAL \dm|data_regs[5][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[5][6]~q\ : std_logic;
SIGNAL \dm|data_regs[0][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[0][6]~q\ : std_logic;
SIGNAL \dm|data_regs[4][6]~q\ : std_logic;
SIGNAL \dm|Mux9~14_combout\ : std_logic;
SIGNAL \dm|Mux9~15_combout\ : std_logic;
SIGNAL \dm|data_regs[3][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[3][6]~q\ : std_logic;
SIGNAL \dm|data_regs[7][6]~q\ : std_logic;
SIGNAL \dm|data_regs[6][6]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[6][6]~q\ : std_logic;
SIGNAL \dm|data_regs[2][6]~q\ : std_logic;
SIGNAL \dm|Mux9~12_combout\ : std_logic;
SIGNAL \dm|Mux9~13_combout\ : std_logic;
SIGNAL \dm|Mux9~16_combout\ : std_logic;
SIGNAL \dm|Mux9~19_combout\ : std_logic;
SIGNAL \dm|Mux9~20_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[6]~3_combout\ : std_logic;
SIGNAL \rf|rf_regs[2][6]~q\ : std_logic;
SIGNAL \rf|RD1[6]~6_combout\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[7]~15\ : std_logic;
SIGNAL \alu|Add0|auto_generated|result_int[8]~16_combout\ : std_logic;
SIGNAL \dm|data_regs[11][7]~q\ : std_logic;
SIGNAL \dm|data_regs[10][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[10][7]~q\ : std_logic;
SIGNAL \dm|data_regs[9][7]~q\ : std_logic;
SIGNAL \dm|data_regs[8][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[8][7]~q\ : std_logic;
SIGNAL \dm|Mux8~10_combout\ : std_logic;
SIGNAL \dm|Mux8~11_combout\ : std_logic;
SIGNAL \dm|data_regs[13][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[13][7]~q\ : std_logic;
SIGNAL \dm|data_regs[15][7]~q\ : std_logic;
SIGNAL \dm|data_regs[14][7]~q\ : std_logic;
SIGNAL \dm|data_regs[12][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[12][7]~q\ : std_logic;
SIGNAL \dm|Mux8~17_combout\ : std_logic;
SIGNAL \dm|Mux8~18_combout\ : std_logic;
SIGNAL \dm|data_regs[3][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[3][7]~q\ : std_logic;
SIGNAL \dm|data_regs[2][7]~q\ : std_logic;
SIGNAL \dm|data_regs[1][7]~q\ : std_logic;
SIGNAL \dm|data_regs[0][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[0][7]~q\ : std_logic;
SIGNAL \dm|Mux8~14_combout\ : std_logic;
SIGNAL \dm|Mux8~15_combout\ : std_logic;
SIGNAL \dm|data_regs[5][7]~q\ : std_logic;
SIGNAL \dm|data_regs[7][7]~q\ : std_logic;
SIGNAL \dm|data_regs[6][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[6][7]~q\ : std_logic;
SIGNAL \dm|data_regs[4][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[4][7]~q\ : std_logic;
SIGNAL \dm|Mux8~12_combout\ : std_logic;
SIGNAL \dm|Mux8~13_combout\ : std_logic;
SIGNAL \dm|Mux8~16_combout\ : std_logic;
SIGNAL \dm|Mux8~19_combout\ : std_logic;
SIGNAL \dm|data_regs[30][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[30][7]~q\ : std_logic;
SIGNAL \dm|data_regs[28][7]~q\ : std_logic;
SIGNAL \dm|data_regs[26][7]~q\ : std_logic;
SIGNAL \dm|data_regs[24][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[24][7]~q\ : std_logic;
SIGNAL \dm|Mux8~0_combout\ : std_logic;
SIGNAL \dm|Mux8~1_combout\ : std_logic;
SIGNAL \dm|data_regs[21][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[21][7]~q\ : std_logic;
SIGNAL \dm|data_regs[23][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[23][7]~q\ : std_logic;
SIGNAL \dm|data_regs[19][7]~q\ : std_logic;
SIGNAL \dm|data_regs[17][7]~q\ : std_logic;
SIGNAL \dm|Mux8~2_combout\ : std_logic;
SIGNAL \dm|Mux8~3_combout\ : std_logic;
SIGNAL \dm|data_regs[20][7]~q\ : std_logic;
SIGNAL \dm|data_regs[22][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[22][7]~q\ : std_logic;
SIGNAL \dm|data_regs[18][7]~q\ : std_logic;
SIGNAL \dm|data_regs[16][7]~q\ : std_logic;
SIGNAL \dm|Mux8~4_combout\ : std_logic;
SIGNAL \dm|Mux8~5_combout\ : std_logic;
SIGNAL \dm|Mux8~6_combout\ : std_logic;
SIGNAL \dm|data_regs[29][7]~q\ : std_logic;
SIGNAL \dm|data_regs[31][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[31][7]~q\ : std_logic;
SIGNAL \dm|data_regs[27][7]~q\ : std_logic;
SIGNAL \dm|data_regs[25][7]~feeder_combout\ : std_logic;
SIGNAL \dm|data_regs[25][7]~q\ : std_logic;
SIGNAL \dm|Mux8~7_combout\ : std_logic;
SIGNAL \dm|Mux8~8_combout\ : std_logic;
SIGNAL \dm|Mux8~9_combout\ : std_logic;
SIGNAL \dm|Mux8~20_combout\ : std_logic;
SIGNAL \m_mr|MemtoReg_out[7]~2_combout\ : std_logic;
SIGNAL \rf|rf_regs[10][7]~q\ : std_logic;
SIGNAL \rf|Mux16~0_combout\ : std_logic;
SIGNAL \m_rd|WriteReg[2]~0_combout\ : std_logic;
SIGNAL \rf|Mux16~2_combout\ : std_logic;
SIGNAL \rf|Mux16~5_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][7]~13_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][7]~q\ : std_logic;
SIGNAL \rf|Mux16~6_combout\ : std_logic;
SIGNAL \rf|Mux16~7_combout\ : std_logic;
SIGNAL \rf|Mux17~2_combout\ : std_logic;
SIGNAL \rf|Mux17~5_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][6]~q\ : std_logic;
SIGNAL \rf|Mux17~6_combout\ : std_logic;
SIGNAL \rf|Mux17~7_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][5]~q\ : std_logic;
SIGNAL \rf|Mux18~5_combout\ : std_logic;
SIGNAL \rf|Mux18~6_combout\ : std_logic;
SIGNAL \rf|Mux18~2_combout\ : std_logic;
SIGNAL \rf|Mux18~7_combout\ : std_logic;
SIGNAL \rf|Mux19~5_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][4]~q\ : std_logic;
SIGNAL \rf|Mux19~6_combout\ : std_logic;
SIGNAL \rf|Mux19~2_combout\ : std_logic;
SIGNAL \rf|Mux19~7_combout\ : std_logic;
SIGNAL \rf|Mux20~3_combout\ : std_logic;
SIGNAL \rf|Mux20~4_combout\ : std_logic;
SIGNAL \rf|Mux20~5_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][3]~q\ : std_logic;
SIGNAL \rf|Mux20~6_combout\ : std_logic;
SIGNAL \rf|Mux20~2_combout\ : std_logic;
SIGNAL \rf|Mux20~7_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~33_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~16_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~20_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][2]~20_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][2]~q\ : std_logic;
SIGNAL \rf|Mux21~5_combout\ : std_logic;
SIGNAL \rf|Mux21~6_combout\ : std_logic;
SIGNAL \rf|Mux21~2_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~22_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~21_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~28_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~26_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\ : std_logic;
SIGNAL \rf|Mux22~4_combout\ : std_logic;
SIGNAL \rf|Mux22~3_combout\ : std_logic;
SIGNAL \rf|Mux22~5_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][1]~22_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][1]~q\ : std_logic;
SIGNAL \rf|Mux22~6_combout\ : std_logic;
SIGNAL \rf|Mux22~0_combout\ : std_logic;
SIGNAL \rf|Mux22~2_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~31_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~30_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~32_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ : std_logic;
SIGNAL \rf|Mux23~0_combout\ : std_logic;
SIGNAL \rf|Mux23~2_combout\ : std_logic;
SIGNAL \rf|Mux23~3_combout\ : std_logic;
SIGNAL \rf|Mux23~5_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][0]~16_combout\ : std_logic;
SIGNAL \rf|rf_regs[7][0]~q\ : std_logic;
SIGNAL \rf|Mux23~6_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~39_combout\ : std_logic;
SIGNAL \d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~38_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\ : std_logic;
SIGNAL \rf|Mux23~7_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\ : std_logic;
SIGNAL \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ : std_logic;
SIGNAL \d_reg|o|WideOr6~0_combout\ : std_logic;
SIGNAL \d_reg|o|WideOr5~0_combout\ : std_logic;
SIGNAL \d_reg|o|WideOr4~0_combout\ : std_logic;
SIGNAL \d_reg|o|WideOr3~0_combout\ : std_logic;
SIGNAL \d_reg|o|WideOr2~0_combout\ : std_logic;
SIGNAL \d_reg|o|WideOr1~0_combout\ : std_logic;
SIGNAL \d_reg|o|WideOr0~0_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_reg|t|WideOr6~0_combout\ : std_logic;
SIGNAL \d_reg|t|WideOr5~0_combout\ : std_logic;
SIGNAL \d_reg|t|WideOr4~0_combout\ : std_logic;
SIGNAL \d_reg|t|WideOr3~0_combout\ : std_logic;
SIGNAL \d_reg|t|WideOr2~0_combout\ : std_logic;
SIGNAL \d_reg|t|WideOr1~0_combout\ : std_logic;
SIGNAL \d_reg|t|WideOr0~0_combout\ : std_logic;
SIGNAL \dm|Mux11~20_combout\ : std_logic;
SIGNAL \dm|Mux12~20_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[54]~39_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[54]~28_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~32_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[49]~45_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[49]~44_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~36_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~37_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[48]~51_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[48]~52_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~38_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[56]~47_combout\ : std_logic;
SIGNAL \d_data|Mod0|auto_generated|divider|divider|StageOut[56]~46_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\ : std_logic;
SIGNAL \dm|Mux15~20_combout\ : std_logic;
SIGNAL \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\ : std_logic;
SIGNAL \d_data|o|WideOr6~0_combout\ : std_logic;
SIGNAL \d_data|o|WideOr5~0_combout\ : std_logic;
SIGNAL \d_data|o|WideOr4~0_combout\ : std_logic;
SIGNAL \d_data|o|WideOr3~0_combout\ : std_logic;
SIGNAL \d_data|o|WideOr2~0_combout\ : std_logic;
SIGNAL \d_data|o|WideOr1~0_combout\ : std_logic;
SIGNAL \d_data|o|WideOr0~0_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\ : std_logic;
SIGNAL \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ : std_logic;
SIGNAL \d_data|t|WideOr6~0_combout\ : std_logic;
SIGNAL \d_data|t|WideOr5~0_combout\ : std_logic;
SIGNAL \d_data|t|WideOr4~0_combout\ : std_logic;
SIGNAL \d_data|t|WideOr3~0_combout\ : std_logic;
SIGNAL \d_data|t|WideOr2~0_combout\ : std_logic;
SIGNAL \d_data|t|WideOr1~0_combout\ : std_logic;
SIGNAL \d_data|t|WideOr0~0_combout\ : std_logic;
SIGNAL \d_data|t|ALT_INV_WideOr0~0_combout\ : std_logic;
SIGNAL \d_data|o|ALT_INV_WideOr0~0_combout\ : std_logic;
SIGNAL \d_reg|t|ALT_INV_WideOr0~0_combout\ : std_logic;
SIGNAL \d_reg|o|ALT_INV_WideOr0~0_combout\ : std_logic;

BEGIN

ww_clk <= clk;
ww_rst <= rst;
ww_instruction_A <= instruction_A;
ww_RegWrite <= RegWrite;
ww_MemWrite <= MemWrite;
ww_beq_sw <= beq_sw;
reg_probe_segments <= ww_reg_probe_segments;
data_probe_segments <= ww_data_probe_segments;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\d_data|t|ALT_INV_WideOr0~0_combout\ <= NOT \d_data|t|WideOr0~0_combout\;
\d_data|o|ALT_INV_WideOr0~0_combout\ <= NOT \d_data|o|WideOr0~0_combout\;
\d_reg|t|ALT_INV_WideOr0~0_combout\ <= NOT \d_reg|t|WideOr0~0_combout\;
\d_reg|o|ALT_INV_WideOr0~0_combout\ <= NOT \d_reg|o|WideOr0~0_combout\;

-- Location: IOOBUF_X69_Y73_N23
\reg_probe_segments[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|o|WideOr6~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[0]~output_o\);

-- Location: IOOBUF_X107_Y73_N23
\reg_probe_segments[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|o|WideOr5~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[1]~output_o\);

-- Location: IOOBUF_X67_Y73_N23
\reg_probe_segments[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|o|WideOr4~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[2]~output_o\);

-- Location: IOOBUF_X115_Y50_N2
\reg_probe_segments[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|o|WideOr3~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[3]~output_o\);

-- Location: IOOBUF_X115_Y54_N16
\reg_probe_segments[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|o|WideOr2~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[4]~output_o\);

-- Location: IOOBUF_X115_Y67_N16
\reg_probe_segments[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|o|WideOr1~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[5]~output_o\);

-- Location: IOOBUF_X115_Y69_N2
\reg_probe_segments[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|o|ALT_INV_WideOr0~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[6]~output_o\);

-- Location: IOOBUF_X115_Y41_N2
\reg_probe_segments[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|t|WideOr6~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[7]~output_o\);

-- Location: IOOBUF_X115_Y30_N9
\reg_probe_segments[8]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|t|WideOr5~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[8]~output_o\);

-- Location: IOOBUF_X115_Y25_N23
\reg_probe_segments[9]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|t|WideOr4~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[9]~output_o\);

-- Location: IOOBUF_X115_Y30_N2
\reg_probe_segments[10]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|t|WideOr3~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[10]~output_o\);

-- Location: IOOBUF_X115_Y20_N9
\reg_probe_segments[11]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|t|WideOr2~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[11]~output_o\);

-- Location: IOOBUF_X115_Y22_N2
\reg_probe_segments[12]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|t|WideOr1~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[12]~output_o\);

-- Location: IOOBUF_X115_Y28_N9
\reg_probe_segments[13]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_reg|t|ALT_INV_WideOr0~0_combout\,
	devoe => ww_devoe,
	o => \reg_probe_segments[13]~output_o\);

-- Location: IOOBUF_X115_Y17_N9
\data_probe_segments[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|o|WideOr6~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[0]~output_o\);

-- Location: IOOBUF_X115_Y16_N2
\data_probe_segments[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|o|WideOr5~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[1]~output_o\);

-- Location: IOOBUF_X115_Y19_N9
\data_probe_segments[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|o|WideOr4~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[2]~output_o\);

-- Location: IOOBUF_X115_Y19_N2
\data_probe_segments[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|o|WideOr3~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[3]~output_o\);

-- Location: IOOBUF_X115_Y18_N2
\data_probe_segments[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|o|WideOr2~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[4]~output_o\);

-- Location: IOOBUF_X115_Y20_N2
\data_probe_segments[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|o|WideOr1~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[5]~output_o\);

-- Location: IOOBUF_X115_Y21_N16
\data_probe_segments[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|o|ALT_INV_WideOr0~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[6]~output_o\);

-- Location: IOOBUF_X115_Y25_N16
\data_probe_segments[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|t|WideOr6~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[7]~output_o\);

-- Location: IOOBUF_X115_Y29_N2
\data_probe_segments[8]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|t|WideOr5~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[8]~output_o\);

-- Location: IOOBUF_X100_Y0_N2
\data_probe_segments[9]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|t|WideOr4~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[9]~output_o\);

-- Location: IOOBUF_X111_Y0_N2
\data_probe_segments[10]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|t|WideOr3~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[10]~output_o\);

-- Location: IOOBUF_X105_Y0_N23
\data_probe_segments[11]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|t|WideOr2~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[11]~output_o\);

-- Location: IOOBUF_X105_Y0_N9
\data_probe_segments[12]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|t|WideOr1~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[12]~output_o\);

-- Location: IOOBUF_X105_Y0_N2
\data_probe_segments[13]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \d_data|t|ALT_INV_WideOr0~0_combout\,
	devoe => ww_devoe,
	o => \data_probe_segments[13]~output_o\);

-- Location: IOIBUF_X115_Y11_N8
\beq_sw[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_beq_sw(0),
	o => \beq_sw[0]~input_o\);

-- Location: IOIBUF_X115_Y10_N1
\beq_sw[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_beq_sw(1),
	o => \beq_sw[1]~input_o\);

-- Location: IOIBUF_X115_Y4_N22
\beq_sw[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_beq_sw(3),
	o => \beq_sw[3]~input_o\);

-- Location: IOIBUF_X115_Y15_N1
\beq_sw[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_beq_sw(2),
	o => \beq_sw[2]~input_o\);

-- Location: LCCOMB_X114_Y11_N28
\im|Equal1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \im|Equal1~0_combout\ = (!\beq_sw[0]~input_o\ & (\beq_sw[1]~input_o\ & (!\beq_sw[3]~input_o\ & !\beq_sw[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \beq_sw[0]~input_o\,
	datab => \beq_sw[1]~input_o\,
	datac => \beq_sw[3]~input_o\,
	datad => \beq_sw[2]~input_o\,
	combout => \im|Equal1~0_combout\);

-- Location: IOIBUF_X115_Y17_N1
\instruction_A[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_instruction_A(0),
	o => \instruction_A[0]~input_o\);

-- Location: IOIBUF_X115_Y15_N8
\instruction_A[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_instruction_A(2),
	o => \instruction_A[2]~input_o\);

-- Location: IOIBUF_X115_Y14_N1
\instruction_A[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_instruction_A(1),
	o => \instruction_A[1]~input_o\);

-- Location: LCCOMB_X109_Y34_N4
\im|internal_addr~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \im|internal_addr~1_combout\ = (\instruction_A[0]~input_o\ & (\instruction_A[2]~input_o\ & !\instruction_A[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \instruction_A[2]~input_o\,
	datac => \instruction_A[1]~input_o\,
	combout => \im|internal_addr~1_combout\);

-- Location: IOIBUF_X115_Y40_N8
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: LCCOMB_X112_Y37_N28
\cu|Decoder0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \cu|Decoder0~5_combout\ = (!\instruction_A[2]~input_o\ & (\instruction_A[1]~input_o\ & \instruction_A[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[2]~input_o\,
	datab => \instruction_A[1]~input_o\,
	datad => \instruction_A[0]~input_o\,
	combout => \cu|Decoder0~5_combout\);

-- Location: LCCOMB_X108_Y35_N18
\im|instruction~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \im|instruction~1_combout\ = (\instruction_A[0]~input_o\ & (((\instruction_A[1]~input_o\) # (!\instruction_A[2]~input_o\)) # (!\im|Equal1~0_combout\))) # (!\instruction_A[0]~input_o\ & (((\instruction_A[2]~input_o\) # (!\instruction_A[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \im|Equal1~0_combout\,
	datac => \instruction_A[1]~input_o\,
	datad => \instruction_A[2]~input_o\,
	combout => \im|instruction~1_combout\);

-- Location: LCCOMB_X108_Y35_N10
\m_rd|WriteReg[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_rd|WriteReg[1]~1_combout\ = (\instruction_A[0]~input_o\ & (!\instruction_A[1]~input_o\ & ((\im|Equal1~0_combout\) # (!\instruction_A[2]~input_o\)))) # (!\instruction_A[0]~input_o\ & (((\instruction_A[1]~input_o\ & !\instruction_A[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \im|Equal1~0_combout\,
	datac => \instruction_A[1]~input_o\,
	datad => \instruction_A[2]~input_o\,
	combout => \m_rd|WriteReg[1]~1_combout\);

-- Location: LCCOMB_X109_Y37_N24
\rf|rf_regs[2][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[2][7]~feeder_combout\ = \m_mr|MemtoReg_out[7]~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \m_mr|MemtoReg_out[7]~2_combout\,
	combout => \rf|rf_regs[2][7]~feeder_combout\);

-- Location: IOIBUF_X115_Y14_N8
\rst~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst,
	o => \rst~input_o\);

-- Location: IOIBUF_X115_Y13_N8
\RegWrite~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_RegWrite,
	o => \RegWrite~input_o\);

-- Location: LCCOMB_X109_Y34_N20
\rf|rf_regs[2][7]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[2][7]~15_combout\ = (!\instruction_A[0]~input_o\ & (!\instruction_A[1]~input_o\ & (\RegWrite~input_o\ & \instruction_A[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \instruction_A[1]~input_o\,
	datac => \RegWrite~input_o\,
	datad => \instruction_A[2]~input_o\,
	combout => \rf|rf_regs[2][7]~15_combout\);

-- Location: FF_X109_Y37_N25
\rf|rf_regs[2][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[2][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[2][7]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[2][7]~q\);

-- Location: LCCOMB_X108_Y35_N28
\im|instruction[14]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \im|instruction[14]~3_combout\ = (!\instruction_A[2]~input_o\ & (!\instruction_A[1]~input_o\ & \instruction_A[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instruction_A[2]~input_o\,
	datac => \instruction_A[1]~input_o\,
	datad => \instruction_A[0]~input_o\,
	combout => \im|instruction[14]~3_combout\);

-- Location: LCCOMB_X109_Y36_N24
\rf|RD1[7]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD1[7]~5_combout\ = (\im|instruction~1_combout\ & (\m_rd|WriteReg[1]~1_combout\ & (\rf|rf_regs[2][7]~q\ & \im|instruction[14]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~1_combout\,
	datab => \m_rd|WriteReg[1]~1_combout\,
	datac => \rf|rf_regs[2][7]~q\,
	datad => \im|instruction[14]~3_combout\,
	combout => \rf|RD1[7]~5_combout\);

-- Location: LCCOMB_X108_Y35_N4
\cu|Decoder0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \cu|Decoder0~0_combout\ = (!\im|Equal1~0_combout\ & (!\instruction_A[2]~input_o\ & (\instruction_A[0]~input_o\ $ (\instruction_A[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \im|Equal1~0_combout\,
	datac => \instruction_A[1]~input_o\,
	datad => \instruction_A[2]~input_o\,
	combout => \cu|Decoder0~0_combout\);

-- Location: LCCOMB_X108_Y35_N22
\cu|Decoder0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \cu|Decoder0~1_combout\ = (\im|Equal1~0_combout\ & (!\instruction_A[2]~input_o\ & (\instruction_A[0]~input_o\ $ (\instruction_A[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \im|Equal1~0_combout\,
	datac => \instruction_A[1]~input_o\,
	datad => \instruction_A[2]~input_o\,
	combout => \cu|Decoder0~1_combout\);

-- Location: LCCOMB_X108_Y35_N24
\cu|Decoder0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \cu|Decoder0~2_combout\ = \instruction_A[2]~input_o\ $ (((!\instruction_A[1]~input_o\ & !\instruction_A[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instruction_A[2]~input_o\,
	datac => \instruction_A[1]~input_o\,
	datad => \instruction_A[0]~input_o\,
	combout => \cu|Decoder0~2_combout\);

-- Location: LCCOMB_X108_Y35_N2
\m_rd|WriteReg[1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_rd|WriteReg[1]~4_combout\ = (\m_rd|WriteReg[1]~1_combout\ & ((\cu|Decoder0~0_combout\) # ((\cu|Decoder0~1_combout\) # (\cu|Decoder0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~1_combout\,
	datab => \cu|Decoder0~0_combout\,
	datac => \cu|Decoder0~1_combout\,
	datad => \cu|Decoder0~2_combout\,
	combout => \m_rd|WriteReg[1]~4_combout\);

-- Location: LCCOMB_X108_Y35_N0
\cu|ALUControl[2]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \cu|ALUControl[2]~0_combout\ = (\m_rd|WriteReg[1]~4_combout\ & ((\instruction_A[2]~input_o\ & ((!\instruction_A[1]~input_o\))) # (!\instruction_A[2]~input_o\ & (!\instruction_A[0]~input_o\ & \instruction_A[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \instruction_A[2]~input_o\,
	datac => \instruction_A[1]~input_o\,
	datad => \m_rd|WriteReg[1]~4_combout\,
	combout => \cu|ALUControl[2]~0_combout\);

-- Location: LCCOMB_X109_Y35_N20
\cu|Decoder0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \cu|Decoder0~3_combout\ = (\cu|Decoder0~1_combout\) # ((\cu|Decoder0~0_combout\) # (\cu|Decoder0~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \cu|Decoder0~1_combout\,
	datac => \cu|Decoder0~0_combout\,
	datad => \cu|Decoder0~2_combout\,
	combout => \cu|Decoder0~3_combout\);

-- Location: LCCOMB_X109_Y34_N14
\m_rd|WriteReg[3]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_rd|WriteReg[3]~3_combout\ = (\instruction_A[0]~input_o\ & (!\instruction_A[2]~input_o\ & (\instruction_A[1]~input_o\ $ (\cu|Decoder0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \instruction_A[1]~input_o\,
	datac => \cu|Decoder0~3_combout\,
	datad => \instruction_A[2]~input_o\,
	combout => \m_rd|WriteReg[3]~3_combout\);

-- Location: LCCOMB_X108_Y35_N8
\im|instruction[17]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \im|instruction[17]~2_combout\ = (\instruction_A[0]~input_o\ & (!\instruction_A[1]~input_o\ & ((\im|Equal1~0_combout\) # (!\instruction_A[2]~input_o\)))) # (!\instruction_A[0]~input_o\ & ((\instruction_A[1]~input_o\ $ (\instruction_A[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \im|Equal1~0_combout\,
	datac => \instruction_A[1]~input_o\,
	datad => \instruction_A[2]~input_o\,
	combout => \im|instruction[17]~2_combout\);

-- Location: LCCOMB_X108_Y35_N14
\m_rd|WriteReg[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_rd|WriteReg[1]~2_combout\ = (\cu|Decoder0~3_combout\ & (\m_rd|WriteReg[1]~1_combout\)) # (!\cu|Decoder0~3_combout\ & ((\im|instruction[17]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~1_combout\,
	datab => \im|instruction[17]~2_combout\,
	datac => \cu|Decoder0~3_combout\,
	combout => \m_rd|WriteReg[1]~2_combout\);

-- Location: LCCOMB_X109_Y34_N0
\rf|rf_regs[7][7]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[7][7]~12_combout\ = (!\m_rd|WriteReg[3]~3_combout\ & (\m_rd|WriteReg[1]~2_combout\ & (\RegWrite~input_o\ & !\im|instruction~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[3]~3_combout\,
	datab => \m_rd|WriteReg[1]~2_combout\,
	datac => \RegWrite~input_o\,
	datad => \im|instruction~1_combout\,
	combout => \rf|rf_regs[7][7]~12_combout\);

-- Location: LCCOMB_X109_Y35_N2
\rf|rf_regs[3][7]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[3][7]~14_combout\ = (!\cu|Decoder0~1_combout\ & (!\cu|Decoder0~2_combout\ & (!\cu|Decoder0~0_combout\ & \rf|rf_regs[7][7]~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~1_combout\,
	datab => \cu|Decoder0~2_combout\,
	datac => \cu|Decoder0~0_combout\,
	datad => \rf|rf_regs[7][7]~12_combout\,
	combout => \rf|rf_regs[3][7]~14_combout\);

-- Location: FF_X110_Y35_N21
\rf|rf_regs[3][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[7]~2_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[3][7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[3][7]~q\);

-- Location: LCCOMB_X109_Y34_N16
\im|instruction~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \im|instruction~0_combout\ = (\instruction_A[0]~input_o\) # ((\instruction_A[2]~input_o\) # (!\instruction_A[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \instruction_A[2]~input_o\,
	datac => \instruction_A[1]~input_o\,
	combout => \im|instruction~0_combout\);

-- Location: LCCOMB_X110_Y35_N20
\rf|Mux16~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux16~3_combout\ = (\rf|rf_regs[3][7]~q\ & (((\im|Equal1~0_combout\ & \im|internal_addr~1_combout\)) # (!\im|instruction~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|internal_addr~1_combout\,
	datac => \rf|rf_regs[3][7]~q\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux16~3_combout\);

-- Location: LCCOMB_X109_Y34_N8
\rf|Mux16~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux16~4_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[2][7]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \im|Equal1~0_combout\,
	datad => \rf|rf_regs[2][7]~q\,
	combout => \rf|Mux16~4_combout\);

-- Location: LCCOMB_X108_Y35_N26
\cu|Decoder0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \cu|Decoder0~4_combout\ = (\instruction_A[2]~input_o\ & (!\instruction_A[1]~input_o\ & !\instruction_A[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \instruction_A[2]~input_o\,
	datac => \instruction_A[1]~input_o\,
	datad => \instruction_A[0]~input_o\,
	combout => \cu|Decoder0~4_combout\);

-- Location: LCCOMB_X108_Y35_N30
\rf|rf_regs[8][7]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[8][7]~10_combout\ = (!\cu|Decoder0~1_combout\ & (\cu|Decoder0~5_combout\ & (!\cu|Decoder0~0_combout\ & \RegWrite~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~1_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \cu|Decoder0~0_combout\,
	datad => \RegWrite~input_o\,
	combout => \rf|rf_regs[8][7]~10_combout\);

-- Location: FF_X109_Y34_N29
\rf|rf_regs[8][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[7]~2_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[8][7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[8][7]~q\);

-- Location: LCCOMB_X109_Y34_N28
\rf|Mux16~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux16~1_combout\ = (\rf|rf_regs[8][7]~q\ & (\im|instruction~0_combout\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|Equal1~0_combout\,
	datac => \rf|rf_regs[8][7]~q\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux16~1_combout\);

-- Location: LCCOMB_X111_Y33_N8
\rf|RD2[7]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[7]~22_combout\ = (\cu|Decoder0~5_combout\ & ((\cu|Decoder0~4_combout\) # ((\m_rd|WriteReg[1]~1_combout\) # (\rf|Mux16~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~4_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \m_rd|WriteReg[1]~1_combout\,
	datad => \rf|Mux16~1_combout\,
	combout => \rf|RD2[7]~22_combout\);

-- Location: LCCOMB_X112_Y37_N22
\rf|RD2[0]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[0]~8_combout\ = (\instruction_A[2]~input_o\ & (!\instruction_A[1]~input_o\ & ((\im|Equal1~0_combout\) # (!\instruction_A[0]~input_o\)))) # (!\instruction_A[2]~input_o\ & ((\instruction_A[1]~input_o\) # ((\instruction_A[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[2]~input_o\,
	datab => \instruction_A[1]~input_o\,
	datac => \im|Equal1~0_combout\,
	datad => \instruction_A[0]~input_o\,
	combout => \rf|RD2[0]~8_combout\);

-- Location: LCCOMB_X111_Y33_N18
\rf|RD2[7]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[7]~23_combout\ = (\rf|RD2[0]~8_combout\ & ((\rf|RD2[7]~22_combout\ & ((\rf|Mux16~0_combout\) # (!\im|instruction[17]~2_combout\))) # (!\rf|RD2[7]~22_combout\ & ((\im|instruction[17]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|RD2[0]~8_combout\,
	datab => \rf|Mux16~0_combout\,
	datac => \rf|RD2[7]~22_combout\,
	datad => \im|instruction[17]~2_combout\,
	combout => \rf|RD2[7]~23_combout\);

-- Location: LCCOMB_X111_Y33_N22
\rf|RD2[7]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[7]~24_combout\ = (\rf|RD2[7]~23_combout\ & ((\rf|Mux16~3_combout\) # ((\rf|Mux16~4_combout\) # (\rf|RD2[7]~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux16~3_combout\,
	datab => \rf|Mux16~4_combout\,
	datac => \rf|RD2[7]~22_combout\,
	datad => \rf|RD2[7]~23_combout\,
	combout => \rf|RD2[7]~24_combout\);

-- Location: LCCOMB_X112_Y36_N16
\alu|Add0|auto_generated|_~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~9_combout\ = \cu|ALUControl[2]~0_combout\ $ (((!\cu|Decoder0~5_combout\ & (\rf|RD2[7]~24_combout\ & !\cu|Decoder0~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|ALUControl[2]~0_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \rf|RD2[7]~24_combout\,
	datad => \cu|Decoder0~4_combout\,
	combout => \alu|Add0|auto_generated|_~9_combout\);

-- Location: LCCOMB_X108_Y35_N20
\rf|rf_regs[10][7]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[10][7]~11_combout\ = (\RegWrite~input_o\ & (\im|instruction[14]~3_combout\ & ((\cu|Decoder0~0_combout\) # (\cu|Decoder0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \RegWrite~input_o\,
	datab => \cu|Decoder0~0_combout\,
	datac => \cu|Decoder0~1_combout\,
	datad => \im|instruction[14]~3_combout\,
	combout => \rf|rf_regs[10][7]~11_combout\);

-- Location: FF_X110_Y36_N29
\rf|rf_regs[10][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[6]~3_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[10][7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[10][6]~q\);

-- Location: LCCOMB_X110_Y36_N28
\rf|Mux17~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux17~0_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[10][6]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[10][6]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux17~0_combout\);

-- Location: FF_X110_Y35_N31
\rf|rf_regs[3][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[6]~3_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[3][7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[3][6]~q\);

-- Location: LCCOMB_X110_Y35_N30
\rf|Mux17~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux17~3_combout\ = (\rf|rf_regs[3][6]~q\ & (((\im|Equal1~0_combout\ & \im|internal_addr~1_combout\)) # (!\im|instruction~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|internal_addr~1_combout\,
	datac => \rf|rf_regs[3][6]~q\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux17~3_combout\);

-- Location: LCCOMB_X111_Y34_N12
\rf|Mux17~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux17~4_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[2][6]~q\ & ((!\im|internal_addr~1_combout\) # (!\im|Equal1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|instruction~0_combout\,
	datac => \im|internal_addr~1_combout\,
	datad => \rf|rf_regs[2][6]~q\,
	combout => \rf|Mux17~4_combout\);

-- Location: LCCOMB_X111_Y34_N30
\rf|RD2[6]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[6]~25_combout\ = (\im|instruction[17]~2_combout\ & ((\cu|Decoder0~5_combout\) # ((\rf|Mux17~3_combout\) # (\rf|Mux17~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction[17]~2_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \rf|Mux17~3_combout\,
	datad => \rf|Mux17~4_combout\,
	combout => \rf|RD2[6]~25_combout\);

-- Location: FF_X111_Y34_N11
\rf|rf_regs[8][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[6]~3_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[8][7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[8][6]~q\);

-- Location: LCCOMB_X111_Y34_N10
\rf|Mux17~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux17~1_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[8][6]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[8][6]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux17~1_combout\);

-- Location: LCCOMB_X111_Y34_N8
\rf|RD2[6]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[6]~26_combout\ = (\cu|Decoder0~5_combout\ & ((\rf|RD2[6]~25_combout\ & (\rf|Mux17~0_combout\)) # (!\rf|RD2[6]~25_combout\ & ((\rf|Mux17~1_combout\))))) # (!\cu|Decoder0~5_combout\ & (((\rf|RD2[6]~25_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux17~0_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \rf|RD2[6]~25_combout\,
	datad => \rf|Mux17~1_combout\,
	combout => \rf|RD2[6]~26_combout\);

-- Location: LCCOMB_X111_Y33_N20
\rf|RD2[6]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[6]~27_combout\ = (\rf|RD2[0]~8_combout\ & \rf|RD2[6]~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rf|RD2[0]~8_combout\,
	datad => \rf|RD2[6]~26_combout\,
	combout => \rf|RD2[6]~27_combout\);

-- Location: LCCOMB_X111_Y36_N2
\alu|Add0|auto_generated|_~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~10_combout\ = \cu|ALUControl[2]~0_combout\ $ (((!\cu|Decoder0~4_combout\ & (!\cu|Decoder0~5_combout\ & \rf|RD2[6]~27_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|ALUControl[2]~0_combout\,
	datab => \cu|Decoder0~4_combout\,
	datac => \cu|Decoder0~5_combout\,
	datad => \rf|RD2[6]~27_combout\,
	combout => \alu|Add0|auto_generated|_~10_combout\);

-- Location: FF_X110_Y35_N25
\rf|rf_regs[3][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[5]~4_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[3][7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[3][5]~q\);

-- Location: LCCOMB_X110_Y35_N24
\rf|Mux18~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux18~3_combout\ = (\rf|rf_regs[3][5]~q\ & (((\im|Equal1~0_combout\ & \im|internal_addr~1_combout\)) # (!\im|instruction~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|internal_addr~1_combout\,
	datac => \rf|rf_regs[3][5]~q\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux18~3_combout\);

-- Location: FF_X111_Y34_N29
\rf|rf_regs[8][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[5]~4_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[8][7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[8][5]~q\);

-- Location: LCCOMB_X111_Y34_N28
\rf|Mux18~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux18~1_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[8][5]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[8][5]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux18~1_combout\);

-- Location: LCCOMB_X111_Y33_N0
\rf|RD2[5]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[5]~28_combout\ = (\cu|Decoder0~5_combout\ & ((\cu|Decoder0~4_combout\) # ((\m_rd|WriteReg[1]~1_combout\) # (\rf|Mux18~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~4_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \m_rd|WriteReg[1]~1_combout\,
	datad => \rf|Mux18~1_combout\,
	combout => \rf|RD2[5]~28_combout\);

-- Location: LCCOMB_X110_Y34_N8
\rf|Mux18~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux18~4_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[2][5]~q\ & ((!\im|internal_addr~1_combout\) # (!\im|Equal1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|instruction~0_combout\,
	datac => \im|internal_addr~1_combout\,
	datad => \rf|rf_regs[2][5]~q\,
	combout => \rf|Mux18~4_combout\);

-- Location: FF_X110_Y36_N7
\rf|rf_regs[10][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[5]~4_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[10][7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[10][5]~q\);

-- Location: LCCOMB_X110_Y36_N6
\rf|Mux18~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux18~0_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[10][5]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[10][5]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux18~0_combout\);

-- Location: LCCOMB_X111_Y33_N2
\rf|RD2[5]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[5]~29_combout\ = (\rf|RD2[0]~8_combout\ & ((\im|instruction[17]~2_combout\ & ((\rf|Mux18~0_combout\) # (!\rf|RD2[5]~28_combout\))) # (!\im|instruction[17]~2_combout\ & ((\rf|RD2[5]~28_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction[17]~2_combout\,
	datab => \rf|RD2[0]~8_combout\,
	datac => \rf|Mux18~0_combout\,
	datad => \rf|RD2[5]~28_combout\,
	combout => \rf|RD2[5]~29_combout\);

-- Location: LCCOMB_X111_Y33_N14
\rf|RD2[5]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[5]~30_combout\ = (\rf|RD2[5]~29_combout\ & ((\rf|Mux18~3_combout\) # ((\rf|RD2[5]~28_combout\) # (\rf|Mux18~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux18~3_combout\,
	datab => \rf|RD2[5]~28_combout\,
	datac => \rf|Mux18~4_combout\,
	datad => \rf|RD2[5]~29_combout\,
	combout => \rf|RD2[5]~30_combout\);

-- Location: LCCOMB_X112_Y36_N22
\alu|Add0|auto_generated|_~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~11_combout\ = \cu|ALUControl[2]~0_combout\ $ (((!\cu|Decoder0~5_combout\ & (!\cu|Decoder0~4_combout\ & \rf|RD2[5]~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|ALUControl[2]~0_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \cu|Decoder0~4_combout\,
	datad => \rf|RD2[5]~30_combout\,
	combout => \alu|Add0|auto_generated|_~11_combout\);

-- Location: FF_X111_Y35_N27
\rf|rf_regs[2][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \m_mr|MemtoReg_out[4]~5_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[2][7]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[2][4]~q\);

-- Location: LCCOMB_X110_Y36_N24
\rf|RD1[4]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD1[4]~4_combout\ = (\im|instruction~1_combout\ & (\im|instruction[14]~3_combout\ & (\m_rd|WriteReg[1]~1_combout\ & \rf|rf_regs[2][4]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~1_combout\,
	datab => \im|instruction[14]~3_combout\,
	datac => \m_rd|WriteReg[1]~1_combout\,
	datad => \rf|rf_regs[2][4]~q\,
	combout => \rf|RD1[4]~4_combout\);

-- Location: LCCOMB_X109_Y35_N12
\rf|rf_regs[10][3]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[10][3]~18_combout\ = !\m_mr|MemtoReg_out[3]~7_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \m_mr|MemtoReg_out[3]~7_combout\,
	combout => \rf|rf_regs[10][3]~18_combout\);

-- Location: FF_X109_Y35_N13
\rf|rf_regs[10][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[10][3]~18_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[10][7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[10][3]~q\);

-- Location: LCCOMB_X110_Y35_N12
\rf|Mux20~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~0_combout\ = (((\im|internal_addr~1_combout\ & \im|Equal1~0_combout\)) # (!\rf|rf_regs[10][3]~q\)) # (!\im|instruction~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~0_combout\,
	datab => \im|internal_addr~1_combout\,
	datac => \im|Equal1~0_combout\,
	datad => \rf|rf_regs[10][3]~q\,
	combout => \rf|Mux20~0_combout\);

-- Location: FF_X110_Y35_N17
\rf|rf_regs[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[3]~7_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[3][7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[3][3]~q\);

-- Location: LCCOMB_X110_Y35_N8
\rf|Mux20~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~8_combout\ = (\im|instruction~1_combout\ & ((\rf|rf_regs[2][3]~q\))) # (!\im|instruction~1_combout\ & (\rf|rf_regs[3][3]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~1_combout\,
	datab => \rf|rf_regs[3][3]~q\,
	datad => \rf|rf_regs[2][3]~q\,
	combout => \rf|Mux20~8_combout\);

-- Location: LCCOMB_X111_Y34_N2
\rf|rf_regs[8][3]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[8][3]~19_combout\ = !\m_mr|MemtoReg_out[3]~7_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \m_mr|MemtoReg_out[3]~7_combout\,
	combout => \rf|rf_regs[8][3]~19_combout\);

-- Location: FF_X111_Y34_N3
\rf|rf_regs[8][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[8][3]~19_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[8][7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[8][3]~q\);

-- Location: LCCOMB_X111_Y34_N0
\rf|Mux20~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~1_combout\ = (((\im|Equal1~0_combout\ & \im|internal_addr~1_combout\)) # (!\rf|rf_regs[8][3]~q\)) # (!\im|instruction~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|instruction~0_combout\,
	datac => \im|internal_addr~1_combout\,
	datad => \rf|rf_regs[8][3]~q\,
	combout => \rf|Mux20~1_combout\);

-- Location: LCCOMB_X110_Y35_N18
\rf|RD2[3]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[3]~9_combout\ = (\cu|Decoder0~5_combout\ & ((\cu|Decoder0~4_combout\) # ((\m_rd|WriteReg[1]~1_combout\) # (\rf|Mux20~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datab => \cu|Decoder0~4_combout\,
	datac => \m_rd|WriteReg[1]~1_combout\,
	datad => \rf|Mux20~1_combout\,
	combout => \rf|RD2[3]~9_combout\);

-- Location: LCCOMB_X110_Y35_N28
\rf|RD2[3]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[3]~10_combout\ = (\im|instruction[17]~2_combout\ & ((\rf|RD2[3]~9_combout\ & (\rf|Mux20~0_combout\)) # (!\rf|RD2[3]~9_combout\ & ((\rf|Mux20~8_combout\))))) # (!\im|instruction[17]~2_combout\ & (((\rf|RD2[3]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux20~0_combout\,
	datab => \im|instruction[17]~2_combout\,
	datac => \rf|Mux20~8_combout\,
	datad => \rf|RD2[3]~9_combout\,
	combout => \rf|RD2[3]~10_combout\);

-- Location: LCCOMB_X110_Y35_N10
\rf|RD2[3]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[3]~11_combout\ = (\rf|RD2[0]~8_combout\ & \rf|RD2[3]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~8_combout\,
	datad => \rf|RD2[3]~10_combout\,
	combout => \rf|RD2[3]~11_combout\);

-- Location: LCCOMB_X111_Y36_N4
\alu|Add0|auto_generated|_~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~4_combout\ = \cu|ALUControl[2]~0_combout\ $ (((!\cu|Decoder0~4_combout\ & (!\cu|Decoder0~5_combout\ & \rf|RD2[3]~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|ALUControl[2]~0_combout\,
	datab => \cu|Decoder0~4_combout\,
	datac => \cu|Decoder0~5_combout\,
	datad => \rf|RD2[3]~11_combout\,
	combout => \alu|Add0|auto_generated|_~4_combout\);

-- Location: FF_X111_Y35_N3
\rf|rf_regs[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[2]~8_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[2][7]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[2][2]~q\);

-- Location: LCCOMB_X111_Y35_N2
\rf|RD1[2]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD1[2]~1_combout\ = (\m_rd|WriteReg[1]~1_combout\ & (((\rf|rf_regs[2][2]~q\ & \im|instruction[14]~3_combout\)) # (!\im|instruction~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~1_combout\,
	datab => \im|instruction~1_combout\,
	datac => \rf|rf_regs[2][2]~q\,
	datad => \im|instruction[14]~3_combout\,
	combout => \rf|RD1[2]~1_combout\);

-- Location: LCCOMB_X110_Y33_N2
\rf|rf_regs[2][1]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[2][1]~24_combout\ = !\m_mr|MemtoReg_out[1]~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \m_mr|MemtoReg_out[1]~9_combout\,
	combout => \rf|rf_regs[2][1]~24_combout\);

-- Location: FF_X110_Y33_N3
\rf|rf_regs[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[2][1]~24_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[2][7]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[2][1]~q\);

-- Location: LCCOMB_X110_Y33_N28
\rf|RD1[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD1[1]~2_combout\ = (\im|instruction[14]~3_combout\ & (\im|instruction~1_combout\ & (\m_rd|WriteReg[1]~1_combout\ & !\rf|rf_regs[2][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction[14]~3_combout\,
	datab => \im|instruction~1_combout\,
	datac => \m_rd|WriteReg[1]~1_combout\,
	datad => \rf|rf_regs[2][1]~q\,
	combout => \rf|RD1[1]~2_combout\);

-- Location: LCCOMB_X112_Y37_N24
\alu|Add0|auto_generated|_~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~12_combout\ = (\instruction_A[1]~input_o\ & (\instruction_A[2]~input_o\)) # (!\instruction_A[1]~input_o\ & (((\instruction_A[2]~input_o\ & !\im|Equal1~0_combout\)) # (!\instruction_A[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[2]~input_o\,
	datab => \instruction_A[1]~input_o\,
	datac => \im|Equal1~0_combout\,
	datad => \instruction_A[0]~input_o\,
	combout => \alu|Add0|auto_generated|_~12_combout\);

-- Location: FF_X111_Y35_N25
\rf|rf_regs[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[0]~1_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[2][7]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[2][0]~q\);

-- Location: LCCOMB_X111_Y35_N24
\rf|RD1[0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD1[0]~3_combout\ = (\m_rd|WriteReg[1]~1_combout\ & (((\rf|rf_regs[2][0]~q\ & \im|instruction[14]~3_combout\)) # (!\im|instruction~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~1_combout\,
	datab => \im|instruction~1_combout\,
	datac => \rf|rf_regs[2][0]~q\,
	datad => \im|instruction[14]~3_combout\,
	combout => \rf|RD1[0]~3_combout\);

-- Location: LCCOMB_X111_Y36_N12
\alu|Add0|auto_generated|result_int[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[0]~1_cout\ = CARRY(\cu|ALUControl[2]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|ALUControl[2]~0_combout\,
	datad => VCC,
	cout => \alu|Add0|auto_generated|result_int[0]~1_cout\);

-- Location: LCCOMB_X111_Y36_N14
\alu|Add0|auto_generated|result_int[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[1]~2_combout\ = (\alu|Add0|auto_generated|_~7_combout\ & ((\rf|RD1[0]~3_combout\ & (\alu|Add0|auto_generated|result_int[0]~1_cout\ & VCC)) # (!\rf|RD1[0]~3_combout\ & (!\alu|Add0|auto_generated|result_int[0]~1_cout\)))) 
-- # (!\alu|Add0|auto_generated|_~7_combout\ & ((\rf|RD1[0]~3_combout\ & (!\alu|Add0|auto_generated|result_int[0]~1_cout\)) # (!\rf|RD1[0]~3_combout\ & ((\alu|Add0|auto_generated|result_int[0]~1_cout\) # (GND)))))
-- \alu|Add0|auto_generated|result_int[1]~3\ = CARRY((\alu|Add0|auto_generated|_~7_combout\ & (!\rf|RD1[0]~3_combout\ & !\alu|Add0|auto_generated|result_int[0]~1_cout\)) # (!\alu|Add0|auto_generated|_~7_combout\ & 
-- ((!\alu|Add0|auto_generated|result_int[0]~1_cout\) # (!\rf|RD1[0]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|_~7_combout\,
	datab => \rf|RD1[0]~3_combout\,
	datad => VCC,
	cin => \alu|Add0|auto_generated|result_int[0]~1_cout\,
	combout => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	cout => \alu|Add0|auto_generated|result_int[1]~3\);

-- Location: LCCOMB_X110_Y35_N16
\m_mr|MemtoReg_out[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[0]~0_combout\ = (\cu|Decoder0~5_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\))) # (!\cu|Decoder0~5_combout\ & (\alu|Add0|auto_generated|result_int[1]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \m_mr|MemtoReg_out[0]~0_combout\);

-- Location: LCCOMB_X112_Y36_N0
\rf|RD2[0]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[0]~31_combout\ = (\rf|RD2[0]~18_combout\ & \rf|RD2[0]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|RD2[0]~18_combout\,
	datad => \rf|RD2[0]~8_combout\,
	combout => \rf|RD2[0]~31_combout\);

-- Location: LCCOMB_X114_Y35_N20
\dm|data_regs[10][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[10][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[10][0]~feeder_combout\);

-- Location: IOIBUF_X115_Y18_N8
\MemWrite~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MemWrite,
	o => \MemWrite~input_o\);

-- Location: LCCOMB_X113_Y36_N12
\dm|Decoder0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~0_combout\ = (\MemWrite~input_o\ & (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & \alu|Add0|auto_generated|result_int[2]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \MemWrite~input_o\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Decoder0~0_combout\);

-- Location: LCCOMB_X114_Y35_N14
\dm|Decoder0~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~24_combout\ = (\dm|Decoder0~0_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\ & !\alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~0_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~24_combout\);

-- Location: FF_X114_Y35_N21
\dm|data_regs[10][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[10][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[10][0]~q\);

-- Location: LCCOMB_X113_Y34_N0
\dm|data_regs[11][0]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[11][0]~9_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[11][0]~9_combout\);

-- Location: LCCOMB_X110_Y36_N4
\dm|Decoder0~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~18_combout\ = (\MemWrite~input_o\ & (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\alu|Add0|auto_generated|result_int[1]~2_combout\ & \alu|Add0|auto_generated|result_int[2]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \MemWrite~input_o\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Decoder0~18_combout\);

-- Location: LCCOMB_X113_Y34_N10
\dm|Decoder0~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~27_combout\ = (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\ & \dm|Decoder0~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Decoder0~18_combout\,
	combout => \dm|Decoder0~27_combout\);

-- Location: FF_X113_Y34_N1
\dm|data_regs[11][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[11][0]~9_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[11][0]~q\);

-- Location: LCCOMB_X112_Y36_N2
\dm|data_regs[9][0]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[9][0]~8_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[9][0]~8_combout\);

-- Location: LCCOMB_X112_Y40_N16
\dm|Decoder0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~6_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\MemWrite~input_o\ & (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & !\alu|Add0|auto_generated|result_int[3]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \MemWrite~input_o\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Decoder0~6_combout\);

-- Location: LCCOMB_X112_Y36_N20
\dm|Decoder0~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~25_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~6_combout\,
	combout => \dm|Decoder0~25_combout\);

-- Location: FF_X112_Y36_N3
\dm|data_regs[9][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[9][0]~8_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[9][0]~q\);

-- Location: LCCOMB_X114_Y36_N4
\dm|data_regs[8][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[8][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[8][0]~feeder_combout\);

-- Location: LCCOMB_X110_Y36_N2
\dm|Decoder0~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~12_combout\ = (\MemWrite~input_o\ & (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & !\alu|Add0|auto_generated|result_int[2]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \MemWrite~input_o\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Decoder0~12_combout\);

-- Location: LCCOMB_X114_Y36_N2
\dm|Decoder0~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~26_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~12_combout\,
	combout => \dm|Decoder0~26_combout\);

-- Location: FF_X114_Y36_N5
\dm|data_regs[8][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[8][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[8][0]~q\);

-- Location: LCCOMB_X113_Y35_N28
\dm|Mux15~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~10_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (!\dm|data_regs[9][0]~q\)) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[8][0]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[9][0]~q\,
	datab => \dm|data_regs[8][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux15~10_combout\);

-- Location: LCCOMB_X113_Y35_N6
\dm|Mux15~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~11_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux15~10_combout\ & ((!\dm|data_regs[11][0]~q\))) # (!\dm|Mux15~10_combout\ & (\dm|data_regs[10][0]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux15~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[10][0]~q\,
	datab => \dm|data_regs[11][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux15~10_combout\,
	combout => \dm|Mux15~11_combout\);

-- Location: LCCOMB_X113_Y37_N16
\dm|data_regs[13][0]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[13][0]~14_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[13][0]~14_combout\);

-- Location: LCCOMB_X110_Y37_N4
\dm|Decoder0~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~9_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\MemWrite~input_o\ & (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & \alu|Add0|auto_generated|result_int[3]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \MemWrite~input_o\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Decoder0~9_combout\);

-- Location: LCCOMB_X113_Y37_N24
\dm|Decoder0~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~36_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~9_combout\,
	combout => \dm|Decoder0~36_combout\);

-- Location: FF_X113_Y37_N17
\dm|data_regs[13][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[13][0]~14_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[13][0]~q\);

-- Location: LCCOMB_X111_Y33_N28
\dm|data_regs[15][0]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[15][0]~15_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[15][0]~15_combout\);

-- Location: LCCOMB_X112_Y40_N2
\dm|Decoder0~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~20_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\MemWrite~input_o\ & (\alu|Add0|auto_generated|result_int[2]~4_combout\ & \alu|Add0|auto_generated|result_int[3]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \MemWrite~input_o\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Decoder0~20_combout\);

-- Location: LCCOMB_X111_Y33_N12
\dm|Decoder0~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~39_combout\ = (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\ & \dm|Decoder0~20_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Decoder0~20_combout\,
	combout => \dm|Decoder0~39_combout\);

-- Location: FF_X111_Y33_N29
\dm|data_regs[15][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[15][0]~15_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[15][0]~q\);

-- Location: LCCOMB_X110_Y40_N8
\dm|Decoder0~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~15_combout\ = (\MemWrite~input_o\ & (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\alu|Add0|auto_generated|result_int[3]~6_combout\ & !\alu|Add0|auto_generated|result_int[2]~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \MemWrite~input_o\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Decoder0~15_combout\);

-- Location: LCCOMB_X114_Y38_N24
\dm|Decoder0~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~38_combout\ = (\dm|Decoder0~15_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\ & !\alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~15_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~38_combout\);

-- Location: FF_X114_Y38_N25
\dm|data_regs[12][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[0]~31_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[12][0]~q\);

-- Location: LCCOMB_X114_Y37_N20
\dm|data_regs[14][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[14][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[14][0]~feeder_combout\);

-- Location: LCCOMB_X113_Y39_N30
\dm|Decoder0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~2_combout\ = (\MemWrite~input_o\ & (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\alu|Add0|auto_generated|result_int[2]~4_combout\ & \alu|Add0|auto_generated|result_int[3]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \MemWrite~input_o\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Decoder0~2_combout\);

-- Location: LCCOMB_X114_Y37_N10
\dm|Decoder0~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~37_combout\ = (\dm|Decoder0~2_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\ & !\alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~2_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~37_combout\);

-- Location: FF_X114_Y37_N21
\dm|data_regs[14][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[14][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[14][0]~q\);

-- Location: LCCOMB_X112_Y35_N0
\dm|Mux15~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~17_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- ((\dm|data_regs[14][0]~q\))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (\dm|data_regs[12][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[12][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|data_regs[14][0]~q\,
	combout => \dm|Mux15~17_combout\);

-- Location: LCCOMB_X112_Y35_N14
\dm|Mux15~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~18_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux15~17_combout\ & ((!\dm|data_regs[15][0]~q\))) # (!\dm|Mux15~17_combout\ & (!\dm|data_regs[13][0]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux15~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[13][0]~q\,
	datab => \dm|data_regs[15][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \dm|Mux15~17_combout\,
	combout => \dm|Mux15~18_combout\);

-- Location: LCCOMB_X107_Y36_N8
\dm|data_regs[3][0]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[3][0]~13_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[3][0]~13_combout\);

-- Location: LCCOMB_X107_Y36_N4
\dm|Decoder0~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~35_combout\ = (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~18_combout\,
	combout => \dm|Decoder0~35_combout\);

-- Location: FF_X107_Y36_N9
\dm|data_regs[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[3][0]~13_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[3][0]~q\);

-- Location: LCCOMB_X109_Y36_N12
\dm|data_regs[2][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[2][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[2][0]~feeder_combout\);

-- Location: LCCOMB_X109_Y36_N22
\dm|Decoder0~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~32_combout\ = (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & \dm|Decoder0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Decoder0~0_combout\,
	combout => \dm|Decoder0~32_combout\);

-- Location: FF_X109_Y36_N13
\dm|data_regs[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[2][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[2][0]~q\);

-- Location: LCCOMB_X113_Y36_N20
\dm|data_regs[1][0]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[1][0]~12_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[1][0]~12_combout\);

-- Location: LCCOMB_X113_Y36_N6
\dm|Decoder0~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~33_combout\ = (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & \dm|Decoder0~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Decoder0~6_combout\,
	combout => \dm|Decoder0~33_combout\);

-- Location: FF_X113_Y36_N21
\dm|data_regs[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[1][0]~12_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[1][0]~q\);

-- Location: LCCOMB_X108_Y36_N22
\dm|Decoder0~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~34_combout\ = (\dm|Decoder0~12_combout\ & (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & !\alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~12_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~34_combout\);

-- Location: FF_X108_Y36_N13
\dm|data_regs[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[0]~31_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[0][0]~q\);

-- Location: LCCOMB_X108_Y36_N12
\dm|Mux15~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~14_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)) # (!\dm|data_regs[1][0]~q\))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[0][0]~q\ & 
-- !\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[1][0]~q\,
	datac => \dm|data_regs[0][0]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux15~14_combout\);

-- Location: LCCOMB_X108_Y36_N30
\dm|Mux15~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~15_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux15~14_combout\ & (!\dm|data_regs[3][0]~q\)) # (!\dm|Mux15~14_combout\ & ((\dm|data_regs[2][0]~q\))))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux15~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[3][0]~q\,
	datab => \dm|data_regs[2][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux15~14_combout\,
	combout => \dm|Mux15~15_combout\);

-- Location: LCCOMB_X110_Y38_N24
\dm|data_regs[5][0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[5][0]~10_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[5][0]~10_combout\);

-- Location: LCCOMB_X110_Y38_N30
\dm|Decoder0~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~28_combout\ = (\dm|Decoder0~9_combout\ & (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & !\alu|Add0|auto_generated|result_int[4]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~9_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Decoder0~28_combout\);

-- Location: FF_X110_Y38_N25
\dm|data_regs[5][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[5][0]~10_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[5][0]~q\);

-- Location: LCCOMB_X109_Y38_N16
\dm|data_regs[7][0]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[7][0]~11_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[7][0]~11_combout\);

-- Location: LCCOMB_X109_Y38_N26
\dm|Decoder0~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~31_combout\ = (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~20_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~20_combout\,
	combout => \dm|Decoder0~31_combout\);

-- Location: FF_X109_Y38_N17
\dm|data_regs[7][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[7][0]~11_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[7][0]~q\);

-- Location: LCCOMB_X108_Y38_N24
\dm|data_regs[4][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[4][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[4][0]~feeder_combout\);

-- Location: LCCOMB_X108_Y38_N12
\dm|Decoder0~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~30_combout\ = (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~15_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~15_combout\,
	combout => \dm|Decoder0~30_combout\);

-- Location: FF_X108_Y38_N25
\dm|data_regs[4][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[4][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[4][0]~q\);

-- Location: LCCOMB_X114_Y39_N12
\dm|data_regs[6][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[6][0]~feeder_combout\);

-- Location: LCCOMB_X114_Y39_N0
\dm|Decoder0~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~29_combout\ = (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~2_combout\,
	combout => \dm|Decoder0~29_combout\);

-- Location: FF_X114_Y39_N13
\dm|data_regs[6][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[6][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[6][0]~q\);

-- Location: LCCOMB_X110_Y38_N18
\dm|Mux15~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~12_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\dm|data_regs[6][0]~q\) # (\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (\dm|data_regs[4][0]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[4][0]~q\,
	datab => \dm|data_regs[6][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux15~12_combout\);

-- Location: LCCOMB_X110_Y38_N12
\dm|Mux15~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~13_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux15~12_combout\ & ((!\dm|data_regs[7][0]~q\))) # (!\dm|Mux15~12_combout\ & (!\dm|data_regs[5][0]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux15~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[5][0]~q\,
	datac => \dm|data_regs[7][0]~q\,
	datad => \dm|Mux15~12_combout\,
	combout => \dm|Mux15~13_combout\);

-- Location: LCCOMB_X111_Y35_N18
\dm|Mux15~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~16_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[3]~6_combout\)) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((\dm|Mux15~13_combout\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|Mux15~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|Mux15~15_combout\,
	datad => \dm|Mux15~13_combout\,
	combout => \dm|Mux15~16_combout\);

-- Location: LCCOMB_X111_Y35_N4
\dm|Mux15~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux15~16_combout\ & ((\dm|Mux15~18_combout\))) # (!\dm|Mux15~16_combout\ & (\dm|Mux15~11_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux15~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux15~11_combout\,
	datac => \dm|Mux15~18_combout\,
	datad => \dm|Mux15~16_combout\,
	combout => \dm|Mux15~19_combout\);

-- Location: LCCOMB_X113_Y38_N12
\dm|Decoder0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~5_combout\ = (\dm|Decoder0~2_combout\ & (\alu|Add0|auto_generated|result_int[5]~10_combout\ & \alu|Add0|auto_generated|result_int[4]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~2_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Decoder0~5_combout\);

-- Location: FF_X113_Y38_N13
\dm|data_regs[30][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[0]~31_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[30][0]~q\);

-- Location: LCCOMB_X114_Y40_N0
\dm|data_regs[26][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[26][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[26][0]~feeder_combout\);

-- Location: LCCOMB_X114_Y40_N6
\dm|Decoder0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~1_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\ & \dm|Decoder0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Decoder0~0_combout\,
	combout => \dm|Decoder0~1_combout\);

-- Location: FF_X114_Y40_N1
\dm|data_regs[26][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[26][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[26][0]~q\);

-- Location: LCCOMB_X112_Y38_N20
\dm|data_regs[18][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[18][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[18][0]~feeder_combout\);

-- Location: LCCOMB_X112_Y38_N22
\dm|Decoder0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~4_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & \dm|Decoder0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Decoder0~0_combout\,
	combout => \dm|Decoder0~4_combout\);

-- Location: FF_X112_Y38_N21
\dm|data_regs[18][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[18][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[18][0]~q\);

-- Location: LCCOMB_X109_Y39_N28
\dm|data_regs[22][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[22][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[22][0]~feeder_combout\);

-- Location: LCCOMB_X109_Y39_N12
\dm|Decoder0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~3_combout\ = (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~2_combout\,
	combout => \dm|Decoder0~3_combout\);

-- Location: FF_X109_Y39_N29
\dm|data_regs[22][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[22][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[22][0]~q\);

-- Location: LCCOMB_X111_Y38_N24
\dm|Mux15~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~0_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((\dm|data_regs[22][0]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|data_regs[18][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[18][0]~q\,
	datab => \dm|data_regs[22][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux15~0_combout\);

-- Location: LCCOMB_X111_Y38_N30
\dm|Mux15~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~1_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux15~0_combout\ & (\dm|data_regs[30][0]~q\)) # (!\dm|Mux15~0_combout\ & ((\dm|data_regs[26][0]~q\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux15~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[30][0]~q\,
	datab => \dm|data_regs[26][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Mux15~0_combout\,
	combout => \dm|Mux15~1_combout\);

-- Location: LCCOMB_X113_Y39_N12
\dm|data_regs[27][0]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[27][0]~4_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[27][0]~4_combout\);

-- Location: LCCOMB_X113_Y39_N18
\dm|Decoder0~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|Decoder0~18_combout\ & \alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Decoder0~18_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~19_combout\);

-- Location: FF_X113_Y39_N13
\dm|data_regs[27][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[27][0]~4_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[27][0]~q\);

-- Location: LCCOMB_X113_Y40_N4
\dm|data_regs[31][0]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[31][0]~7_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[31][0]~7_combout\);

-- Location: LCCOMB_X113_Y40_N8
\dm|Decoder0~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~23_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~20_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~20_combout\,
	combout => \dm|Decoder0~23_combout\);

-- Location: FF_X113_Y40_N5
\dm|data_regs[31][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[31][0]~7_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[31][0]~q\);

-- Location: LCCOMB_X112_Y37_N20
\dm|data_regs[19][0]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[19][0]~6_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[19][0]~6_combout\);

-- Location: LCCOMB_X112_Y37_N14
\dm|Decoder0~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~22_combout\ = (\dm|Decoder0~18_combout\ & (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & \alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~18_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~22_combout\);

-- Location: FF_X112_Y37_N21
\dm|data_regs[19][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[19][0]~6_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[19][0]~q\);

-- Location: LCCOMB_X111_Y39_N0
\dm|data_regs[23][0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[23][0]~5_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[23][0]~5_combout\);

-- Location: LCCOMB_X111_Y39_N22
\dm|Decoder0~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~21_combout\ = (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[5]~10_combout\ & \dm|Decoder0~20_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Decoder0~20_combout\,
	combout => \dm|Decoder0~21_combout\);

-- Location: FF_X111_Y39_N1
\dm|data_regs[23][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[23][0]~5_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[23][0]~q\);

-- Location: LCCOMB_X111_Y37_N30
\dm|Mux15~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~7_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[4]~8_combout\) # (!\dm|data_regs[23][0]~q\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (!\dm|data_regs[19][0]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[4]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[19][0]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[23][0]~q\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Mux15~7_combout\);

-- Location: LCCOMB_X111_Y37_N8
\dm|Mux15~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~8_combout\ = (\dm|Mux15~7_combout\ & (((!\alu|Add0|auto_generated|result_int[4]~8_combout\) # (!\dm|data_regs[31][0]~q\)))) # (!\dm|Mux15~7_combout\ & (!\dm|data_regs[27][0]~q\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[27][0]~q\,
	datab => \dm|data_regs[31][0]~q\,
	datac => \dm|Mux15~7_combout\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Mux15~8_combout\);

-- Location: LCCOMB_X110_Y37_N8
\dm|data_regs[17][0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[17][0]~1_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[17][0]~1_combout\);

-- Location: LCCOMB_X110_Y37_N14
\dm|Decoder0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~8_combout\ = (\dm|Decoder0~6_combout\ & (\alu|Add0|auto_generated|result_int[5]~10_combout\ & !\alu|Add0|auto_generated|result_int[4]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~6_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Decoder0~8_combout\);

-- Location: FF_X110_Y37_N9
\dm|data_regs[17][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[17][0]~1_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[17][0]~q\);

-- Location: LCCOMB_X112_Y40_N4
\dm|data_regs[25][0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[25][0]~0_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[25][0]~0_combout\);

-- Location: LCCOMB_X112_Y40_N8
\dm|Decoder0~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~7_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|Decoder0~6_combout\ & \alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Decoder0~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~7_combout\);

-- Location: FF_X112_Y40_N5
\dm|data_regs[25][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[25][0]~0_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[25][0]~q\);

-- Location: LCCOMB_X110_Y39_N20
\dm|data_regs[21][0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[21][0]~3_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[21][0]~3_combout\);

-- Location: LCCOMB_X110_Y39_N14
\dm|Decoder0~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~11_combout\ = (\dm|Decoder0~9_combout\ & (\alu|Add0|auto_generated|result_int[5]~10_combout\ & !\alu|Add0|auto_generated|result_int[4]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~9_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Decoder0~11_combout\);

-- Location: FF_X110_Y39_N21
\dm|data_regs[21][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[21][0]~3_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[21][0]~q\);

-- Location: LCCOMB_X109_Y40_N12
\dm|data_regs[29][0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[29][0]~2_combout\ = !\rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[29][0]~2_combout\);

-- Location: LCCOMB_X109_Y40_N14
\dm|Decoder0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~10_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\ & \dm|Decoder0~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Decoder0~9_combout\,
	combout => \dm|Decoder0~10_combout\);

-- Location: FF_X109_Y40_N13
\dm|data_regs[29][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[29][0]~2_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[29][0]~q\);

-- Location: LCCOMB_X111_Y37_N0
\dm|Mux15~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~2_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|data_regs[29][0]~q\))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|data_regs[21][0]~q\)))) # 
-- (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[4]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[21][0]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[29][0]~q\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Mux15~2_combout\);

-- Location: LCCOMB_X111_Y37_N26
\dm|Mux15~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~3_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((!\dm|Mux15~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux15~2_combout\ & ((!\dm|data_regs[25][0]~q\))) # (!\dm|Mux15~2_combout\ & 
-- (!\dm|data_regs[17][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datab => \dm|data_regs[17][0]~q\,
	datac => \dm|data_regs[25][0]~q\,
	datad => \dm|Mux15~2_combout\,
	combout => \dm|Mux15~3_combout\);

-- Location: LCCOMB_X111_Y40_N24
\dm|data_regs[24][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[24][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[24][0]~feeder_combout\);

-- Location: LCCOMB_X111_Y40_N14
\dm|Decoder0~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~13_combout\ = (\dm|Decoder0~12_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\ & \alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~12_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~13_combout\);

-- Location: FF_X111_Y40_N25
\dm|data_regs[24][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[24][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[24][0]~q\);

-- Location: LCCOMB_X111_Y37_N4
\dm|Decoder0~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~14_combout\ = (\dm|Decoder0~12_combout\ & (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & \alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Decoder0~12_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~14_combout\);

-- Location: FF_X111_Y37_N21
\dm|data_regs[16][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[0]~31_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[16][0]~q\);

-- Location: LCCOMB_X112_Y39_N12
\dm|data_regs[20][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[20][0]~feeder_combout\ = \rf|RD2[0]~31_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[0]~31_combout\,
	combout => \dm|data_regs[20][0]~feeder_combout\);

-- Location: LCCOMB_X112_Y39_N22
\dm|Decoder0~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~17_combout\ = (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|Decoder0~15_combout\ & \alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Decoder0~15_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~17_combout\);

-- Location: FF_X112_Y39_N13
\dm|data_regs[20][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[20][0]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[20][0]~q\);

-- Location: LCCOMB_X110_Y40_N24
\dm|Decoder0~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Decoder0~16_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|Decoder0~15_combout\ & \alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Decoder0~15_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Decoder0~16_combout\);

-- Location: FF_X110_Y40_N25
\dm|data_regs[28][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[0]~31_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[28][0]~q\);

-- Location: LCCOMB_X111_Y37_N6
\dm|Mux15~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~4_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((!\dm|data_regs[28][0]~q\))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (!\dm|data_regs[20][0]~q\)))) # 
-- (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[4]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[20][0]~q\,
	datab => \dm|data_regs[28][0]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Mux15~4_combout\);

-- Location: LCCOMB_X111_Y37_N20
\dm|Mux15~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~5_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((!\dm|Mux15~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux15~4_combout\ & (\dm|data_regs[24][0]~q\)) # (!\dm|Mux15~4_combout\ & 
-- ((\dm|data_regs[16][0]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[24][0]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[16][0]~q\,
	datad => \dm|Mux15~4_combout\,
	combout => \dm|Mux15~5_combout\);

-- Location: LCCOMB_X111_Y37_N16
\dm|Mux15~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~6_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\) # ((\dm|Mux15~3_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux15~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datac => \dm|Mux15~3_combout\,
	datad => \dm|Mux15~5_combout\,
	combout => \dm|Mux15~6_combout\);

-- Location: LCCOMB_X111_Y37_N10
\dm|Mux15~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~9_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux15~6_combout\ & ((\dm|Mux15~8_combout\))) # (!\dm|Mux15~6_combout\ & (\dm|Mux15~1_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux15~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux15~1_combout\,
	datab => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datac => \dm|Mux15~8_combout\,
	datad => \dm|Mux15~6_combout\,
	combout => \dm|Mux15~9_combout\);

-- Location: LCCOMB_X111_Y35_N8
\m_mr|MemtoReg_out[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[0]~1_combout\ = (\m_mr|MemtoReg_out[0]~0_combout\ & (((\dm|Mux15~9_combout\)) # (!\cu|Decoder0~5_combout\))) # (!\m_mr|MemtoReg_out[0]~0_combout\ & (\cu|Decoder0~5_combout\ & (\dm|Mux15~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_mr|MemtoReg_out[0]~0_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \dm|Mux15~19_combout\,
	datad => \dm|Mux15~9_combout\,
	combout => \m_mr|MemtoReg_out[0]~1_combout\);

-- Location: FF_X110_Y36_N9
\rf|rf_regs[10][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[0]~1_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[10][7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[10][0]~q\);

-- Location: LCCOMB_X110_Y36_N8
\rf|Mux23~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux23~1_combout\ = ((\rf|rf_regs[10][0]~q\) # ((\im|internal_addr~1_combout\ & \im|Equal1~0_combout\))) # (!\im|instruction~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[10][0]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux23~1_combout\);

-- Location: FF_X111_Y34_N25
\rf|rf_regs[8][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[0]~1_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[8][7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[8][0]~q\);

-- Location: LCCOMB_X111_Y34_N16
\rf|RD2[0]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[0]~17_combout\ = (\im|instruction[17]~2_combout\ & (((\cu|Decoder0~5_combout\)))) # (!\im|instruction[17]~2_combout\ & (((\cu|Decoder0~5_combout\ & \rf|rf_regs[8][0]~q\)) # (!\im|instruction~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~1_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \im|instruction[17]~2_combout\,
	datad => \rf|rf_regs[8][0]~q\,
	combout => \rf|RD2[0]~17_combout\);

-- Location: LCCOMB_X109_Y34_N10
\im|internal_addr~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \im|internal_addr~0_combout\ = (\instruction_A[0]~input_o\ & (!\instruction_A[1]~input_o\ & (\im|Equal1~0_combout\ & \instruction_A[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \instruction_A[1]~input_o\,
	datac => \im|Equal1~0_combout\,
	datad => \instruction_A[2]~input_o\,
	combout => \im|internal_addr~0_combout\);

-- Location: LCCOMB_X110_Y35_N4
\rf|rf_regs[3][0]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[3][0]~17_combout\ = !\m_mr|MemtoReg_out[0]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \m_mr|MemtoReg_out[0]~1_combout\,
	combout => \rf|rf_regs[3][0]~17_combout\);

-- Location: FF_X110_Y35_N5
\rf|rf_regs[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[3][0]~17_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[3][7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[3][0]~q\);

-- Location: LCCOMB_X110_Y35_N22
\rf|Mux23~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux23~4_combout\ = (\im|instruction~0_combout\ & ((\im|internal_addr~0_combout\ & (!\rf|rf_regs[3][0]~q\)) # (!\im|internal_addr~0_combout\ & ((\rf|rf_regs[2][0]~q\))))) # (!\im|instruction~0_combout\ & (((!\rf|rf_regs[3][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111100001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~0_combout\,
	datab => \im|internal_addr~0_combout\,
	datac => \rf|rf_regs[3][0]~q\,
	datad => \rf|rf_regs[2][0]~q\,
	combout => \rf|Mux23~4_combout\);

-- Location: LCCOMB_X111_Y36_N8
\rf|RD2[0]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[0]~18_combout\ = (\im|instruction[17]~2_combout\ & ((\rf|RD2[0]~17_combout\ & (\rf|Mux23~1_combout\)) # (!\rf|RD2[0]~17_combout\ & ((\rf|Mux23~4_combout\))))) # (!\im|instruction[17]~2_combout\ & (((\rf|RD2[0]~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux23~1_combout\,
	datab => \im|instruction[17]~2_combout\,
	datac => \rf|RD2[0]~17_combout\,
	datad => \rf|Mux23~4_combout\,
	combout => \rf|RD2[0]~18_combout\);

-- Location: LCCOMB_X111_Y36_N10
\alu|Add0|auto_generated|_~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~7_combout\ = \cu|ALUControl[2]~0_combout\ $ (((\cu|Decoder0~5_combout\) # ((!\alu|Add0|auto_generated|_~12_combout\ & \rf|RD2[0]~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|ALUControl[2]~0_combout\,
	datab => \alu|Add0|auto_generated|_~12_combout\,
	datac => \rf|RD2[0]~18_combout\,
	datad => \cu|Decoder0~5_combout\,
	combout => \alu|Add0|auto_generated|_~7_combout\);

-- Location: LCCOMB_X111_Y36_N16
\alu|Add0|auto_generated|result_int[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[2]~4_combout\ = ((\alu|Add0|auto_generated|_~6_combout\ $ (\rf|RD1[1]~2_combout\ $ (!\alu|Add0|auto_generated|result_int[1]~3\)))) # (GND)
-- \alu|Add0|auto_generated|result_int[2]~5\ = CARRY((\alu|Add0|auto_generated|_~6_combout\ & ((\rf|RD1[1]~2_combout\) # (!\alu|Add0|auto_generated|result_int[1]~3\))) # (!\alu|Add0|auto_generated|_~6_combout\ & (\rf|RD1[1]~2_combout\ & 
-- !\alu|Add0|auto_generated|result_int[1]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|_~6_combout\,
	datab => \rf|RD1[1]~2_combout\,
	datad => VCC,
	cin => \alu|Add0|auto_generated|result_int[1]~3\,
	combout => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	cout => \alu|Add0|auto_generated|result_int[2]~5\);

-- Location: LCCOMB_X114_Y35_N30
\dm|data_regs[10][1]~72\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[10][1]~72_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[10][1]~72_combout\);

-- Location: FF_X114_Y35_N31
\dm|data_regs[10][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[10][1]~72_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[10][1]~q\);

-- Location: LCCOMB_X113_Y34_N8
\dm|data_regs[11][1]~73\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[11][1]~73_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[11][1]~73_combout\);

-- Location: FF_X113_Y34_N9
\dm|data_regs[11][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[11][1]~73_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[11][1]~q\);

-- Location: FF_X114_Y36_N3
\dm|data_regs[8][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[8][1]~q\);

-- Location: FF_X112_Y36_N15
\dm|data_regs[9][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[9][1]~q\);

-- Location: LCCOMB_X112_Y36_N14
\dm|Mux14~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~10_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- ((\dm|data_regs[9][1]~q\))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\dm|data_regs[8][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datab => \dm|data_regs[8][1]~q\,
	datac => \dm|data_regs[9][1]~q\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux14~10_combout\);

-- Location: LCCOMB_X112_Y34_N2
\dm|Mux14~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~11_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux14~10_combout\ & ((!\dm|data_regs[11][1]~q\))) # (!\dm|Mux14~10_combout\ & (!\dm|data_regs[10][1]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux14~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[10][1]~q\,
	datab => \dm|data_regs[11][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux14~10_combout\,
	combout => \dm|Mux14~11_combout\);

-- Location: LCCOMB_X114_Y37_N26
\dm|data_regs[14][1]~78\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[14][1]~78_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[14][1]~78_combout\);

-- Location: FF_X114_Y37_N27
\dm|data_regs[14][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[14][1]~78_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[14][1]~q\);

-- Location: LCCOMB_X114_Y33_N14
\dm|data_regs[15][1]~79\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[15][1]~79_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[15][1]~79_combout\);

-- Location: FF_X114_Y33_N15
\dm|data_regs[15][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[15][1]~79_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[15][1]~q\);

-- Location: FF_X111_Y36_N1
\dm|data_regs[12][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[12][1]~q\);

-- Location: FF_X113_Y37_N19
\dm|data_regs[13][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[13][1]~q\);

-- Location: LCCOMB_X113_Y37_N18
\dm|Mux14~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~17_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[13][1]~q\) # (\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\dm|data_regs[12][1]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[12][1]~q\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \dm|data_regs[13][1]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux14~17_combout\);

-- Location: LCCOMB_X113_Y37_N0
\dm|Mux14~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~18_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux14~17_combout\ & ((!\dm|data_regs[15][1]~q\))) # (!\dm|Mux14~17_combout\ & (!\dm|data_regs[14][1]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux14~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[14][1]~q\,
	datab => \dm|data_regs[15][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux14~17_combout\,
	combout => \dm|Mux14~18_combout\);

-- Location: LCCOMB_X107_Y36_N6
\dm|data_regs[3][1]~77\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[3][1]~77_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[3][1]~77_combout\);

-- Location: FF_X107_Y36_N7
\dm|data_regs[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[3][1]~77_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[3][1]~q\);

-- Location: LCCOMB_X109_Y36_N26
\dm|data_regs[2][1]~76\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[2][1]~76_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[2][1]~76_combout\);

-- Location: FF_X109_Y36_N27
\dm|data_regs[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[2][1]~76_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[2][1]~q\);

-- Location: LCCOMB_X113_Y36_N30
\dm|data_regs[1][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[1][1]~feeder_combout\ = \rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[1][1]~feeder_combout\);

-- Location: FF_X113_Y36_N31
\dm|data_regs[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[1][1]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[1][1]~q\);

-- Location: FF_X108_Y36_N29
\dm|data_regs[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[0][1]~q\);

-- Location: LCCOMB_X108_Y36_N28
\dm|Mux14~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~14_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[1][1]~q\) # ((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[0][1]~q\ & 
-- !\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[1][1]~q\,
	datac => \dm|data_regs[0][1]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux14~14_combout\);

-- Location: LCCOMB_X112_Y34_N30
\dm|Mux14~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~15_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux14~14_combout\ & (!\dm|data_regs[3][1]~q\)) # (!\dm|Mux14~14_combout\ & ((!\dm|data_regs[2][1]~q\))))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux14~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[3][1]~q\,
	datab => \dm|data_regs[2][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux14~14_combout\,
	combout => \dm|Mux14~15_combout\);

-- Location: LCCOMB_X114_Y39_N30
\dm|data_regs[6][1]~74\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][1]~74_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[6][1]~74_combout\);

-- Location: FF_X114_Y39_N31
\dm|data_regs[6][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[6][1]~74_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[6][1]~q\);

-- Location: LCCOMB_X109_Y38_N12
\dm|data_regs[7][1]~75\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[7][1]~75_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[7][1]~75_combout\);

-- Location: FF_X109_Y38_N13
\dm|data_regs[7][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[7][1]~75_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[7][1]~q\);

-- Location: LCCOMB_X110_Y38_N16
\dm|data_regs[5][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[5][1]~feeder_combout\ = \rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[5][1]~feeder_combout\);

-- Location: FF_X110_Y38_N17
\dm|data_regs[5][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[5][1]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[5][1]~q\);

-- Location: FF_X108_Y38_N23
\dm|data_regs[4][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[4][1]~q\);

-- Location: LCCOMB_X108_Y38_N22
\dm|Mux14~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~12_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[5][1]~q\) # ((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[4][1]~q\ & 
-- !\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[5][1]~q\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \dm|data_regs[4][1]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux14~12_combout\);

-- Location: LCCOMB_X112_Y34_N0
\dm|Mux14~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~13_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux14~12_combout\ & ((!\dm|data_regs[7][1]~q\))) # (!\dm|Mux14~12_combout\ & (!\dm|data_regs[6][1]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux14~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[6][1]~q\,
	datab => \dm|data_regs[7][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux14~12_combout\,
	combout => \dm|Mux14~13_combout\);

-- Location: LCCOMB_X112_Y34_N12
\dm|Mux14~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~16_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[3]~6_combout\)) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((\dm|Mux14~13_combout\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|Mux14~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|Mux14~15_combout\,
	datad => \dm|Mux14~13_combout\,
	combout => \dm|Mux14~16_combout\);

-- Location: LCCOMB_X112_Y34_N26
\dm|Mux14~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux14~16_combout\ & ((\dm|Mux14~18_combout\))) # (!\dm|Mux14~16_combout\ & (\dm|Mux14~11_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux14~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux14~11_combout\,
	datac => \dm|Mux14~18_combout\,
	datad => \dm|Mux14~16_combout\,
	combout => \dm|Mux14~19_combout\);

-- Location: LCCOMB_X113_Y39_N16
\dm|data_regs[27][1]~68\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[27][1]~68_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[27][1]~68_combout\);

-- Location: FF_X113_Y39_N17
\dm|data_regs[27][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[27][1]~68_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[27][1]~q\);

-- Location: LCCOMB_X113_Y40_N6
\dm|data_regs[31][1]~71\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[31][1]~71_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[31][1]~71_combout\);

-- Location: FF_X113_Y40_N7
\dm|data_regs[31][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[31][1]~71_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[31][1]~q\);

-- Location: LCCOMB_X112_Y37_N18
\dm|data_regs[19][1]~70\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[19][1]~70_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[19][1]~70_combout\);

-- Location: FF_X112_Y37_N19
\dm|data_regs[19][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[19][1]~70_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[19][1]~q\);

-- Location: LCCOMB_X111_Y39_N8
\dm|data_regs[23][1]~69\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[23][1]~69_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[23][1]~69_combout\);

-- Location: FF_X111_Y39_N9
\dm|data_regs[23][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[23][1]~69_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[23][1]~q\);

-- Location: LCCOMB_X112_Y34_N24
\dm|Mux14~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~7_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((!\dm|data_regs[23][1]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (!\dm|data_regs[19][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[19][1]~q\,
	datab => \dm|data_regs[23][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux14~7_combout\);

-- Location: LCCOMB_X112_Y34_N6
\dm|Mux14~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~8_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux14~7_combout\ & ((!\dm|data_regs[31][1]~q\))) # (!\dm|Mux14~7_combout\ & (!\dm|data_regs[27][1]~q\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux14~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[27][1]~q\,
	datab => \dm|data_regs[31][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Mux14~7_combout\,
	combout => \dm|Mux14~8_combout\);

-- Location: LCCOMB_X112_Y40_N22
\dm|data_regs[25][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[25][1]~feeder_combout\ = \rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[25][1]~feeder_combout\);

-- Location: FF_X112_Y40_N23
\dm|data_regs[25][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[25][1]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[25][1]~q\);

-- Location: LCCOMB_X110_Y37_N30
\dm|data_regs[17][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[17][1]~feeder_combout\ = \rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[17][1]~feeder_combout\);

-- Location: FF_X110_Y37_N31
\dm|data_regs[17][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[17][1]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[17][1]~q\);

-- Location: LCCOMB_X110_Y39_N10
\dm|data_regs[21][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[21][1]~feeder_combout\ = \rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[21][1]~feeder_combout\);

-- Location: FF_X110_Y39_N11
\dm|data_regs[21][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[21][1]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[21][1]~q\);

-- Location: LCCOMB_X112_Y34_N8
\dm|Mux14~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~0_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((\dm|data_regs[21][1]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|data_regs[17][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[17][1]~q\,
	datab => \dm|data_regs[21][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux14~0_combout\);

-- Location: LCCOMB_X109_Y40_N30
\dm|data_regs[29][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[29][1]~feeder_combout\ = \rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[29][1]~feeder_combout\);

-- Location: FF_X109_Y40_N31
\dm|data_regs[29][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[29][1]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[29][1]~q\);

-- Location: LCCOMB_X112_Y34_N14
\dm|Mux14~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~1_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux14~0_combout\ & ((\dm|data_regs[29][1]~q\))) # (!\dm|Mux14~0_combout\ & (\dm|data_regs[25][1]~q\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux14~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|data_regs[25][1]~q\,
	datac => \dm|Mux14~0_combout\,
	datad => \dm|data_regs[29][1]~q\,
	combout => \dm|Mux14~1_combout\);

-- Location: LCCOMB_X113_Y38_N18
\dm|data_regs[30][1]~67\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[30][1]~67_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[30][1]~67_combout\);

-- Location: FF_X113_Y38_N19
\dm|data_regs[30][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[30][1]~67_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[30][1]~q\);

-- Location: LCCOMB_X114_Y40_N22
\dm|data_regs[26][1]~64\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[26][1]~64_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[26][1]~64_combout\);

-- Location: FF_X114_Y40_N23
\dm|data_regs[26][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[26][1]~64_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[26][1]~q\);

-- Location: LCCOMB_X109_Y39_N30
\dm|data_regs[22][1]~65\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[22][1]~65_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[22][1]~65_combout\);

-- Location: FF_X109_Y39_N31
\dm|data_regs[22][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[22][1]~65_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[22][1]~q\);

-- Location: LCCOMB_X112_Y38_N14
\dm|data_regs[18][1]~66\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[18][1]~66_combout\ = !\rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[18][1]~66_combout\);

-- Location: FF_X112_Y38_N15
\dm|data_regs[18][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[18][1]~66_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[18][1]~q\);

-- Location: LCCOMB_X112_Y34_N28
\dm|Mux14~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~2_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (!\dm|data_regs[22][1]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((!\dm|data_regs[18][1]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[22][1]~q\,
	datab => \dm|data_regs[18][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux14~2_combout\);

-- Location: LCCOMB_X112_Y34_N22
\dm|Mux14~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~3_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux14~2_combout\ & (!\dm|data_regs[30][1]~q\)) # (!\dm|Mux14~2_combout\ & ((!\dm|data_regs[26][1]~q\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux14~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[30][1]~q\,
	datab => \dm|data_regs[26][1]~q\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Mux14~2_combout\,
	combout => \dm|Mux14~3_combout\);

-- Location: FF_X111_Y40_N15
\dm|data_regs[24][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[24][1]~q\);

-- Location: FF_X112_Y34_N21
\dm|data_regs[28][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[28][1]~q\);

-- Location: LCCOMB_X112_Y39_N26
\dm|data_regs[20][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[20][1]~feeder_combout\ = \rf|RD2[1]~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[1]~16_combout\,
	combout => \dm|data_regs[20][1]~feeder_combout\);

-- Location: FF_X112_Y39_N27
\dm|data_regs[20][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[20][1]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[20][1]~q\);

-- Location: FF_X111_Y37_N15
\dm|data_regs[16][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[1]~16_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[16][1]~q\);

-- Location: LCCOMB_X111_Y37_N14
\dm|Mux14~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~4_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|data_regs[20][1]~q\) # ((\alu|Add0|auto_generated|result_int[4]~8_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\dm|data_regs[16][1]~q\ & 
-- !\alu|Add0|auto_generated|result_int[4]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[20][1]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[16][1]~q\,
	datad => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	combout => \dm|Mux14~4_combout\);

-- Location: LCCOMB_X112_Y34_N20
\dm|Mux14~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~5_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux14~4_combout\ & ((\dm|data_regs[28][1]~q\))) # (!\dm|Mux14~4_combout\ & (\dm|data_regs[24][1]~q\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux14~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|data_regs[24][1]~q\,
	datac => \dm|data_regs[28][1]~q\,
	datad => \dm|Mux14~4_combout\,
	combout => \dm|Mux14~5_combout\);

-- Location: LCCOMB_X112_Y34_N10
\dm|Mux14~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~6_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\) # ((\dm|Mux14~3_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux14~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \dm|Mux14~3_combout\,
	datad => \dm|Mux14~5_combout\,
	combout => \dm|Mux14~6_combout\);

-- Location: LCCOMB_X112_Y34_N16
\dm|Mux14~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~9_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux14~6_combout\ & (\dm|Mux14~8_combout\)) # (!\dm|Mux14~6_combout\ & ((\dm|Mux14~1_combout\))))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux14~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux14~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \dm|Mux14~1_combout\,
	datad => \dm|Mux14~6_combout\,
	combout => \dm|Mux14~9_combout\);

-- Location: LCCOMB_X112_Y34_N4
\dm|Mux14~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux14~20_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux14~9_combout\))) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux14~19_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datac => \dm|Mux14~19_combout\,
	datad => \dm|Mux14~9_combout\,
	combout => \dm|Mux14~20_combout\);

-- Location: LCCOMB_X111_Y34_N18
\m_mr|MemtoReg_out[1]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[1]~9_combout\ = (\cu|Decoder0~5_combout\ & ((\dm|Mux14~20_combout\))) # (!\cu|Decoder0~5_combout\ & (\alu|Add0|auto_generated|result_int[2]~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \cu|Decoder0~5_combout\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux14~20_combout\,
	combout => \m_mr|MemtoReg_out[1]~9_combout\);

-- Location: LCCOMB_X110_Y36_N16
\rf|rf_regs[10][1]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[10][1]~21_combout\ = !\m_mr|MemtoReg_out[1]~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \m_mr|MemtoReg_out[1]~9_combout\,
	combout => \rf|rf_regs[10][1]~21_combout\);

-- Location: FF_X110_Y36_N17
\rf|rf_regs[10][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[10][1]~21_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[10][7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[10][1]~q\);

-- Location: LCCOMB_X110_Y36_N22
\rf|Mux22~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux22~1_combout\ = (((\im|internal_addr~1_combout\ & \im|Equal1~0_combout\)) # (!\rf|rf_regs[10][1]~q\)) # (!\im|instruction~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \im|Equal1~0_combout\,
	datad => \rf|rf_regs[10][1]~q\,
	combout => \rf|Mux22~1_combout\);

-- Location: FF_X111_Y34_N5
\rf|rf_regs[8][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[1]~9_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[8][7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[8][1]~q\);

-- Location: LCCOMB_X110_Y36_N26
\rf|RD2[1]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[1]~32_combout\ = (\instruction_A[0]~input_o\ & (!\instruction_A[2]~input_o\ & (\instruction_A[1]~input_o\ & \rf|rf_regs[8][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \instruction_A[0]~input_o\,
	datab => \instruction_A[2]~input_o\,
	datac => \instruction_A[1]~input_o\,
	datad => \rf|rf_regs[8][1]~q\,
	combout => \rf|RD2[1]~32_combout\);

-- Location: LCCOMB_X110_Y35_N0
\rf|rf_regs[3][1]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[3][1]~23_combout\ = !\m_mr|MemtoReg_out[1]~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \m_mr|MemtoReg_out[1]~9_combout\,
	combout => \rf|rf_regs[3][1]~23_combout\);

-- Location: FF_X110_Y35_N1
\rf|rf_regs[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[3][1]~23_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[3][7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[3][1]~q\);

-- Location: LCCOMB_X110_Y36_N0
\rf|Mux22~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux22~7_combout\ = (\im|internal_addr~0_combout\ & (!\rf|rf_regs[3][1]~q\)) # (!\im|internal_addr~0_combout\ & ((\im|instruction~0_combout\ & ((!\rf|rf_regs[2][1]~q\))) # (!\im|instruction~0_combout\ & (!\rf|rf_regs[3][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001101110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~0_combout\,
	datab => \rf|rf_regs[3][1]~q\,
	datac => \im|instruction~0_combout\,
	datad => \rf|rf_regs[2][1]~q\,
	combout => \rf|Mux22~7_combout\);

-- Location: LCCOMB_X110_Y36_N14
\rf|RD2[1]~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[1]~15_combout\ = (\im|instruction[17]~2_combout\ & ((\rf|RD2[1]~32_combout\ & (\rf|Mux22~1_combout\)) # (!\rf|RD2[1]~32_combout\ & ((\rf|Mux22~7_combout\))))) # (!\im|instruction[17]~2_combout\ & (((\rf|RD2[1]~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux22~1_combout\,
	datab => \im|instruction[17]~2_combout\,
	datac => \rf|RD2[1]~32_combout\,
	datad => \rf|Mux22~7_combout\,
	combout => \rf|RD2[1]~15_combout\);

-- Location: LCCOMB_X111_Y36_N0
\rf|RD2[1]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[1]~16_combout\ = (\rf|RD2[0]~8_combout\ & \rf|RD2[1]~15_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rf|RD2[0]~8_combout\,
	datad => \rf|RD2[1]~15_combout\,
	combout => \rf|RD2[1]~16_combout\);

-- Location: LCCOMB_X111_Y36_N30
\alu|Add0|auto_generated|_~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~6_combout\ = \cu|ALUControl[2]~0_combout\ $ (((\cu|Decoder0~4_combout\) # ((!\cu|Decoder0~5_combout\ & \rf|RD2[1]~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110010101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|ALUControl[2]~0_combout\,
	datab => \cu|Decoder0~4_combout\,
	datac => \cu|Decoder0~5_combout\,
	datad => \rf|RD2[1]~16_combout\,
	combout => \alu|Add0|auto_generated|_~6_combout\);

-- Location: LCCOMB_X111_Y36_N18
\alu|Add0|auto_generated|result_int[3]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[3]~6_combout\ = (\alu|Add0|auto_generated|_~5_combout\ & ((\rf|RD1[2]~1_combout\ & (\alu|Add0|auto_generated|result_int[2]~5\ & VCC)) # (!\rf|RD1[2]~1_combout\ & (!\alu|Add0|auto_generated|result_int[2]~5\)))) # 
-- (!\alu|Add0|auto_generated|_~5_combout\ & ((\rf|RD1[2]~1_combout\ & (!\alu|Add0|auto_generated|result_int[2]~5\)) # (!\rf|RD1[2]~1_combout\ & ((\alu|Add0|auto_generated|result_int[2]~5\) # (GND)))))
-- \alu|Add0|auto_generated|result_int[3]~7\ = CARRY((\alu|Add0|auto_generated|_~5_combout\ & (!\rf|RD1[2]~1_combout\ & !\alu|Add0|auto_generated|result_int[2]~5\)) # (!\alu|Add0|auto_generated|_~5_combout\ & ((!\alu|Add0|auto_generated|result_int[2]~5\) # 
-- (!\rf|RD1[2]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|_~5_combout\,
	datab => \rf|RD1[2]~1_combout\,
	datad => VCC,
	cin => \alu|Add0|auto_generated|result_int[2]~5\,
	combout => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	cout => \alu|Add0|auto_generated|result_int[3]~7\);

-- Location: LCCOMB_X114_Y33_N8
\dm|data_regs[15][2]~63\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[15][2]~63_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[15][2]~63_combout\);

-- Location: FF_X114_Y33_N9
\dm|data_regs[15][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[15][2]~63_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[15][2]~q\);

-- Location: LCCOMB_X113_Y37_N4
\dm|data_regs[13][2]~62\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[13][2]~62_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[13][2]~62_combout\);

-- Location: FF_X113_Y37_N5
\dm|data_regs[13][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[13][2]~62_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[13][2]~q\);

-- Location: LCCOMB_X112_Y36_N8
\dm|data_regs[9][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[9][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[9][2]~feeder_combout\);

-- Location: FF_X112_Y36_N9
\dm|data_regs[9][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[9][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[9][2]~q\);

-- Location: LCCOMB_X113_Y34_N30
\dm|data_regs[11][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[11][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[11][2]~feeder_combout\);

-- Location: FF_X113_Y34_N31
\dm|data_regs[11][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[11][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[11][2]~q\);

-- Location: LCCOMB_X112_Y35_N22
\dm|Mux13~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~17_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\dm|data_regs[11][2]~q\) # (\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (\dm|data_regs[9][2]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[9][2]~q\,
	datab => \dm|data_regs[11][2]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~17_combout\);

-- Location: LCCOMB_X112_Y35_N12
\dm|Mux13~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~18_combout\ = (\dm|Mux13~17_combout\ & (((!\alu|Add0|auto_generated|result_int[3]~6_combout\)) # (!\dm|data_regs[15][2]~q\))) # (!\dm|Mux13~17_combout\ & (((!\dm|data_regs[13][2]~q\ & \alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[15][2]~q\,
	datab => \dm|data_regs[13][2]~q\,
	datac => \dm|Mux13~17_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~18_combout\);

-- Location: LCCOMB_X114_Y37_N16
\dm|data_regs[14][2]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[14][2]~57_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[14][2]~57_combout\);

-- Location: FF_X114_Y37_N17
\dm|data_regs[14][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[14][2]~57_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[14][2]~q\);

-- Location: LCCOMB_X114_Y38_N20
\dm|data_regs[12][2]~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[12][2]~56_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[12][2]~56_combout\);

-- Location: FF_X114_Y38_N21
\dm|data_regs[12][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[12][2]~56_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[12][2]~q\);

-- Location: LCCOMB_X114_Y36_N12
\dm|data_regs[8][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[8][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[8][2]~feeder_combout\);

-- Location: FF_X114_Y36_N13
\dm|data_regs[8][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[8][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[8][2]~q\);

-- Location: LCCOMB_X114_Y35_N28
\dm|data_regs[10][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[10][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[10][2]~feeder_combout\);

-- Location: FF_X114_Y35_N29
\dm|data_regs[10][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[10][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[10][2]~q\);

-- Location: LCCOMB_X112_Y35_N30
\dm|Mux13~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~10_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\dm|data_regs[10][2]~q\) # (\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (\dm|data_regs[8][2]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[8][2]~q\,
	datab => \dm|data_regs[10][2]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~10_combout\);

-- Location: LCCOMB_X112_Y35_N8
\dm|Mux13~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~11_combout\ = (\dm|Mux13~10_combout\ & (((!\alu|Add0|auto_generated|result_int[3]~6_combout\)) # (!\dm|data_regs[14][2]~q\))) # (!\dm|Mux13~10_combout\ & (((!\dm|data_regs[12][2]~q\ & \alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[14][2]~q\,
	datab => \dm|data_regs[12][2]~q\,
	datac => \dm|Mux13~10_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~11_combout\);

-- Location: LCCOMB_X108_Y38_N20
\dm|data_regs[4][2]~60\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[4][2]~60_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[4][2]~60_combout\);

-- Location: FF_X108_Y38_N21
\dm|data_regs[4][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[4][2]~60_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[4][2]~q\);

-- Location: FF_X112_Y35_N5
\dm|data_regs[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[2]~14_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[0][2]~q\);

-- Location: LCCOMB_X113_Y39_N24
\dm|data_regs[6][2]~61\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][2]~61_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[6][2]~61_combout\);

-- Location: LCCOMB_X114_Y39_N8
\dm|data_regs[6][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][2]~feeder_combout\ = \dm|data_regs[6][2]~61_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \dm|data_regs[6][2]~61_combout\,
	combout => \dm|data_regs[6][2]~feeder_combout\);

-- Location: FF_X114_Y39_N9
\dm|data_regs[6][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[6][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[6][2]~q\);

-- Location: LCCOMB_X109_Y36_N4
\dm|data_regs[2][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[2][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[2][2]~feeder_combout\);

-- Location: FF_X109_Y36_N5
\dm|data_regs[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[2][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[2][2]~q\);

-- Location: LCCOMB_X112_Y35_N10
\dm|Mux13~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~14_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|data_regs[6][2]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((!\dm|data_regs[2][2]~q\))))) # 
-- (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[6][2]~q\,
	datab => \dm|data_regs[2][2]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~14_combout\);

-- Location: LCCOMB_X112_Y35_N4
\dm|Mux13~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~15_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((!\dm|Mux13~14_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux13~14_combout\ & (!\dm|data_regs[4][2]~q\)) # (!\dm|Mux13~14_combout\ & 
-- ((\dm|data_regs[0][2]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[4][2]~q\,
	datab => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datac => \dm|data_regs[0][2]~q\,
	datad => \dm|Mux13~14_combout\,
	combout => \dm|Mux13~15_combout\);

-- Location: LCCOMB_X109_Y38_N14
\dm|data_regs[7][2]~59\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[7][2]~59_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[7][2]~59_combout\);

-- Location: FF_X109_Y38_N15
\dm|data_regs[7][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[7][2]~59_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[7][2]~q\);

-- Location: LCCOMB_X110_Y38_N14
\dm|data_regs[5][2]~58\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[5][2]~58_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[5][2]~58_combout\);

-- Location: FF_X110_Y38_N15
\dm|data_regs[5][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[5][2]~58_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[5][2]~q\);

-- Location: LCCOMB_X107_Y36_N28
\dm|data_regs[3][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[3][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[3][2]~feeder_combout\);

-- Location: FF_X107_Y36_N29
\dm|data_regs[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[3][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[3][2]~q\);

-- Location: FF_X113_Y36_N29
\dm|data_regs[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[2]~14_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[1][2]~q\);

-- Location: LCCOMB_X113_Y36_N28
\dm|Mux13~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~12_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[3][2]~q\) # ((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\dm|data_regs[1][2]~q\ & 
-- !\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[3][2]~q\,
	datab => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datac => \dm|data_regs[1][2]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~12_combout\);

-- Location: LCCOMB_X112_Y35_N6
\dm|Mux13~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~13_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux13~12_combout\ & (!\dm|data_regs[7][2]~q\)) # (!\dm|Mux13~12_combout\ & ((!\dm|data_regs[5][2]~q\))))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux13~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datab => \dm|data_regs[7][2]~q\,
	datac => \dm|data_regs[5][2]~q\,
	datad => \dm|Mux13~12_combout\,
	combout => \dm|Mux13~13_combout\);

-- Location: LCCOMB_X112_Y35_N28
\dm|Mux13~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~16_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\) # ((\dm|Mux13~13_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|Mux13~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux13~15_combout\,
	datad => \dm|Mux13~13_combout\,
	combout => \dm|Mux13~16_combout\);

-- Location: LCCOMB_X112_Y35_N26
\dm|Mux13~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux13~16_combout\ & (\dm|Mux13~18_combout\)) # (!\dm|Mux13~16_combout\ & ((\dm|Mux13~11_combout\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux13~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux13~18_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux13~11_combout\,
	datad => \dm|Mux13~16_combout\,
	combout => \dm|Mux13~19_combout\);

-- Location: LCCOMB_X113_Y40_N16
\dm|data_regs[31][2]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[31][2]~55_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[31][2]~55_combout\);

-- Location: FF_X113_Y40_N17
\dm|data_regs[31][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[31][2]~55_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[31][2]~q\);

-- Location: FF_X113_Y39_N9
\dm|data_regs[27][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[2]~14_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[27][2]~q\);

-- Location: LCCOMB_X114_Y40_N12
\dm|data_regs[26][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[26][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[26][2]~feeder_combout\);

-- Location: FF_X114_Y40_N13
\dm|data_regs[26][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[26][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[26][2]~q\);

-- Location: LCCOMB_X113_Y38_N0
\dm|data_regs[30][2]~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[30][2]~54_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[30][2]~54_combout\);

-- Location: FF_X113_Y38_N1
\dm|data_regs[30][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[30][2]~54_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[30][2]~q\);

-- Location: LCCOMB_X113_Y39_N10
\dm|Mux13~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~7_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((!\dm|data_regs[30][2]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|data_regs[26][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[26][2]~q\,
	datab => \dm|data_regs[30][2]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~7_combout\);

-- Location: LCCOMB_X113_Y39_N8
\dm|Mux13~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~8_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux13~7_combout\ & (!\dm|data_regs[31][2]~q\)) # (!\dm|Mux13~7_combout\ & ((\dm|data_regs[27][2]~q\))))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux13~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[31][2]~q\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \dm|data_regs[27][2]~q\,
	datad => \dm|Mux13~7_combout\,
	combout => \dm|Mux13~8_combout\);

-- Location: LCCOMB_X112_Y40_N24
\dm|data_regs[25][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[25][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[25][2]~feeder_combout\);

-- Location: FF_X112_Y40_N25
\dm|data_regs[25][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[25][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[25][2]~q\);

-- Location: LCCOMB_X109_Y40_N24
\dm|data_regs[29][2]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[29][2]~49_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[29][2]~49_combout\);

-- Location: FF_X109_Y40_N25
\dm|data_regs[29][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[29][2]~49_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[29][2]~q\);

-- Location: LCCOMB_X110_Y40_N22
\dm|data_regs[28][2]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[28][2]~48_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[28][2]~48_combout\);

-- Location: FF_X110_Y40_N23
\dm|data_regs[28][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[28][2]~48_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[28][2]~q\);

-- Location: FF_X111_Y40_N19
\dm|data_regs[24][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[2]~14_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[24][2]~q\);

-- Location: LCCOMB_X111_Y40_N18
\dm|Mux13~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~0_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (!\dm|data_regs[28][2]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|data_regs[24][2]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[28][2]~q\,
	datac => \dm|data_regs[24][2]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~0_combout\);

-- Location: LCCOMB_X111_Y40_N28
\dm|Mux13~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~1_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux13~0_combout\ & ((!\dm|data_regs[29][2]~q\))) # (!\dm|Mux13~0_combout\ & (\dm|data_regs[25][2]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux13~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[25][2]~q\,
	datac => \dm|data_regs[29][2]~q\,
	datad => \dm|Mux13~0_combout\,
	combout => \dm|Mux13~1_combout\);

-- Location: LCCOMB_X110_Y39_N16
\dm|data_regs[21][2]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[21][2]~53_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[21][2]~53_combout\);

-- Location: FF_X110_Y39_N17
\dm|data_regs[21][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[21][2]~53_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[21][2]~q\);

-- Location: FF_X110_Y37_N11
\dm|data_regs[17][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[2]~14_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[17][2]~q\);

-- Location: LCCOMB_X111_Y37_N12
\dm|data_regs[16][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[16][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[16][2]~feeder_combout\);

-- Location: FF_X111_Y37_N13
\dm|data_regs[16][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[16][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[16][2]~q\);

-- Location: LCCOMB_X112_Y39_N4
\dm|data_regs[20][2]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[20][2]~52_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[20][2]~52_combout\);

-- Location: FF_X112_Y39_N5
\dm|data_regs[20][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[20][2]~52_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[20][2]~q\);

-- Location: LCCOMB_X110_Y37_N24
\dm|Mux13~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~4_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((!\dm|data_regs[20][2]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|data_regs[16][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[16][2]~q\,
	datac => \dm|data_regs[20][2]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux13~4_combout\);

-- Location: LCCOMB_X110_Y37_N10
\dm|Mux13~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~5_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux13~4_combout\ & (!\dm|data_regs[21][2]~q\)) # (!\dm|Mux13~4_combout\ & ((\dm|data_regs[17][2]~q\))))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux13~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[21][2]~q\,
	datac => \dm|data_regs[17][2]~q\,
	datad => \dm|Mux13~4_combout\,
	combout => \dm|Mux13~5_combout\);

-- Location: LCCOMB_X112_Y37_N0
\dm|data_regs[19][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[19][2]~feeder_combout\ = \rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[19][2]~feeder_combout\);

-- Location: FF_X112_Y37_N1
\dm|data_regs[19][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[19][2]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[19][2]~q\);

-- Location: LCCOMB_X111_Y39_N6
\dm|data_regs[23][2]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[23][2]~51_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[23][2]~51_combout\);

-- Location: FF_X111_Y39_N7
\dm|data_regs[23][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[23][2]~51_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[23][2]~q\);

-- Location: LCCOMB_X109_Y39_N8
\dm|data_regs[22][2]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[22][2]~50_combout\ = !\rf|RD2[2]~14_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[2]~14_combout\,
	combout => \dm|data_regs[22][2]~50_combout\);

-- Location: FF_X109_Y39_N9
\dm|data_regs[22][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[22][2]~50_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[22][2]~q\);

-- Location: FF_X112_Y38_N17
\dm|data_regs[18][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[2]~14_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[18][2]~q\);

-- Location: LCCOMB_X112_Y38_N16
\dm|Mux13~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~2_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)) # (!\dm|data_regs[22][2]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\dm|data_regs[18][2]~q\ & 
-- !\alu|Add0|auto_generated|result_int[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[22][2]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[18][2]~q\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux13~2_combout\);

-- Location: LCCOMB_X112_Y35_N20
\dm|Mux13~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~3_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux13~2_combout\ & ((!\dm|data_regs[23][2]~q\))) # (!\dm|Mux13~2_combout\ & (\dm|data_regs[19][2]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux13~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[19][2]~q\,
	datab => \dm|data_regs[23][2]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \dm|Mux13~2_combout\,
	combout => \dm|Mux13~3_combout\);

-- Location: LCCOMB_X112_Y35_N18
\dm|Mux13~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~6_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[2]~4_combout\)) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- ((\dm|Mux13~3_combout\))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (\dm|Mux13~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datac => \dm|Mux13~5_combout\,
	datad => \dm|Mux13~3_combout\,
	combout => \dm|Mux13~6_combout\);

-- Location: LCCOMB_X112_Y35_N16
\dm|Mux13~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~9_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux13~6_combout\ & (\dm|Mux13~8_combout\)) # (!\dm|Mux13~6_combout\ & ((\dm|Mux13~1_combout\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux13~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux13~8_combout\,
	datac => \dm|Mux13~1_combout\,
	datad => \dm|Mux13~6_combout\,
	combout => \dm|Mux13~9_combout\);

-- Location: LCCOMB_X112_Y35_N24
\dm|Mux13~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux13~20_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux13~9_combout\))) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux13~19_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datac => \dm|Mux13~19_combout\,
	datad => \dm|Mux13~9_combout\,
	combout => \dm|Mux13~20_combout\);

-- Location: LCCOMB_X111_Y35_N30
\m_mr|MemtoReg_out[2]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[2]~8_combout\ = (\cu|Decoder0~5_combout\ & ((\dm|Mux13~20_combout\))) # (!\cu|Decoder0~5_combout\ & (\alu|Add0|auto_generated|result_int[3]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \dm|Mux13~20_combout\,
	combout => \m_mr|MemtoReg_out[2]~8_combout\);

-- Location: FF_X110_Y36_N21
\rf|rf_regs[10][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[2]~8_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[10][7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[10][2]~q\);

-- Location: LCCOMB_X110_Y36_N20
\rf|Mux21~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux21~0_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[10][2]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[10][2]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux21~0_combout\);

-- Location: LCCOMB_X111_Y35_N16
\rf|Mux21~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux21~4_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[2][2]~q\ & ((!\im|internal_addr~1_combout\) # (!\im|Equal1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~0_combout\,
	datab => \im|Equal1~0_combout\,
	datac => \im|internal_addr~1_combout\,
	datad => \rf|rf_regs[2][2]~q\,
	combout => \rf|Mux21~4_combout\);

-- Location: LCCOMB_X112_Y36_N4
\rf|RD2[2]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[2]~12_combout\ = (\cu|Decoder0~5_combout\ & (\rf|Mux21~0_combout\)) # (!\cu|Decoder0~5_combout\ & ((\rf|Mux21~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \cu|Decoder0~5_combout\,
	datac => \rf|Mux21~0_combout\,
	datad => \rf|Mux21~4_combout\,
	combout => \rf|RD2[2]~12_combout\);

-- Location: FF_X111_Y34_N27
\rf|rf_regs[8][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[2]~8_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[8][7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[8][2]~q\);

-- Location: LCCOMB_X111_Y34_N26
\rf|Mux21~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux21~1_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[8][2]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[8][2]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux21~1_combout\);

-- Location: FF_X110_Y35_N7
\rf|rf_regs[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[2]~8_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[3][7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[3][2]~q\);

-- Location: LCCOMB_X110_Y35_N6
\rf|Mux21~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux21~3_combout\ = (\rf|rf_regs[3][2]~q\ & (((\im|Equal1~0_combout\ & \im|internal_addr~1_combout\)) # (!\im|instruction~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|internal_addr~1_combout\,
	datac => \rf|rf_regs[3][2]~q\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux21~3_combout\);

-- Location: LCCOMB_X112_Y36_N18
\rf|RD2[2]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[2]~13_combout\ = (\im|instruction[17]~2_combout\ & (!\cu|Decoder0~5_combout\ & ((\rf|Mux21~3_combout\)))) # (!\im|instruction[17]~2_combout\ & (\cu|Decoder0~5_combout\ & (\rf|Mux21~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction[17]~2_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \rf|Mux21~1_combout\,
	datad => \rf|Mux21~3_combout\,
	combout => \rf|RD2[2]~13_combout\);

-- Location: LCCOMB_X112_Y36_N24
\rf|RD2[2]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[2]~14_combout\ = (\rf|RD2[0]~8_combout\ & ((\rf|RD2[2]~13_combout\) # ((\im|instruction[17]~2_combout\ & \rf|RD2[2]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction[17]~2_combout\,
	datab => \rf|RD2[0]~8_combout\,
	datac => \rf|RD2[2]~12_combout\,
	datad => \rf|RD2[2]~13_combout\,
	combout => \rf|RD2[2]~14_combout\);

-- Location: LCCOMB_X111_Y36_N6
\alu|Add0|auto_generated|_~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~5_combout\ = \cu|ALUControl[2]~0_combout\ $ (((\cu|Decoder0~5_combout\) # ((!\cu|Decoder0~4_combout\ & \rf|RD2[2]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|ALUControl[2]~0_combout\,
	datab => \cu|Decoder0~4_combout\,
	datac => \cu|Decoder0~5_combout\,
	datad => \rf|RD2[2]~14_combout\,
	combout => \alu|Add0|auto_generated|_~5_combout\);

-- Location: LCCOMB_X111_Y36_N20
\alu|Add0|auto_generated|result_int[4]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[4]~8_combout\ = ((\rf|RD1[3]~0_combout\ $ (\alu|Add0|auto_generated|_~4_combout\ $ (!\alu|Add0|auto_generated|result_int[3]~7\)))) # (GND)
-- \alu|Add0|auto_generated|result_int[4]~9\ = CARRY((\rf|RD1[3]~0_combout\ & ((\alu|Add0|auto_generated|_~4_combout\) # (!\alu|Add0|auto_generated|result_int[3]~7\))) # (!\rf|RD1[3]~0_combout\ & (\alu|Add0|auto_generated|_~4_combout\ & 
-- !\alu|Add0|auto_generated|result_int[3]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \rf|RD1[3]~0_combout\,
	datab => \alu|Add0|auto_generated|_~4_combout\,
	datad => VCC,
	cin => \alu|Add0|auto_generated|result_int[3]~7\,
	combout => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	cout => \alu|Add0|auto_generated|result_int[4]~9\);

-- Location: LCCOMB_X110_Y33_N8
\m_mr|MemtoReg_out[3]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[3]~6_combout\ = (\cu|Decoder0~5_combout\ & ((!\alu|Add0|auto_generated|result_int[5]~10_combout\))) # (!\cu|Decoder0~5_combout\ & (\alu|Add0|auto_generated|result_int[4]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \m_mr|MemtoReg_out[3]~6_combout\);

-- Location: LCCOMB_X113_Y34_N20
\dm|data_regs[11][3]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[11][3]~44_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[11][3]~44_combout\);

-- Location: FF_X113_Y34_N21
\dm|data_regs[11][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[11][3]~44_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[11][3]~q\);

-- Location: LCCOMB_X111_Y33_N26
\dm|data_regs[15][3]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[15][3]~47_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[15][3]~47_combout\);

-- Location: FF_X111_Y33_N27
\dm|data_regs[15][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[15][3]~47_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[15][3]~q\);

-- Location: LCCOMB_X114_Y35_N26
\dm|data_regs[10][3]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[10][3]~46_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[10][3]~46_combout\);

-- Location: FF_X114_Y35_N27
\dm|data_regs[10][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[10][3]~46_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[10][3]~q\);

-- Location: LCCOMB_X114_Y37_N30
\dm|data_regs[14][3]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[14][3]~45_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[14][3]~45_combout\);

-- Location: FF_X114_Y37_N31
\dm|data_regs[14][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[14][3]~45_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[14][3]~q\);

-- Location: LCCOMB_X110_Y33_N18
\dm|Mux12~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~17_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((!\dm|data_regs[14][3]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (!\dm|data_regs[10][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[10][3]~q\,
	datab => \dm|data_regs[14][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux12~17_combout\);

-- Location: LCCOMB_X110_Y33_N16
\dm|Mux12~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~18_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux12~17_combout\ & ((!\dm|data_regs[15][3]~q\))) # (!\dm|Mux12~17_combout\ & (!\dm|data_regs[11][3]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux12~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[11][3]~q\,
	datab => \dm|data_regs[15][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \dm|Mux12~17_combout\,
	combout => \dm|Mux12~18_combout\);

-- Location: LCCOMB_X112_Y36_N10
\dm|data_regs[9][3]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[9][3]~40_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[9][3]~40_combout\);

-- Location: FF_X112_Y36_N11
\dm|data_regs[9][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[9][3]~40_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[9][3]~q\);

-- Location: LCCOMB_X113_Y37_N6
\dm|data_regs[13][3]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[13][3]~43_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[13][3]~43_combout\);

-- Location: FF_X113_Y37_N7
\dm|data_regs[13][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[13][3]~43_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[13][3]~q\);

-- Location: LCCOMB_X114_Y38_N26
\dm|data_regs[12][3]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[12][3]~41_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[12][3]~41_combout\);

-- Location: FF_X114_Y38_N27
\dm|data_regs[12][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[12][3]~41_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[12][3]~q\);

-- Location: LCCOMB_X114_Y36_N18
\dm|data_regs[8][3]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[8][3]~42_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[8][3]~42_combout\);

-- Location: FF_X114_Y36_N19
\dm|data_regs[8][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[8][3]~42_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[8][3]~q\);

-- Location: LCCOMB_X110_Y33_N0
\dm|Mux12~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~10_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (!\dm|data_regs[12][3]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((!\dm|data_regs[8][3]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[12][3]~q\,
	datab => \dm|data_regs[8][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux12~10_combout\);

-- Location: LCCOMB_X110_Y33_N14
\dm|Mux12~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~11_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux12~10_combout\ & ((!\dm|data_regs[13][3]~q\))) # (!\dm|Mux12~10_combout\ & (!\dm|data_regs[9][3]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux12~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[9][3]~q\,
	datab => \dm|data_regs[13][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \dm|Mux12~10_combout\,
	combout => \dm|Mux12~11_combout\);

-- Location: LCCOMB_X113_Y36_N2
\dm|data_regs[1][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[1][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[1][3]~feeder_combout\);

-- Location: FF_X113_Y36_N3
\dm|data_regs[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[1][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[1][3]~q\);

-- Location: LCCOMB_X110_Y38_N28
\dm|data_regs[5][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[5][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[5][3]~feeder_combout\);

-- Location: FF_X110_Y38_N29
\dm|data_regs[5][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[5][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[5][3]~q\);

-- Location: FF_X108_Y36_N23
\dm|data_regs[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[3]~11_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[0][3]~q\);

-- Location: LCCOMB_X108_Y38_N30
\dm|data_regs[4][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[4][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[4][3]~feeder_combout\);

-- Location: FF_X108_Y38_N31
\dm|data_regs[4][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[4][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[4][3]~q\);

-- Location: LCCOMB_X110_Y33_N20
\dm|Mux12~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~14_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((\dm|data_regs[4][3]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|data_regs[0][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[0][3]~q\,
	datab => \dm|data_regs[4][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux12~14_combout\);

-- Location: LCCOMB_X110_Y33_N26
\dm|Mux12~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~15_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux12~14_combout\ & ((\dm|data_regs[5][3]~q\))) # (!\dm|Mux12~14_combout\ & (\dm|data_regs[1][3]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux12~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[1][3]~q\,
	datab => \dm|data_regs[5][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \dm|Mux12~14_combout\,
	combout => \dm|Mux12~15_combout\);

-- Location: LCCOMB_X107_Y36_N2
\dm|data_regs[3][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[3][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[3][3]~feeder_combout\);

-- Location: FF_X107_Y36_N3
\dm|data_regs[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[3][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[3][3]~q\);

-- Location: LCCOMB_X109_Y38_N24
\dm|data_regs[7][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[7][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[7][3]~feeder_combout\);

-- Location: FF_X109_Y38_N25
\dm|data_regs[7][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[7][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[7][3]~q\);

-- Location: LCCOMB_X114_Y39_N26
\dm|data_regs[6][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[6][3]~feeder_combout\);

-- Location: FF_X114_Y39_N27
\dm|data_regs[6][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[6][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[6][3]~q\);

-- Location: FF_X109_Y36_N1
\dm|data_regs[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[3]~11_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[2][3]~q\);

-- Location: LCCOMB_X109_Y36_N0
\dm|Mux12~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~12_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (\dm|data_regs[6][3]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|data_regs[2][3]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[6][3]~q\,
	datac => \dm|data_regs[2][3]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux12~12_combout\);

-- Location: LCCOMB_X109_Y36_N14
\dm|Mux12~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~13_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux12~12_combout\ & ((\dm|data_regs[7][3]~q\))) # (!\dm|Mux12~12_combout\ & (\dm|data_regs[3][3]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux12~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[3][3]~q\,
	datab => \dm|data_regs[7][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \dm|Mux12~12_combout\,
	combout => \dm|Mux12~13_combout\);

-- Location: LCCOMB_X110_Y33_N12
\dm|Mux12~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~16_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[2]~4_combout\)) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- ((\dm|Mux12~13_combout\))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (\dm|Mux12~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datac => \dm|Mux12~15_combout\,
	datad => \dm|Mux12~13_combout\,
	combout => \dm|Mux12~16_combout\);

-- Location: LCCOMB_X110_Y33_N30
\dm|Mux12~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux12~16_combout\ & (\dm|Mux12~18_combout\)) # (!\dm|Mux12~16_combout\ & ((\dm|Mux12~11_combout\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux12~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux12~18_combout\,
	datac => \dm|Mux12~11_combout\,
	datad => \dm|Mux12~16_combout\,
	combout => \dm|Mux12~19_combout\);

-- Location: LCCOMB_X113_Y38_N30
\dm|data_regs[30][3]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[30][3]~36_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[30][3]~36_combout\);

-- Location: FF_X113_Y38_N31
\dm|data_regs[30][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[30][3]~36_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[30][3]~q\);

-- Location: LCCOMB_X113_Y40_N18
\dm|data_regs[31][3]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[31][3]~39_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[31][3]~39_combout\);

-- Location: FF_X113_Y40_N19
\dm|data_regs[31][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[31][3]~39_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[31][3]~q\);

-- Location: LCCOMB_X110_Y40_N12
\dm|data_regs[28][3]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[28][3]~38_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[28][3]~38_combout\);

-- Location: FF_X110_Y40_N13
\dm|data_regs[28][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[28][3]~38_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[28][3]~q\);

-- Location: LCCOMB_X109_Y40_N18
\dm|data_regs[29][3]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[29][3]~37_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[29][3]~37_combout\);

-- Location: FF_X109_Y40_N19
\dm|data_regs[29][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[29][3]~37_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[29][3]~q\);

-- Location: LCCOMB_X109_Y36_N6
\dm|Mux12~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~7_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\) # (!\dm|data_regs[29][3]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (!\dm|data_regs[28][3]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[28][3]~q\,
	datac => \dm|data_regs[29][3]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux12~7_combout\);

-- Location: LCCOMB_X110_Y33_N4
\dm|Mux12~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~8_combout\ = (\dm|Mux12~7_combout\ & (((!\alu|Add0|auto_generated|result_int[2]~4_combout\) # (!\dm|data_regs[31][3]~q\)))) # (!\dm|Mux12~7_combout\ & (!\dm|data_regs[30][3]~q\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[30][3]~q\,
	datab => \dm|data_regs[31][3]~q\,
	datac => \dm|Mux12~7_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux12~8_combout\);

-- Location: LCCOMB_X114_Y40_N14
\dm|data_regs[26][3]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[26][3]~32_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[26][3]~32_combout\);

-- Location: FF_X114_Y40_N15
\dm|data_regs[26][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[26][3]~32_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[26][3]~q\);

-- Location: LCCOMB_X113_Y39_N22
\dm|data_regs[27][3]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[27][3]~35_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[27][3]~35_combout\);

-- Location: FF_X113_Y39_N23
\dm|data_regs[27][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[27][3]~35_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[27][3]~q\);

-- Location: LCCOMB_X111_Y40_N0
\dm|data_regs[24][3]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[24][3]~34_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[24][3]~34_combout\);

-- Location: FF_X111_Y40_N1
\dm|data_regs[24][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[24][3]~34_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[24][3]~q\);

-- Location: LCCOMB_X112_Y40_N30
\dm|data_regs[25][3]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[25][3]~33_combout\ = !\rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[25][3]~33_combout\);

-- Location: FF_X112_Y40_N31
\dm|data_regs[25][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[25][3]~33_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[25][3]~q\);

-- Location: LCCOMB_X111_Y40_N30
\dm|Mux12~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~0_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\) # (!\dm|data_regs[25][3]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (!\dm|data_regs[24][3]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[24][3]~q\,
	datac => \dm|data_regs[25][3]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux12~0_combout\);

-- Location: LCCOMB_X111_Y40_N12
\dm|Mux12~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~1_combout\ = (\dm|Mux12~0_combout\ & (((!\alu|Add0|auto_generated|result_int[2]~4_combout\) # (!\dm|data_regs[27][3]~q\)))) # (!\dm|Mux12~0_combout\ & (!\dm|data_regs[26][3]~q\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[26][3]~q\,
	datab => \dm|data_regs[27][3]~q\,
	datac => \dm|Mux12~0_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux12~1_combout\);

-- Location: LCCOMB_X112_Y37_N26
\dm|data_regs[19][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[19][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[19][3]~feeder_combout\);

-- Location: FF_X112_Y37_N27
\dm|data_regs[19][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[19][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[19][3]~q\);

-- Location: LCCOMB_X112_Y38_N2
\dm|data_regs[18][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[18][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[18][3]~feeder_combout\);

-- Location: FF_X112_Y38_N3
\dm|data_regs[18][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[18][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[18][3]~q\);

-- Location: LCCOMB_X110_Y37_N12
\dm|data_regs[17][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[17][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[17][3]~feeder_combout\);

-- Location: FF_X110_Y37_N13
\dm|data_regs[17][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[17][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[17][3]~q\);

-- Location: LCCOMB_X111_Y37_N18
\dm|data_regs[16][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[16][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[16][3]~feeder_combout\);

-- Location: FF_X111_Y37_N19
\dm|data_regs[16][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[16][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[16][3]~q\);

-- Location: LCCOMB_X110_Y37_N18
\dm|Mux12~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~4_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (\dm|data_regs[17][3]~q\)) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[16][3]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[17][3]~q\,
	datab => \dm|data_regs[16][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux12~4_combout\);

-- Location: LCCOMB_X110_Y37_N0
\dm|Mux12~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~5_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux12~4_combout\ & (\dm|data_regs[19][3]~q\)) # (!\dm|Mux12~4_combout\ & ((\dm|data_regs[18][3]~q\))))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux12~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[19][3]~q\,
	datab => \dm|data_regs[18][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux12~4_combout\,
	combout => \dm|Mux12~5_combout\);

-- Location: LCCOMB_X109_Y39_N2
\dm|data_regs[22][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[22][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[22][3]~feeder_combout\);

-- Location: FF_X109_Y39_N3
\dm|data_regs[22][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[22][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[22][3]~q\);

-- Location: FF_X111_Y39_N17
\dm|data_regs[23][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[3]~11_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[23][3]~q\);

-- Location: FF_X110_Y39_N15
\dm|data_regs[21][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[3]~11_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[21][3]~q\);

-- Location: LCCOMB_X112_Y39_N18
\dm|data_regs[20][3]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[20][3]~feeder_combout\ = \rf|RD2[3]~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[3]~11_combout\,
	combout => \dm|data_regs[20][3]~feeder_combout\);

-- Location: FF_X112_Y39_N19
\dm|data_regs[20][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[20][3]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[20][3]~q\);

-- Location: LCCOMB_X111_Y39_N10
\dm|Mux12~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~2_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (\dm|data_regs[21][3]~q\)) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[20][3]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[21][3]~q\,
	datab => \dm|data_regs[20][3]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux12~2_combout\);

-- Location: LCCOMB_X111_Y39_N16
\dm|Mux12~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~3_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux12~2_combout\ & ((\dm|data_regs[23][3]~q\))) # (!\dm|Mux12~2_combout\ & (\dm|data_regs[22][3]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux12~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datab => \dm|data_regs[22][3]~q\,
	datac => \dm|data_regs[23][3]~q\,
	datad => \dm|Mux12~2_combout\,
	combout => \dm|Mux12~3_combout\);

-- Location: LCCOMB_X110_Y33_N10
\dm|Mux12~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~6_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[3]~6_combout\)) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((\dm|Mux12~3_combout\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|Mux12~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|Mux12~5_combout\,
	datad => \dm|Mux12~3_combout\,
	combout => \dm|Mux12~6_combout\);

-- Location: LCCOMB_X110_Y33_N6
\dm|Mux12~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~9_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux12~6_combout\ & (\dm|Mux12~8_combout\)) # (!\dm|Mux12~6_combout\ & ((\dm|Mux12~1_combout\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux12~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux12~8_combout\,
	datac => \dm|Mux12~1_combout\,
	datad => \dm|Mux12~6_combout\,
	combout => \dm|Mux12~9_combout\);

-- Location: LCCOMB_X110_Y33_N22
\m_mr|MemtoReg_out[3]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[3]~7_combout\ = (\cu|Decoder0~5_combout\ & ((\m_mr|MemtoReg_out[3]~6_combout\ & (\dm|Mux12~19_combout\)) # (!\m_mr|MemtoReg_out[3]~6_combout\ & ((\dm|Mux12~9_combout\))))) # (!\cu|Decoder0~5_combout\ & 
-- (\m_mr|MemtoReg_out[3]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datab => \m_mr|MemtoReg_out[3]~6_combout\,
	datac => \dm|Mux12~19_combout\,
	datad => \dm|Mux12~9_combout\,
	combout => \m_mr|MemtoReg_out[3]~7_combout\);

-- Location: FF_X110_Y33_N25
\rf|rf_regs[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[3]~7_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[2][7]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[2][3]~q\);

-- Location: LCCOMB_X110_Y33_N24
\rf|RD1[3]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD1[3]~0_combout\ = (\im|instruction[14]~3_combout\ & (\m_rd|WriteReg[1]~1_combout\ & (\rf|rf_regs[2][3]~q\ & \im|instruction~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction[14]~3_combout\,
	datab => \m_rd|WriteReg[1]~1_combout\,
	datac => \rf|rf_regs[2][3]~q\,
	datad => \im|instruction~1_combout\,
	combout => \rf|RD1[3]~0_combout\);

-- Location: LCCOMB_X111_Y36_N22
\alu|Add0|auto_generated|result_int[5]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[5]~10_combout\ = (\alu|Add0|auto_generated|_~8_combout\ & ((\rf|RD1[4]~4_combout\ & (\alu|Add0|auto_generated|result_int[4]~9\ & VCC)) # (!\rf|RD1[4]~4_combout\ & (!\alu|Add0|auto_generated|result_int[4]~9\)))) # 
-- (!\alu|Add0|auto_generated|_~8_combout\ & ((\rf|RD1[4]~4_combout\ & (!\alu|Add0|auto_generated|result_int[4]~9\)) # (!\rf|RD1[4]~4_combout\ & ((\alu|Add0|auto_generated|result_int[4]~9\) # (GND)))))
-- \alu|Add0|auto_generated|result_int[5]~11\ = CARRY((\alu|Add0|auto_generated|_~8_combout\ & (!\rf|RD1[4]~4_combout\ & !\alu|Add0|auto_generated|result_int[4]~9\)) # (!\alu|Add0|auto_generated|_~8_combout\ & ((!\alu|Add0|auto_generated|result_int[4]~9\) # 
-- (!\rf|RD1[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|_~8_combout\,
	datab => \rf|RD1[4]~4_combout\,
	datad => VCC,
	cin => \alu|Add0|auto_generated|result_int[4]~9\,
	combout => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	cout => \alu|Add0|auto_generated|result_int[5]~11\);

-- Location: LCCOMB_X109_Y40_N16
\dm|data_regs[29][4]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[29][4]~28_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[29][4]~28_combout\);

-- Location: FF_X109_Y40_N17
\dm|data_regs[29][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[29][4]~28_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[29][4]~q\);

-- Location: LCCOMB_X113_Y40_N12
\dm|data_regs[31][4]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[31][4]~31_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[31][4]~31_combout\);

-- Location: FF_X113_Y40_N13
\dm|data_regs[31][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[31][4]~31_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[31][4]~q\);

-- Location: LCCOMB_X112_Y39_N24
\dm|data_regs[27][4]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[27][4]~29_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[27][4]~29_combout\);

-- Location: LCCOMB_X113_Y39_N4
\dm|data_regs[27][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[27][4]~feeder_combout\ = \dm|data_regs[27][4]~29_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \dm|data_regs[27][4]~29_combout\,
	combout => \dm|data_regs[27][4]~feeder_combout\);

-- Location: FF_X113_Y39_N5
\dm|data_regs[27][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[27][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[27][4]~q\);

-- Location: LCCOMB_X112_Y40_N28
\dm|data_regs[25][4]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[25][4]~30_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[25][4]~30_combout\);

-- Location: FF_X112_Y40_N29
\dm|data_regs[25][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[25][4]~30_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[25][4]~q\);

-- Location: LCCOMB_X113_Y36_N22
\dm|Mux11~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~7_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)) # (!\dm|data_regs[27][4]~q\))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((!\dm|data_regs[25][4]~q\ & 
-- !\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[27][4]~q\,
	datab => \dm|data_regs[25][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux11~7_combout\);

-- Location: LCCOMB_X112_Y36_N30
\dm|Mux11~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~8_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux11~7_combout\ & ((!\dm|data_regs[31][4]~q\))) # (!\dm|Mux11~7_combout\ & (!\dm|data_regs[29][4]~q\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux11~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[29][4]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[31][4]~q\,
	datad => \dm|Mux11~7_combout\,
	combout => \dm|Mux11~8_combout\);

-- Location: LCCOMB_X113_Y38_N24
\dm|data_regs[30][4]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[30][4]~19_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[30][4]~19_combout\);

-- Location: FF_X113_Y38_N25
\dm|data_regs[30][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[30][4]~19_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[30][4]~q\);

-- Location: LCCOMB_X110_Y40_N14
\dm|data_regs[28][4]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[28][4]~16_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[28][4]~16_combout\);

-- Location: FF_X110_Y40_N15
\dm|data_regs[28][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[28][4]~16_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[28][4]~q\);

-- Location: LCCOMB_X111_Y40_N26
\dm|data_regs[24][4]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[24][4]~18_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[24][4]~18_combout\);

-- Location: FF_X111_Y40_N27
\dm|data_regs[24][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[24][4]~18_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[24][4]~q\);

-- Location: LCCOMB_X114_Y40_N8
\dm|data_regs[26][4]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[26][4]~17_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[26][4]~17_combout\);

-- Location: FF_X114_Y40_N9
\dm|data_regs[26][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[26][4]~17_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[26][4]~q\);

-- Location: LCCOMB_X113_Y36_N16
\dm|Mux11~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~0_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\) # (!\dm|data_regs[26][4]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (!\dm|data_regs[24][4]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[24][4]~q\,
	datab => \dm|data_regs[26][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux11~0_combout\);

-- Location: LCCOMB_X112_Y36_N12
\dm|Mux11~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~1_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux11~0_combout\ & (!\dm|data_regs[30][4]~q\)) # (!\dm|Mux11~0_combout\ & ((!\dm|data_regs[28][4]~q\))))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux11~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[30][4]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[28][4]~q\,
	datad => \dm|Mux11~0_combout\,
	combout => \dm|Mux11~1_combout\);

-- Location: LCCOMB_X109_Y39_N16
\dm|data_regs[22][4]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[22][4]~27_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[22][4]~27_combout\);

-- Location: FF_X109_Y39_N17
\dm|data_regs[22][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[22][4]~27_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[22][4]~q\);

-- Location: LCCOMB_X112_Y39_N16
\dm|data_regs[20][4]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[20][4]~24_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[20][4]~24_combout\);

-- Location: FF_X112_Y39_N17
\dm|data_regs[20][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[20][4]~24_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[20][4]~q\);

-- Location: LCCOMB_X111_Y37_N28
\dm|data_regs[16][4]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[16][4]~26_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[16][4]~26_combout\);

-- Location: FF_X111_Y37_N29
\dm|data_regs[16][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[16][4]~26_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[16][4]~q\);

-- Location: LCCOMB_X112_Y38_N12
\dm|data_regs[18][4]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[18][4]~25_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[18][4]~25_combout\);

-- Location: FF_X112_Y38_N13
\dm|data_regs[18][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[18][4]~25_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[18][4]~q\);

-- Location: LCCOMB_X111_Y35_N0
\dm|Mux11~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~4_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- ((!\dm|data_regs[18][4]~q\))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (!\dm|data_regs[16][4]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[16][4]~q\,
	datab => \dm|data_regs[18][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux11~4_combout\);

-- Location: LCCOMB_X111_Y35_N22
\dm|Mux11~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~5_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux11~4_combout\ & (!\dm|data_regs[22][4]~q\)) # (!\dm|Mux11~4_combout\ & ((!\dm|data_regs[20][4]~q\))))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux11~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[22][4]~q\,
	datab => \dm|data_regs[20][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \dm|Mux11~4_combout\,
	combout => \dm|Mux11~5_combout\);

-- Location: LCCOMB_X110_Y39_N12
\dm|data_regs[21][4]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[21][4]~20_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[21][4]~20_combout\);

-- Location: FF_X110_Y39_N13
\dm|data_regs[21][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[21][4]~20_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[21][4]~q\);

-- Location: LCCOMB_X111_Y39_N20
\dm|data_regs[23][4]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[23][4]~23_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[23][4]~23_combout\);

-- Location: FF_X111_Y39_N21
\dm|data_regs[23][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[23][4]~23_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[23][4]~q\);

-- Location: LCCOMB_X112_Y37_N4
\dm|data_regs[19][4]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[19][4]~21_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[19][4]~21_combout\);

-- Location: FF_X112_Y37_N5
\dm|data_regs[19][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[19][4]~21_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[19][4]~q\);

-- Location: LCCOMB_X110_Y37_N22
\dm|data_regs[17][4]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[17][4]~22_combout\ = !\rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[17][4]~22_combout\);

-- Location: FF_X110_Y37_N23
\dm|data_regs[17][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[17][4]~22_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[17][4]~q\);

-- Location: LCCOMB_X111_Y37_N22
\dm|Mux11~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~2_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)) # (!\dm|data_regs[19][4]~q\))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((!\dm|data_regs[17][4]~q\ & 
-- !\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[19][4]~q\,
	datab => \dm|data_regs[17][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux11~2_combout\);

-- Location: LCCOMB_X111_Y35_N10
\dm|Mux11~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~3_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux11~2_combout\ & ((!\dm|data_regs[23][4]~q\))) # (!\dm|Mux11~2_combout\ & (!\dm|data_regs[21][4]~q\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux11~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[21][4]~q\,
	datab => \dm|data_regs[23][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \dm|Mux11~2_combout\,
	combout => \dm|Mux11~3_combout\);

-- Location: LCCOMB_X111_Y35_N12
\dm|Mux11~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~6_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[4]~8_combout\) # (\dm|Mux11~3_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\dm|Mux11~5_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[4]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux11~5_combout\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Mux11~3_combout\,
	combout => \dm|Mux11~6_combout\);

-- Location: LCCOMB_X111_Y35_N14
\dm|Mux11~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~9_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux11~6_combout\ & (\dm|Mux11~8_combout\)) # (!\dm|Mux11~6_combout\ & ((\dm|Mux11~1_combout\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux11~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux11~8_combout\,
	datac => \dm|Mux11~1_combout\,
	datad => \dm|Mux11~6_combout\,
	combout => \dm|Mux11~9_combout\);

-- Location: LCCOMB_X113_Y34_N2
\dm|data_regs[11][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[11][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[11][4]~feeder_combout\);

-- Location: FF_X113_Y34_N3
\dm|data_regs[11][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[11][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[11][4]~q\);

-- Location: LCCOMB_X114_Y35_N12
\dm|data_regs[10][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[10][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[10][4]~feeder_combout\);

-- Location: FF_X114_Y35_N13
\dm|data_regs[10][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[10][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[10][4]~q\);

-- Location: FF_X112_Y36_N1
\dm|data_regs[9][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[4]~21_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[9][4]~q\);

-- Location: LCCOMB_X114_Y36_N28
\dm|data_regs[8][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[8][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[8][4]~feeder_combout\);

-- Location: FF_X114_Y36_N29
\dm|data_regs[8][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[8][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[8][4]~q\);

-- Location: LCCOMB_X113_Y35_N10
\dm|Mux11~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~10_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (\dm|data_regs[9][4]~q\)) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[8][4]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[9][4]~q\,
	datab => \dm|data_regs[8][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux11~10_combout\);

-- Location: LCCOMB_X113_Y35_N20
\dm|Mux11~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~11_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux11~10_combout\ & (\dm|data_regs[11][4]~q\)) # (!\dm|Mux11~10_combout\ & ((\dm|data_regs[10][4]~q\))))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux11~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[11][4]~q\,
	datab => \dm|data_regs[10][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux11~10_combout\,
	combout => \dm|Mux11~11_combout\);

-- Location: FF_X111_Y33_N13
\dm|data_regs[15][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[4]~21_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[15][4]~q\);

-- Location: LCCOMB_X114_Y37_N28
\dm|data_regs[14][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[14][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[14][4]~feeder_combout\);

-- Location: FF_X114_Y37_N29
\dm|data_regs[14][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[14][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[14][4]~q\);

-- Location: LCCOMB_X113_Y37_N28
\dm|data_regs[13][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[13][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[13][4]~feeder_combout\);

-- Location: FF_X113_Y37_N29
\dm|data_regs[13][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[13][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[13][4]~q\);

-- Location: LCCOMB_X114_Y38_N28
\dm|data_regs[12][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[12][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[12][4]~feeder_combout\);

-- Location: FF_X114_Y38_N29
\dm|data_regs[12][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[12][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[12][4]~q\);

-- Location: LCCOMB_X113_Y35_N2
\dm|Mux11~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~17_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (\dm|data_regs[13][4]~q\)) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[12][4]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[13][4]~q\,
	datab => \dm|data_regs[12][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux11~17_combout\);

-- Location: LCCOMB_X113_Y35_N0
\dm|Mux11~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~18_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux11~17_combout\ & (\dm|data_regs[15][4]~q\)) # (!\dm|Mux11~17_combout\ & ((\dm|data_regs[14][4]~q\))))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux11~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[15][4]~q\,
	datab => \dm|data_regs[14][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux11~17_combout\,
	combout => \dm|Mux11~18_combout\);

-- Location: LCCOMB_X107_Y36_N24
\dm|data_regs[3][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[3][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[3][4]~feeder_combout\);

-- Location: FF_X107_Y36_N25
\dm|data_regs[3][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[3][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[3][4]~q\);

-- Location: LCCOMB_X109_Y36_N8
\dm|data_regs[2][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[2][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[2][4]~feeder_combout\);

-- Location: FF_X109_Y36_N9
\dm|data_regs[2][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[2][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[2][4]~q\);

-- Location: LCCOMB_X108_Y36_N16
\dm|data_regs[0][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[0][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[0][4]~feeder_combout\);

-- Location: FF_X108_Y36_N17
\dm|data_regs[0][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[0][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[0][4]~q\);

-- Location: LCCOMB_X113_Y36_N24
\dm|data_regs[1][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[1][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[1][4]~feeder_combout\);

-- Location: FF_X113_Y36_N25
\dm|data_regs[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[1][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[1][4]~q\);

-- Location: LCCOMB_X109_Y36_N30
\dm|Mux11~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~14_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[1][4]~q\) # (\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\dm|data_regs[0][4]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[0][4]~q\,
	datab => \dm|data_regs[1][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux11~14_combout\);

-- Location: LCCOMB_X109_Y36_N28
\dm|Mux11~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~15_combout\ = (\dm|Mux11~14_combout\ & ((\dm|data_regs[3][4]~q\) # ((!\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\dm|Mux11~14_combout\ & (((\dm|data_regs[2][4]~q\ & \alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[3][4]~q\,
	datab => \dm|data_regs[2][4]~q\,
	datac => \dm|Mux11~14_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux11~15_combout\);

-- Location: LCCOMB_X114_Y39_N28
\dm|data_regs[6][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[6][4]~feeder_combout\);

-- Location: FF_X114_Y39_N29
\dm|data_regs[6][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[6][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[6][4]~q\);

-- Location: LCCOMB_X109_Y38_N30
\dm|data_regs[7][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[7][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[7][4]~feeder_combout\);

-- Location: FF_X109_Y38_N31
\dm|data_regs[7][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[7][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[7][4]~q\);

-- Location: LCCOMB_X110_Y38_N10
\dm|data_regs[5][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[5][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[5][4]~feeder_combout\);

-- Location: FF_X110_Y38_N11
\dm|data_regs[5][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[5][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[5][4]~q\);

-- Location: LCCOMB_X108_Y38_N28
\dm|data_regs[4][4]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[4][4]~feeder_combout\ = \rf|RD2[4]~21_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[4]~21_combout\,
	combout => \dm|data_regs[4][4]~feeder_combout\);

-- Location: FF_X108_Y38_N29
\dm|data_regs[4][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[4][4]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[4][4]~q\);

-- Location: LCCOMB_X110_Y38_N0
\dm|Mux11~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~12_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (\dm|data_regs[5][4]~q\)) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[4][4]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[5][4]~q\,
	datab => \dm|data_regs[4][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux11~12_combout\);

-- Location: LCCOMB_X110_Y38_N6
\dm|Mux11~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~13_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux11~12_combout\ & ((\dm|data_regs[7][4]~q\))) # (!\dm|Mux11~12_combout\ & (\dm|data_regs[6][4]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux11~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[6][4]~q\,
	datab => \dm|data_regs[7][4]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux11~12_combout\,
	combout => \dm|Mux11~13_combout\);

-- Location: LCCOMB_X111_Y35_N28
\dm|Mux11~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~16_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\alu|Add0|auto_generated|result_int[3]~6_combout\)) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((\dm|Mux11~13_combout\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|Mux11~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|Mux11~15_combout\,
	datad => \dm|Mux11~13_combout\,
	combout => \dm|Mux11~16_combout\);

-- Location: LCCOMB_X111_Y35_N6
\dm|Mux11~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux11~16_combout\ & ((\dm|Mux11~18_combout\))) # (!\dm|Mux11~16_combout\ & (\dm|Mux11~11_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux11~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux11~11_combout\,
	datac => \dm|Mux11~18_combout\,
	datad => \dm|Mux11~16_combout\,
	combout => \dm|Mux11~19_combout\);

-- Location: LCCOMB_X111_Y35_N26
\m_mr|MemtoReg_out[4]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[4]~5_combout\ = (\cu|Decoder0~5_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux11~9_combout\)) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux11~19_combout\))))) # (!\cu|Decoder0~5_combout\ 
-- & (\alu|Add0|auto_generated|result_int[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datac => \dm|Mux11~9_combout\,
	datad => \dm|Mux11~19_combout\,
	combout => \m_mr|MemtoReg_out[4]~5_combout\);

-- Location: FF_X110_Y35_N15
\rf|rf_regs[3][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[4]~5_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[3][7]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[3][4]~q\);

-- Location: LCCOMB_X110_Y35_N14
\rf|Mux19~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux19~3_combout\ = (\rf|rf_regs[3][4]~q\ & (((\im|Equal1~0_combout\ & \im|internal_addr~1_combout\)) # (!\im|instruction~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|internal_addr~1_combout\,
	datac => \rf|rf_regs[3][4]~q\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux19~3_combout\);

-- Location: LCCOMB_X111_Y35_N20
\rf|Mux19~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux19~4_combout\ = (\rf|rf_regs[2][4]~q\ & (\im|instruction~0_combout\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|Equal1~0_combout\,
	datac => \rf|rf_regs[2][4]~q\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux19~4_combout\);

-- Location: LCCOMB_X111_Y33_N30
\rf|RD2[4]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[4]~19_combout\ = (\im|instruction[17]~2_combout\ & ((\cu|Decoder0~5_combout\) # ((\rf|Mux19~3_combout\) # (\rf|Mux19~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction[17]~2_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \rf|Mux19~3_combout\,
	datad => \rf|Mux19~4_combout\,
	combout => \rf|RD2[4]~19_combout\);

-- Location: FF_X111_Y34_N21
\rf|rf_regs[8][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[4]~5_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[8][7]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[8][4]~q\);

-- Location: LCCOMB_X111_Y34_N20
\rf|Mux19~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux19~1_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[8][4]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[8][4]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux19~1_combout\);

-- Location: FF_X112_Y33_N5
\rf|rf_regs[10][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[4]~5_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[10][7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[10][4]~q\);

-- Location: LCCOMB_X112_Y33_N4
\rf|Mux19~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux19~0_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[10][4]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[10][4]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux19~0_combout\);

-- Location: LCCOMB_X111_Y33_N16
\rf|RD2[4]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[4]~20_combout\ = (\rf|RD2[4]~19_combout\ & (((\rf|Mux19~0_combout\)) # (!\cu|Decoder0~5_combout\))) # (!\rf|RD2[4]~19_combout\ & (\cu|Decoder0~5_combout\ & (\rf|Mux19~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|RD2[4]~19_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \rf|Mux19~1_combout\,
	datad => \rf|Mux19~0_combout\,
	combout => \rf|RD2[4]~20_combout\);

-- Location: LCCOMB_X111_Y33_N6
\rf|RD2[4]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD2[4]~21_combout\ = (\rf|RD2[0]~8_combout\ & \rf|RD2[4]~20_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rf|RD2[0]~8_combout\,
	datad => \rf|RD2[4]~20_combout\,
	combout => \rf|RD2[4]~21_combout\);

-- Location: LCCOMB_X111_Y33_N4
\alu|Add0|auto_generated|_~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|_~8_combout\ = \cu|ALUControl[2]~0_combout\ $ (((!\cu|Decoder0~4_combout\ & (!\cu|Decoder0~5_combout\ & \rf|RD2[4]~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~4_combout\,
	datab => \cu|Decoder0~5_combout\,
	datac => \cu|ALUControl[2]~0_combout\,
	datad => \rf|RD2[4]~21_combout\,
	combout => \alu|Add0|auto_generated|_~8_combout\);

-- Location: LCCOMB_X111_Y36_N24
\alu|Add0|auto_generated|result_int[6]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[6]~12_combout\ = ((\rf|RD1[5]~7_combout\ $ (\alu|Add0|auto_generated|_~11_combout\ $ (!\alu|Add0|auto_generated|result_int[5]~11\)))) # (GND)
-- \alu|Add0|auto_generated|result_int[6]~13\ = CARRY((\rf|RD1[5]~7_combout\ & ((\alu|Add0|auto_generated|_~11_combout\) # (!\alu|Add0|auto_generated|result_int[5]~11\))) # (!\rf|RD1[5]~7_combout\ & (\alu|Add0|auto_generated|_~11_combout\ & 
-- !\alu|Add0|auto_generated|result_int[5]~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \rf|RD1[5]~7_combout\,
	datab => \alu|Add0|auto_generated|_~11_combout\,
	datad => VCC,
	cin => \alu|Add0|auto_generated|result_int[5]~11\,
	combout => \alu|Add0|auto_generated|result_int[6]~12_combout\,
	cout => \alu|Add0|auto_generated|result_int[6]~13\);

-- Location: LCCOMB_X113_Y39_N6
\dm|data_regs[27][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[27][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[27][5]~feeder_combout\);

-- Location: FF_X113_Y39_N7
\dm|data_regs[27][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[27][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[27][5]~q\);

-- Location: LCCOMB_X113_Y40_N30
\dm|data_regs[31][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[31][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[31][5]~feeder_combout\);

-- Location: FF_X113_Y40_N31
\dm|data_regs[31][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[31][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[31][5]~q\);

-- Location: LCCOMB_X114_Y40_N26
\dm|data_regs[26][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[26][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[26][5]~feeder_combout\);

-- Location: FF_X114_Y40_N27
\dm|data_regs[26][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[26][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[26][5]~q\);

-- Location: LCCOMB_X113_Y38_N22
\dm|data_regs[30][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[30][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[30][5]~feeder_combout\);

-- Location: FF_X113_Y38_N23
\dm|data_regs[30][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[30][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[30][5]~q\);

-- Location: LCCOMB_X112_Y40_N12
\dm|Mux10~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~7_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- ((\dm|data_regs[30][5]~q\))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|data_regs[26][5]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[26][5]~q\,
	datac => \dm|data_regs[30][5]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux10~7_combout\);

-- Location: LCCOMB_X112_Y40_N26
\dm|Mux10~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~8_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux10~7_combout\ & ((\dm|data_regs[31][5]~q\))) # (!\dm|Mux10~7_combout\ & (\dm|data_regs[27][5]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux10~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[27][5]~q\,
	datac => \dm|data_regs[31][5]~q\,
	datad => \dm|Mux10~7_combout\,
	combout => \dm|Mux10~8_combout\);

-- Location: LCCOMB_X112_Y40_N18
\dm|data_regs[25][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[25][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[25][5]~feeder_combout\);

-- Location: FF_X112_Y40_N19
\dm|data_regs[25][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[25][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[25][5]~q\);

-- Location: LCCOMB_X109_Y40_N2
\dm|data_regs[29][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[29][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[29][5]~feeder_combout\);

-- Location: FF_X109_Y40_N3
\dm|data_regs[29][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[29][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[29][5]~q\);

-- Location: LCCOMB_X110_Y40_N28
\dm|data_regs[28][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[28][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[28][5]~feeder_combout\);

-- Location: FF_X110_Y40_N29
\dm|data_regs[28][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[28][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[28][5]~q\);

-- Location: FF_X111_Y40_N3
\dm|data_regs[24][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[5]~30_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[24][5]~q\);

-- Location: LCCOMB_X111_Y40_N2
\dm|Mux10~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~0_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (\dm|data_regs[28][5]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|data_regs[24][5]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[28][5]~q\,
	datac => \dm|data_regs[24][5]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux10~0_combout\);

-- Location: LCCOMB_X111_Y40_N20
\dm|Mux10~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~1_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux10~0_combout\ & ((\dm|data_regs[29][5]~q\))) # (!\dm|Mux10~0_combout\ & (\dm|data_regs[25][5]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux10~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[25][5]~q\,
	datac => \dm|data_regs[29][5]~q\,
	datad => \dm|Mux10~0_combout\,
	combout => \dm|Mux10~1_combout\);

-- Location: LCCOMB_X111_Y39_N30
\dm|data_regs[23][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[23][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[23][5]~feeder_combout\);

-- Location: FF_X111_Y39_N31
\dm|data_regs[23][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[23][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[23][5]~q\);

-- Location: LCCOMB_X112_Y37_N30
\dm|data_regs[19][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[19][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[19][5]~feeder_combout\);

-- Location: FF_X112_Y37_N31
\dm|data_regs[19][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[19][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[19][5]~q\);

-- Location: LCCOMB_X109_Y39_N6
\dm|data_regs[22][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[22][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[22][5]~feeder_combout\);

-- Location: FF_X109_Y39_N7
\dm|data_regs[22][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[22][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[22][5]~q\);

-- Location: LCCOMB_X112_Y38_N30
\dm|data_regs[18][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[18][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[18][5]~feeder_combout\);

-- Location: FF_X112_Y38_N31
\dm|data_regs[18][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[18][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[18][5]~q\);

-- Location: LCCOMB_X112_Y39_N2
\dm|Mux10~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~2_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (\dm|data_regs[22][5]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|data_regs[18][5]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[22][5]~q\,
	datac => \dm|data_regs[18][5]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux10~2_combout\);

-- Location: LCCOMB_X112_Y39_N28
\dm|Mux10~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~3_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux10~2_combout\ & (\dm|data_regs[23][5]~q\)) # (!\dm|Mux10~2_combout\ & ((\dm|data_regs[19][5]~q\))))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux10~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[23][5]~q\,
	datac => \dm|data_regs[19][5]~q\,
	datad => \dm|Mux10~2_combout\,
	combout => \dm|Mux10~3_combout\);

-- Location: LCCOMB_X110_Y39_N30
\dm|data_regs[21][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[21][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[21][5]~feeder_combout\);

-- Location: FF_X110_Y39_N31
\dm|data_regs[21][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[21][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[21][5]~q\);

-- Location: LCCOMB_X110_Y37_N16
\dm|data_regs[17][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[17][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[17][5]~feeder_combout\);

-- Location: FF_X110_Y37_N17
\dm|data_regs[17][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[17][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[17][5]~q\);

-- Location: LCCOMB_X112_Y39_N14
\dm|data_regs[20][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[20][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[20][5]~feeder_combout\);

-- Location: FF_X112_Y39_N15
\dm|data_regs[20][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[20][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[20][5]~q\);

-- Location: FF_X111_Y37_N25
\dm|data_regs[16][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[5]~30_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[16][5]~q\);

-- Location: LCCOMB_X111_Y37_N24
\dm|Mux10~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~4_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (\dm|data_regs[20][5]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|data_regs[16][5]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[20][5]~q\,
	datac => \dm|data_regs[16][5]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux10~4_combout\);

-- Location: LCCOMB_X112_Y38_N0
\dm|Mux10~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~5_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux10~4_combout\ & (\dm|data_regs[21][5]~q\)) # (!\dm|Mux10~4_combout\ & ((\dm|data_regs[17][5]~q\))))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux10~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[21][5]~q\,
	datac => \dm|data_regs[17][5]~q\,
	datad => \dm|Mux10~4_combout\,
	combout => \dm|Mux10~5_combout\);

-- Location: LCCOMB_X112_Y38_N6
\dm|Mux10~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~6_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\) # ((\dm|Mux10~3_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux10~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux10~3_combout\,
	datad => \dm|Mux10~5_combout\,
	combout => \dm|Mux10~6_combout\);

-- Location: LCCOMB_X112_Y38_N8
\dm|Mux10~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~9_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux10~6_combout\ & (\dm|Mux10~8_combout\)) # (!\dm|Mux10~6_combout\ & ((\dm|Mux10~1_combout\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux10~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux10~8_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux10~1_combout\,
	datad => \dm|Mux10~6_combout\,
	combout => \dm|Mux10~9_combout\);

-- Location: LCCOMB_X113_Y37_N30
\dm|data_regs[13][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[13][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[13][5]~feeder_combout\);

-- Location: FF_X113_Y37_N31
\dm|data_regs[13][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[13][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[13][5]~q\);

-- Location: FF_X111_Y33_N15
\dm|data_regs[15][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|RD2[5]~30_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[15][5]~q\);

-- Location: LCCOMB_X113_Y34_N28
\dm|data_regs[11][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[11][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[11][5]~feeder_combout\);

-- Location: FF_X113_Y34_N29
\dm|data_regs[11][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[11][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[11][5]~q\);

-- Location: FF_X112_Y36_N29
\dm|data_regs[9][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[5]~30_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[9][5]~q\);

-- Location: LCCOMB_X112_Y36_N28
\dm|Mux10~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~17_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[11][5]~q\) # ((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\dm|data_regs[9][5]~q\ & 
-- !\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datab => \dm|data_regs[11][5]~q\,
	datac => \dm|data_regs[9][5]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux10~17_combout\);

-- Location: LCCOMB_X112_Y36_N26
\dm|Mux10~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~18_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux10~17_combout\ & ((\dm|data_regs[15][5]~q\))) # (!\dm|Mux10~17_combout\ & (\dm|data_regs[13][5]~q\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux10~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[13][5]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[15][5]~q\,
	datad => \dm|Mux10~17_combout\,
	combout => \dm|Mux10~18_combout\);

-- Location: LCCOMB_X114_Y37_N18
\dm|data_regs[14][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[14][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[14][5]~feeder_combout\);

-- Location: FF_X114_Y37_N19
\dm|data_regs[14][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[14][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[14][5]~q\);

-- Location: LCCOMB_X114_Y38_N22
\dm|data_regs[12][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[12][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[12][5]~feeder_combout\);

-- Location: FF_X114_Y38_N23
\dm|data_regs[12][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[12][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[12][5]~q\);

-- Location: LCCOMB_X114_Y36_N30
\dm|data_regs[8][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[8][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[8][5]~feeder_combout\);

-- Location: FF_X114_Y36_N31
\dm|data_regs[8][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[8][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[8][5]~q\);

-- Location: FF_X114_Y35_N15
\dm|data_regs[10][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[5]~30_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[10][5]~q\);

-- Location: LCCOMB_X113_Y38_N16
\dm|Mux10~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~10_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- ((\dm|data_regs[10][5]~q\))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (\dm|data_regs[8][5]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[8][5]~q\,
	datab => \dm|data_regs[10][5]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux10~10_combout\);

-- Location: LCCOMB_X113_Y38_N14
\dm|Mux10~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~11_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux10~10_combout\ & (\dm|data_regs[14][5]~q\)) # (!\dm|Mux10~10_combout\ & ((\dm|data_regs[12][5]~q\))))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux10~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[14][5]~q\,
	datab => \dm|data_regs[12][5]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \dm|Mux10~10_combout\,
	combout => \dm|Mux10~11_combout\);

-- Location: LCCOMB_X109_Y38_N28
\dm|data_regs[7][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[7][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[7][5]~feeder_combout\);

-- Location: FF_X109_Y38_N29
\dm|data_regs[7][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[7][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[7][5]~q\);

-- Location: LCCOMB_X110_Y38_N8
\dm|data_regs[5][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[5][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[5][5]~feeder_combout\);

-- Location: FF_X110_Y38_N9
\dm|data_regs[5][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[5][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[5][5]~q\);

-- Location: LCCOMB_X107_Y36_N22
\dm|data_regs[3][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[3][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[3][5]~feeder_combout\);

-- Location: FF_X107_Y36_N23
\dm|data_regs[3][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[3][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[3][5]~q\);

-- Location: LCCOMB_X113_Y36_N18
\dm|data_regs[1][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[1][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[1][5]~feeder_combout\);

-- Location: FF_X113_Y36_N19
\dm|data_regs[1][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[1][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[1][5]~q\);

-- Location: LCCOMB_X112_Y38_N18
\dm|Mux10~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~12_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (\dm|data_regs[3][5]~q\)) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[1][5]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[3][5]~q\,
	datab => \dm|data_regs[1][5]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux10~12_combout\);

-- Location: LCCOMB_X112_Y38_N28
\dm|Mux10~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~13_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux10~12_combout\ & (\dm|data_regs[7][5]~q\)) # (!\dm|Mux10~12_combout\ & ((\dm|data_regs[5][5]~q\))))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux10~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[7][5]~q\,
	datab => \dm|data_regs[5][5]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \dm|Mux10~12_combout\,
	combout => \dm|Mux10~13_combout\);

-- Location: LCCOMB_X108_Y38_N26
\dm|data_regs[4][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[4][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[4][5]~feeder_combout\);

-- Location: FF_X108_Y38_N27
\dm|data_regs[4][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[4][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[4][5]~q\);

-- Location: FF_X108_Y36_N9
\dm|data_regs[0][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[5]~30_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[0][5]~q\);

-- Location: LCCOMB_X114_Y39_N14
\dm|data_regs[6][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[6][5]~feeder_combout\);

-- Location: FF_X114_Y39_N15
\dm|data_regs[6][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[6][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[6][5]~q\);

-- Location: LCCOMB_X109_Y36_N10
\dm|data_regs[2][5]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[2][5]~feeder_combout\ = \rf|RD2[5]~30_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[5]~30_combout\,
	combout => \dm|data_regs[2][5]~feeder_combout\);

-- Location: FF_X109_Y36_N11
\dm|data_regs[2][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[2][5]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[2][5]~q\);

-- Location: LCCOMB_X108_Y36_N18
\dm|Mux10~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~14_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & (!\dm|data_regs[6][5]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((!\dm|data_regs[2][5]~q\))))) # 
-- (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[6][5]~q\,
	datab => \dm|data_regs[2][5]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux10~14_combout\);

-- Location: LCCOMB_X108_Y36_N8
\dm|Mux10~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~15_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((!\dm|Mux10~14_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux10~14_combout\ & (\dm|data_regs[4][5]~q\)) # (!\dm|Mux10~14_combout\ & 
-- ((\dm|data_regs[0][5]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datab => \dm|data_regs[4][5]~q\,
	datac => \dm|data_regs[0][5]~q\,
	datad => \dm|Mux10~14_combout\,
	combout => \dm|Mux10~15_combout\);

-- Location: LCCOMB_X112_Y38_N10
\dm|Mux10~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~16_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux10~13_combout\) # ((\alu|Add0|auto_generated|result_int[4]~8_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((!\alu|Add0|auto_generated|result_int[4]~8_combout\ & \dm|Mux10~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|Mux10~13_combout\,
	datac => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datad => \dm|Mux10~15_combout\,
	combout => \dm|Mux10~16_combout\);

-- Location: LCCOMB_X112_Y38_N24
\dm|Mux10~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux10~16_combout\ & (\dm|Mux10~18_combout\)) # (!\dm|Mux10~16_combout\ & ((\dm|Mux10~11_combout\))))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux10~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux10~18_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux10~11_combout\,
	datad => \dm|Mux10~16_combout\,
	combout => \dm|Mux10~19_combout\);

-- Location: LCCOMB_X112_Y38_N26
\dm|Mux10~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux10~20_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux10~9_combout\)) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux10~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datac => \dm|Mux10~9_combout\,
	datad => \dm|Mux10~19_combout\,
	combout => \dm|Mux10~20_combout\);

-- Location: LCCOMB_X111_Y38_N10
\m_mr|MemtoReg_out[5]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[5]~4_combout\ = (\cu|Decoder0~5_combout\ & ((\dm|Mux10~20_combout\))) # (!\cu|Decoder0~5_combout\ & (\alu|Add0|auto_generated|result_int[6]~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datac => \alu|Add0|auto_generated|result_int[6]~12_combout\,
	datad => \dm|Mux10~20_combout\,
	combout => \m_mr|MemtoReg_out[5]~4_combout\);

-- Location: FF_X111_Y38_N11
\rf|rf_regs[2][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \m_mr|MemtoReg_out[5]~4_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[2][7]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[2][5]~q\);

-- Location: LCCOMB_X110_Y36_N12
\rf|RD1[5]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD1[5]~7_combout\ = (\im|instruction~1_combout\ & (\im|instruction[14]~3_combout\ & (\m_rd|WriteReg[1]~1_combout\ & \rf|rf_regs[2][5]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~1_combout\,
	datab => \im|instruction[14]~3_combout\,
	datac => \m_rd|WriteReg[1]~1_combout\,
	datad => \rf|rf_regs[2][5]~q\,
	combout => \rf|RD1[5]~7_combout\);

-- Location: LCCOMB_X111_Y36_N26
\alu|Add0|auto_generated|result_int[7]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[7]~14_combout\ = (\rf|RD1[6]~6_combout\ & ((\alu|Add0|auto_generated|_~10_combout\ & (\alu|Add0|auto_generated|result_int[6]~13\ & VCC)) # (!\alu|Add0|auto_generated|_~10_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[6]~13\)))) # (!\rf|RD1[6]~6_combout\ & ((\alu|Add0|auto_generated|_~10_combout\ & (!\alu|Add0|auto_generated|result_int[6]~13\)) # (!\alu|Add0|auto_generated|_~10_combout\ & 
-- ((\alu|Add0|auto_generated|result_int[6]~13\) # (GND)))))
-- \alu|Add0|auto_generated|result_int[7]~15\ = CARRY((\rf|RD1[6]~6_combout\ & (!\alu|Add0|auto_generated|_~10_combout\ & !\alu|Add0|auto_generated|result_int[6]~13\)) # (!\rf|RD1[6]~6_combout\ & ((!\alu|Add0|auto_generated|result_int[6]~13\) # 
-- (!\alu|Add0|auto_generated|_~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \rf|RD1[6]~6_combout\,
	datab => \alu|Add0|auto_generated|_~10_combout\,
	datad => VCC,
	cin => \alu|Add0|auto_generated|result_int[6]~13\,
	combout => \alu|Add0|auto_generated|result_int[7]~14_combout\,
	cout => \alu|Add0|auto_generated|result_int[7]~15\);

-- Location: LCCOMB_X114_Y40_N4
\dm|data_regs[26][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[26][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[26][6]~feeder_combout\);

-- Location: FF_X114_Y40_N5
\dm|data_regs[26][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[26][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[26][6]~q\);

-- Location: LCCOMB_X113_Y39_N28
\dm|data_regs[27][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[27][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[27][6]~feeder_combout\);

-- Location: FF_X113_Y39_N29
\dm|data_regs[27][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[27][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[27][6]~q\);

-- Location: LCCOMB_X111_Y40_N16
\dm|data_regs[24][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[24][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[24][6]~feeder_combout\);

-- Location: FF_X111_Y40_N17
\dm|data_regs[24][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[24][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[24][6]~q\);

-- Location: FF_X112_Y40_N9
\dm|data_regs[25][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[25][6]~q\);

-- Location: LCCOMB_X111_Y38_N16
\dm|Mux9~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~0_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[25][6]~q\) # (\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\dm|data_regs[24][6]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[24][6]~q\,
	datab => \dm|data_regs[25][6]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux9~0_combout\);

-- Location: LCCOMB_X111_Y38_N22
\dm|Mux9~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~1_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux9~0_combout\ & ((\dm|data_regs[27][6]~q\))) # (!\dm|Mux9~0_combout\ & (\dm|data_regs[26][6]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux9~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datab => \dm|data_regs[26][6]~q\,
	datac => \dm|data_regs[27][6]~q\,
	datad => \dm|Mux9~0_combout\,
	combout => \dm|Mux9~1_combout\);

-- Location: FF_X113_Y40_N9
\dm|data_regs[31][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[31][6]~q\);

-- Location: LCCOMB_X113_Y38_N28
\dm|data_regs[30][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[30][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[30][6]~feeder_combout\);

-- Location: FF_X113_Y38_N29
\dm|data_regs[30][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[30][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[30][6]~q\);

-- Location: LCCOMB_X109_Y40_N8
\dm|data_regs[29][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[29][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[29][6]~feeder_combout\);

-- Location: FF_X109_Y40_N9
\dm|data_regs[29][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[29][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[29][6]~q\);

-- Location: LCCOMB_X110_Y40_N26
\dm|data_regs[28][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[28][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[28][6]~feeder_combout\);

-- Location: FF_X110_Y40_N27
\dm|data_regs[28][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[28][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[28][6]~q\);

-- Location: LCCOMB_X111_Y38_N26
\dm|Mux9~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~7_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[29][6]~q\) # ((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[28][6]~q\ & 
-- !\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[29][6]~q\,
	datab => \dm|data_regs[28][6]~q\,
	datac => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux9~7_combout\);

-- Location: LCCOMB_X111_Y38_N4
\dm|Mux9~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~8_combout\ = (\dm|Mux9~7_combout\ & ((\dm|data_regs[31][6]~q\) # ((!\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\dm|Mux9~7_combout\ & (((\dm|data_regs[30][6]~q\ & \alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[31][6]~q\,
	datab => \dm|data_regs[30][6]~q\,
	datac => \dm|Mux9~7_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux9~8_combout\);

-- Location: LCCOMB_X112_Y37_N8
\dm|data_regs[19][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[19][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[19][6]~feeder_combout\);

-- Location: FF_X112_Y37_N9
\dm|data_regs[19][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[19][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[19][6]~q\);

-- Location: LCCOMB_X112_Y38_N4
\dm|data_regs[18][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[18][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[18][6]~feeder_combout\);

-- Location: FF_X112_Y38_N5
\dm|data_regs[18][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[18][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[18][6]~q\);

-- Location: LCCOMB_X111_Y37_N2
\dm|data_regs[16][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[16][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[16][6]~feeder_combout\);

-- Location: FF_X111_Y37_N3
\dm|data_regs[16][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[16][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[16][6]~q\);

-- Location: FF_X110_Y37_N15
\dm|data_regs[17][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[17][6]~q\);

-- Location: LCCOMB_X110_Y37_N28
\dm|Mux9~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~4_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- ((\dm|data_regs[17][6]~q\))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\dm|data_regs[16][6]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[16][6]~q\,
	datab => \dm|data_regs[17][6]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux9~4_combout\);

-- Location: LCCOMB_X110_Y37_N26
\dm|Mux9~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~5_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux9~4_combout\ & (\dm|data_regs[19][6]~q\)) # (!\dm|Mux9~4_combout\ & ((\dm|data_regs[18][6]~q\))))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux9~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[19][6]~q\,
	datab => \dm|data_regs[18][6]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux9~4_combout\,
	combout => \dm|Mux9~5_combout\);

-- Location: LCCOMB_X109_Y39_N20
\dm|data_regs[22][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[22][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[22][6]~feeder_combout\);

-- Location: FF_X109_Y39_N21
\dm|data_regs[22][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[22][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[22][6]~q\);

-- Location: FF_X111_Y39_N23
\dm|data_regs[23][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[23][6]~q\);

-- Location: LCCOMB_X112_Y39_N20
\dm|data_regs[20][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[20][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[20][6]~feeder_combout\);

-- Location: FF_X112_Y39_N21
\dm|data_regs[20][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[20][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[20][6]~q\);

-- Location: LCCOMB_X110_Y39_N24
\dm|data_regs[21][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[21][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[21][6]~feeder_combout\);

-- Location: FF_X110_Y39_N25
\dm|data_regs[21][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[21][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[21][6]~q\);

-- Location: LCCOMB_X111_Y39_N28
\dm|Mux9~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~2_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- ((\dm|data_regs[21][6]~q\))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\dm|data_regs[20][6]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[20][6]~q\,
	datab => \dm|data_regs[21][6]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux9~2_combout\);

-- Location: LCCOMB_X111_Y39_N24
\dm|Mux9~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~3_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|Mux9~2_combout\ & ((\dm|data_regs[23][6]~q\))) # (!\dm|Mux9~2_combout\ & (\dm|data_regs[22][6]~q\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (((\dm|Mux9~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[22][6]~q\,
	datab => \dm|data_regs[23][6]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \dm|Mux9~2_combout\,
	combout => \dm|Mux9~3_combout\);

-- Location: LCCOMB_X111_Y38_N20
\dm|Mux9~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~6_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\) # ((\dm|Mux9~3_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|Mux9~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux9~5_combout\,
	datad => \dm|Mux9~3_combout\,
	combout => \dm|Mux9~6_combout\);

-- Location: LCCOMB_X111_Y38_N14
\dm|Mux9~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~9_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux9~6_combout\ & ((\dm|Mux9~8_combout\))) # (!\dm|Mux9~6_combout\ & (\dm|Mux9~1_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux9~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux9~1_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux9~8_combout\,
	datad => \dm|Mux9~6_combout\,
	combout => \dm|Mux9~9_combout\);

-- Location: LCCOMB_X114_Y38_N16
\dm|data_regs[12][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[12][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[12][6]~feeder_combout\);

-- Location: FF_X114_Y38_N17
\dm|data_regs[12][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[12][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[12][6]~q\);

-- Location: FF_X113_Y37_N25
\dm|data_regs[13][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[13][6]~q\);

-- Location: LCCOMB_X114_Y36_N24
\dm|data_regs[8][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[8][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[8][6]~feeder_combout\);

-- Location: FF_X114_Y36_N25
\dm|data_regs[8][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[8][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[8][6]~q\);

-- Location: FF_X112_Y36_N7
\dm|data_regs[9][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[9][6]~q\);

-- Location: LCCOMB_X112_Y36_N6
\dm|Mux9~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~10_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[9][6]~q\) # (\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (\dm|data_regs[8][6]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[8][6]~q\,
	datac => \dm|data_regs[9][6]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux9~10_combout\);

-- Location: LCCOMB_X111_Y38_N0
\dm|Mux9~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~11_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux9~10_combout\ & ((\dm|data_regs[13][6]~q\))) # (!\dm|Mux9~10_combout\ & (\dm|data_regs[12][6]~q\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux9~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[12][6]~q\,
	datab => \dm|data_regs[13][6]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \dm|Mux9~10_combout\,
	combout => \dm|Mux9~11_combout\);

-- Location: FF_X111_Y33_N21
\dm|data_regs[15][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[15][6]~q\);

-- Location: FF_X113_Y34_N25
\dm|data_regs[11][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[11][6]~q\);

-- Location: LCCOMB_X114_Y37_N4
\dm|data_regs[14][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[14][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[14][6]~feeder_combout\);

-- Location: FF_X114_Y37_N5
\dm|data_regs[14][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[14][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[14][6]~q\);

-- Location: LCCOMB_X114_Y35_N4
\dm|data_regs[10][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[10][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[10][6]~feeder_combout\);

-- Location: FF_X114_Y35_N5
\dm|data_regs[10][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[10][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[10][6]~q\);

-- Location: LCCOMB_X113_Y34_N18
\dm|Mux9~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~17_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (\dm|data_regs[14][6]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|data_regs[10][6]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[14][6]~q\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \dm|data_regs[10][6]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux9~17_combout\);

-- Location: LCCOMB_X113_Y34_N24
\dm|Mux9~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~18_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux9~17_combout\ & (\dm|data_regs[15][6]~q\)) # (!\dm|Mux9~17_combout\ & ((\dm|data_regs[11][6]~q\))))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux9~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[15][6]~q\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \dm|data_regs[11][6]~q\,
	datad => \dm|Mux9~17_combout\,
	combout => \dm|Mux9~18_combout\);

-- Location: LCCOMB_X113_Y36_N0
\dm|data_regs[1][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[1][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[1][6]~feeder_combout\);

-- Location: FF_X113_Y36_N1
\dm|data_regs[1][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[1][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[1][6]~q\);

-- Location: LCCOMB_X110_Y38_N26
\dm|data_regs[5][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[5][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[5][6]~feeder_combout\);

-- Location: FF_X110_Y38_N27
\dm|data_regs[5][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[5][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[5][6]~q\);

-- Location: LCCOMB_X108_Y36_N26
\dm|data_regs[0][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[0][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[0][6]~feeder_combout\);

-- Location: FF_X108_Y36_N27
\dm|data_regs[0][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[0][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[0][6]~q\);

-- Location: FF_X108_Y38_N13
\dm|data_regs[4][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[4][6]~q\);

-- Location: LCCOMB_X111_Y38_N6
\dm|Mux9~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~14_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\dm|data_regs[4][6]~q\) # (\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & (\dm|data_regs[0][6]~q\ & 
-- ((!\alu|Add0|auto_generated|result_int[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[0][6]~q\,
	datab => \dm|data_regs[4][6]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux9~14_combout\);

-- Location: LCCOMB_X111_Y38_N8
\dm|Mux9~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~15_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux9~14_combout\ & ((\dm|data_regs[5][6]~q\))) # (!\dm|Mux9~14_combout\ & (\dm|data_regs[1][6]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux9~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[1][6]~q\,
	datab => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datac => \dm|data_regs[5][6]~q\,
	datad => \dm|Mux9~14_combout\,
	combout => \dm|Mux9~15_combout\);

-- Location: LCCOMB_X107_Y36_N12
\dm|data_regs[3][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[3][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[3][6]~feeder_combout\);

-- Location: FF_X107_Y36_N13
\dm|data_regs[3][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[3][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[3][6]~q\);

-- Location: FF_X109_Y38_N27
\dm|data_regs[7][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[7][6]~q\);

-- Location: LCCOMB_X114_Y39_N20
\dm|data_regs[6][6]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][6]~feeder_combout\ = \rf|RD2[6]~27_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[6]~27_combout\,
	combout => \dm|data_regs[6][6]~feeder_combout\);

-- Location: FF_X114_Y39_N21
\dm|data_regs[6][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[6][6]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[6][6]~q\);

-- Location: FF_X109_Y36_N17
\dm|data_regs[2][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[6]~27_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[2][6]~q\);

-- Location: LCCOMB_X109_Y36_N16
\dm|Mux9~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~12_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (\dm|data_regs[6][6]~q\)) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|data_regs[2][6]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[6][6]~q\,
	datac => \dm|data_regs[2][6]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux9~12_combout\);

-- Location: LCCOMB_X110_Y38_N20
\dm|Mux9~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~13_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux9~12_combout\ & ((\dm|data_regs[7][6]~q\))) # (!\dm|Mux9~12_combout\ & (\dm|data_regs[3][6]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux9~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[3][6]~q\,
	datac => \dm|data_regs[7][6]~q\,
	datad => \dm|Mux9~12_combout\,
	combout => \dm|Mux9~13_combout\);

-- Location: LCCOMB_X111_Y38_N2
\dm|Mux9~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~16_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\) # ((\dm|Mux9~13_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|Mux9~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux9~15_combout\,
	datad => \dm|Mux9~13_combout\,
	combout => \dm|Mux9~16_combout\);

-- Location: LCCOMB_X111_Y38_N12
\dm|Mux9~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux9~16_combout\ & ((\dm|Mux9~18_combout\))) # (!\dm|Mux9~16_combout\ & (\dm|Mux9~11_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux9~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux9~11_combout\,
	datac => \dm|Mux9~18_combout\,
	datad => \dm|Mux9~16_combout\,
	combout => \dm|Mux9~19_combout\);

-- Location: LCCOMB_X111_Y38_N18
\dm|Mux9~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux9~20_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux9~9_combout\)) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux9~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datac => \dm|Mux9~9_combout\,
	datad => \dm|Mux9~19_combout\,
	combout => \dm|Mux9~20_combout\);

-- Location: LCCOMB_X111_Y38_N28
\m_mr|MemtoReg_out[6]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[6]~3_combout\ = (\cu|Decoder0~5_combout\ & ((\dm|Mux9~20_combout\))) # (!\cu|Decoder0~5_combout\ & (\alu|Add0|auto_generated|result_int[7]~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datac => \alu|Add0|auto_generated|result_int[7]~14_combout\,
	datad => \dm|Mux9~20_combout\,
	combout => \m_mr|MemtoReg_out[6]~3_combout\);

-- Location: FF_X111_Y38_N29
\rf|rf_regs[2][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \m_mr|MemtoReg_out[6]~3_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[2][7]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[2][6]~q\);

-- Location: LCCOMB_X110_Y36_N30
\rf|RD1[6]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|RD1[6]~6_combout\ = (\im|instruction~1_combout\ & (\m_rd|WriteReg[1]~1_combout\ & (\im|instruction[14]~3_combout\ & \rf|rf_regs[2][6]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~1_combout\,
	datab => \m_rd|WriteReg[1]~1_combout\,
	datac => \im|instruction[14]~3_combout\,
	datad => \rf|rf_regs[2][6]~q\,
	combout => \rf|RD1[6]~6_combout\);

-- Location: LCCOMB_X111_Y36_N28
\alu|Add0|auto_generated|result_int[8]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \alu|Add0|auto_generated|result_int[8]~16_combout\ = \rf|RD1[7]~5_combout\ $ (\alu|Add0|auto_generated|result_int[7]~15\ $ (!\alu|Add0|auto_generated|_~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \rf|RD1[7]~5_combout\,
	datad => \alu|Add0|auto_generated|_~9_combout\,
	cin => \alu|Add0|auto_generated|result_int[7]~15\,
	combout => \alu|Add0|auto_generated|result_int[8]~16_combout\);

-- Location: FF_X113_Y34_N11
\dm|data_regs[11][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[11][7]~q\);

-- Location: LCCOMB_X114_Y35_N10
\dm|data_regs[10][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[10][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[10][7]~feeder_combout\);

-- Location: FF_X114_Y35_N11
\dm|data_regs[10][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[10][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~24_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[10][7]~q\);

-- Location: FF_X112_Y36_N21
\dm|data_regs[9][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[9][7]~q\);

-- Location: LCCOMB_X114_Y36_N6
\dm|data_regs[8][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[8][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[8][7]~feeder_combout\);

-- Location: FF_X114_Y36_N7
\dm|data_regs[8][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[8][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~26_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[8][7]~q\);

-- Location: LCCOMB_X109_Y37_N22
\dm|Mux8~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~10_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[9][7]~q\) # ((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[8][7]~q\ & 
-- !\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[9][7]~q\,
	datac => \dm|data_regs[8][7]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux8~10_combout\);

-- Location: LCCOMB_X109_Y37_N28
\dm|Mux8~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~11_combout\ = (\dm|Mux8~10_combout\ & ((\dm|data_regs[11][7]~q\) # ((!\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\dm|Mux8~10_combout\ & (((\dm|data_regs[10][7]~q\ & \alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[11][7]~q\,
	datab => \dm|data_regs[10][7]~q\,
	datac => \dm|Mux8~10_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux8~11_combout\);

-- Location: LCCOMB_X113_Y37_N26
\dm|data_regs[13][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[13][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[13][7]~feeder_combout\);

-- Location: FF_X113_Y37_N27
\dm|data_regs[13][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[13][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~36_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[13][7]~q\);

-- Location: FF_X111_Y33_N23
\dm|data_regs[15][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~39_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[15][7]~q\);

-- Location: FF_X114_Y37_N11
\dm|data_regs[14][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~37_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[14][7]~q\);

-- Location: LCCOMB_X114_Y38_N30
\dm|data_regs[12][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[12][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[12][7]~feeder_combout\);

-- Location: FF_X114_Y38_N31
\dm|data_regs[12][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[12][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~38_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[12][7]~q\);

-- Location: LCCOMB_X112_Y37_N16
\dm|Mux8~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~17_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (\dm|data_regs[14][7]~q\)) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[12][7]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[14][7]~q\,
	datac => \dm|data_regs[12][7]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux8~17_combout\);

-- Location: LCCOMB_X112_Y37_N10
\dm|Mux8~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~18_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux8~17_combout\ & ((\dm|data_regs[15][7]~q\))) # (!\dm|Mux8~17_combout\ & (\dm|data_regs[13][7]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux8~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[13][7]~q\,
	datac => \dm|data_regs[15][7]~q\,
	datad => \dm|Mux8~17_combout\,
	combout => \dm|Mux8~18_combout\);

-- Location: LCCOMB_X107_Y36_N10
\dm|data_regs[3][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[3][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[3][7]~feeder_combout\);

-- Location: FF_X107_Y36_N11
\dm|data_regs[3][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[3][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~35_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[3][7]~q\);

-- Location: FF_X109_Y36_N23
\dm|data_regs[2][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[2][7]~q\);

-- Location: FF_X113_Y36_N7
\dm|data_regs[1][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[1][7]~q\);

-- Location: LCCOMB_X108_Y36_N4
\dm|data_regs[0][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[0][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[0][7]~feeder_combout\);

-- Location: FF_X108_Y36_N5
\dm|data_regs[0][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[0][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~34_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[0][7]~q\);

-- Location: LCCOMB_X109_Y37_N26
\dm|Mux8~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~14_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|data_regs[1][7]~q\) # ((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & (((\dm|data_regs[0][7]~q\ & 
-- !\alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[1][7]~q\,
	datac => \dm|data_regs[0][7]~q\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux8~14_combout\);

-- Location: LCCOMB_X109_Y37_N4
\dm|Mux8~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~15_combout\ = (\dm|Mux8~14_combout\ & ((\dm|data_regs[3][7]~q\) # ((!\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\dm|Mux8~14_combout\ & (((\dm|data_regs[2][7]~q\ & \alu|Add0|auto_generated|result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[3][7]~q\,
	datab => \dm|data_regs[2][7]~q\,
	datac => \dm|Mux8~14_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux8~15_combout\);

-- Location: FF_X110_Y38_N31
\dm|data_regs[5][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~28_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[5][7]~q\);

-- Location: FF_X109_Y38_N21
\dm|data_regs[7][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[7][7]~q\);

-- Location: LCCOMB_X114_Y39_N10
\dm|data_regs[6][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[6][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[6][7]~feeder_combout\);

-- Location: FF_X114_Y39_N11
\dm|data_regs[6][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[6][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[6][7]~q\);

-- Location: LCCOMB_X108_Y38_N18
\dm|data_regs[4][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[4][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[4][7]~feeder_combout\);

-- Location: FF_X108_Y38_N19
\dm|data_regs[4][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[4][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[4][7]~q\);

-- Location: LCCOMB_X109_Y38_N18
\dm|Mux8~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~12_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[6][7]~q\) # ((\alu|Add0|auto_generated|result_int[1]~2_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\dm|data_regs[4][7]~q\ & 
-- !\alu|Add0|auto_generated|result_int[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[6][7]~q\,
	datab => \dm|data_regs[4][7]~q\,
	datac => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datad => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	combout => \dm|Mux8~12_combout\);

-- Location: LCCOMB_X109_Y38_N20
\dm|Mux8~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~13_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\dm|Mux8~12_combout\ & ((\dm|data_regs[7][7]~q\))) # (!\dm|Mux8~12_combout\ & (\dm|data_regs[5][7]~q\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (((\dm|Mux8~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \dm|data_regs[5][7]~q\,
	datac => \dm|data_regs[7][7]~q\,
	datad => \dm|Mux8~12_combout\,
	combout => \dm|Mux8~13_combout\);

-- Location: LCCOMB_X109_Y37_N6
\dm|Mux8~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~16_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\) # ((\dm|Mux8~13_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & (\dm|Mux8~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux8~15_combout\,
	datad => \dm|Mux8~13_combout\,
	combout => \dm|Mux8~16_combout\);

-- Location: LCCOMB_X109_Y37_N8
\dm|Mux8~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~19_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux8~16_combout\ & ((\dm|Mux8~18_combout\))) # (!\dm|Mux8~16_combout\ & (\dm|Mux8~11_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux8~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datab => \dm|Mux8~11_combout\,
	datac => \dm|Mux8~18_combout\,
	datad => \dm|Mux8~16_combout\,
	combout => \dm|Mux8~19_combout\);

-- Location: LCCOMB_X113_Y38_N2
\dm|data_regs[30][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[30][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[30][7]~feeder_combout\);

-- Location: FF_X113_Y38_N3
\dm|data_regs[30][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[30][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[30][7]~q\);

-- Location: FF_X110_Y40_N31
\dm|data_regs[28][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[28][7]~q\);

-- Location: FF_X114_Y40_N7
\dm|data_regs[26][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[26][7]~q\);

-- Location: LCCOMB_X111_Y40_N10
\dm|data_regs[24][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[24][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[24][7]~feeder_combout\);

-- Location: FF_X111_Y40_N11
\dm|data_regs[24][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[24][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[24][7]~q\);

-- Location: LCCOMB_X110_Y40_N16
\dm|Mux8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~0_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (\dm|data_regs[26][7]~q\)) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[24][7]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[26][7]~q\,
	datab => \dm|data_regs[24][7]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux8~0_combout\);

-- Location: LCCOMB_X110_Y40_N30
\dm|Mux8~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~1_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux8~0_combout\ & (\dm|data_regs[30][7]~q\)) # (!\dm|Mux8~0_combout\ & ((\dm|data_regs[28][7]~q\))))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux8~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datab => \dm|data_regs[30][7]~q\,
	datac => \dm|data_regs[28][7]~q\,
	datad => \dm|Mux8~0_combout\,
	combout => \dm|Mux8~1_combout\);

-- Location: LCCOMB_X110_Y39_N26
\dm|data_regs[21][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[21][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[21][7]~feeder_combout\);

-- Location: FF_X110_Y39_N27
\dm|data_regs[21][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[21][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[21][7]~q\);

-- Location: LCCOMB_X111_Y39_N26
\dm|data_regs[23][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[23][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[23][7]~feeder_combout\);

-- Location: FF_X111_Y39_N27
\dm|data_regs[23][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[23][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[23][7]~q\);

-- Location: FF_X112_Y37_N15
\dm|data_regs[19][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[19][7]~q\);

-- Location: FF_X110_Y37_N7
\dm|data_regs[17][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[17][7]~q\);

-- Location: LCCOMB_X110_Y37_N6
\dm|Mux8~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~2_combout\ = (\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[19][7]~q\) # ((\alu|Add0|auto_generated|result_int[3]~6_combout\)))) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & (((\dm|data_regs[17][7]~q\ & 
-- !\alu|Add0|auto_generated|result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[19][7]~q\,
	datab => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	datac => \dm|data_regs[17][7]~q\,
	datad => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	combout => \dm|Mux8~2_combout\);

-- Location: LCCOMB_X110_Y37_N20
\dm|Mux8~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~3_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux8~2_combout\ & ((\dm|data_regs[23][7]~q\))) # (!\dm|Mux8~2_combout\ & (\dm|data_regs[21][7]~q\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux8~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[21][7]~q\,
	datab => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datac => \dm|data_regs[23][7]~q\,
	datad => \dm|Mux8~2_combout\,
	combout => \dm|Mux8~3_combout\);

-- Location: FF_X112_Y39_N23
\dm|data_regs[20][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[20][7]~q\);

-- Location: LCCOMB_X109_Y39_N14
\dm|data_regs[22][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[22][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[22][7]~feeder_combout\);

-- Location: FF_X109_Y39_N15
\dm|data_regs[22][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[22][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[22][7]~q\);

-- Location: FF_X112_Y38_N23
\dm|data_regs[18][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[18][7]~q\);

-- Location: FF_X111_Y37_N5
\dm|data_regs[16][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[16][7]~q\);

-- Location: LCCOMB_X109_Y37_N2
\dm|Mux8~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~4_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (\dm|data_regs[18][7]~q\)) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[16][7]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[18][7]~q\,
	datab => \dm|data_regs[16][7]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux8~4_combout\);

-- Location: LCCOMB_X109_Y37_N20
\dm|Mux8~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~5_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux8~4_combout\ & ((\dm|data_regs[22][7]~q\))) # (!\dm|Mux8~4_combout\ & (\dm|data_regs[20][7]~q\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux8~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[20][7]~q\,
	datab => \dm|data_regs[22][7]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \dm|Mux8~4_combout\,
	combout => \dm|Mux8~5_combout\);

-- Location: LCCOMB_X109_Y37_N14
\dm|Mux8~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~6_combout\ = (\alu|Add0|auto_generated|result_int[1]~2_combout\ & ((\alu|Add0|auto_generated|result_int[4]~8_combout\) # ((\dm|Mux8~3_combout\)))) # (!\alu|Add0|auto_generated|result_int[1]~2_combout\ & 
-- (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux8~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[1]~2_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux8~3_combout\,
	datad => \dm|Mux8~5_combout\,
	combout => \dm|Mux8~6_combout\);

-- Location: FF_X109_Y40_N15
\dm|data_regs[29][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[29][7]~q\);

-- Location: LCCOMB_X113_Y40_N26
\dm|data_regs[31][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[31][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[31][7]~feeder_combout\);

-- Location: FF_X113_Y40_N27
\dm|data_regs[31][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[31][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~23_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[31][7]~q\);

-- Location: FF_X113_Y39_N19
\dm|data_regs[27][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \rf|RD2[7]~24_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \dm|Decoder0~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[27][7]~q\);

-- Location: LCCOMB_X112_Y40_N14
\dm|data_regs[25][7]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|data_regs[25][7]~feeder_combout\ = \rf|RD2[7]~24_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \rf|RD2[7]~24_combout\,
	combout => \dm|data_regs[25][7]~feeder_combout\);

-- Location: FF_X112_Y40_N15
\dm|data_regs[25][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \dm|data_regs[25][7]~feeder_combout\,
	clrn => \rst~input_o\,
	ena => \dm|Decoder0~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \dm|data_regs[25][7]~q\);

-- Location: LCCOMB_X110_Y40_N18
\dm|Mux8~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~7_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & (((\alu|Add0|auto_generated|result_int[2]~4_combout\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\alu|Add0|auto_generated|result_int[2]~4_combout\ & 
-- (\dm|data_regs[27][7]~q\)) # (!\alu|Add0|auto_generated|result_int[2]~4_combout\ & ((\dm|data_regs[25][7]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[27][7]~q\,
	datab => \dm|data_regs[25][7]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \alu|Add0|auto_generated|result_int[2]~4_combout\,
	combout => \dm|Mux8~7_combout\);

-- Location: LCCOMB_X110_Y40_N4
\dm|Mux8~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~8_combout\ = (\alu|Add0|auto_generated|result_int[3]~6_combout\ & ((\dm|Mux8~7_combout\ & ((\dm|data_regs[31][7]~q\))) # (!\dm|Mux8~7_combout\ & (\dm|data_regs[29][7]~q\)))) # (!\alu|Add0|auto_generated|result_int[3]~6_combout\ & 
-- (((\dm|Mux8~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|data_regs[29][7]~q\,
	datab => \dm|data_regs[31][7]~q\,
	datac => \alu|Add0|auto_generated|result_int[3]~6_combout\,
	datad => \dm|Mux8~7_combout\,
	combout => \dm|Mux8~8_combout\);

-- Location: LCCOMB_X109_Y37_N16
\dm|Mux8~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~9_combout\ = (\alu|Add0|auto_generated|result_int[4]~8_combout\ & ((\dm|Mux8~6_combout\ & ((\dm|Mux8~8_combout\))) # (!\dm|Mux8~6_combout\ & (\dm|Mux8~1_combout\)))) # (!\alu|Add0|auto_generated|result_int[4]~8_combout\ & 
-- (((\dm|Mux8~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux8~1_combout\,
	datab => \alu|Add0|auto_generated|result_int[4]~8_combout\,
	datac => \dm|Mux8~6_combout\,
	datad => \dm|Mux8~8_combout\,
	combout => \dm|Mux8~9_combout\);

-- Location: LCCOMB_X109_Y37_N18
\dm|Mux8~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux8~20_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux8~9_combout\))) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux8~19_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datac => \dm|Mux8~19_combout\,
	datad => \dm|Mux8~9_combout\,
	combout => \dm|Mux8~20_combout\);

-- Location: LCCOMB_X109_Y37_N12
\m_mr|MemtoReg_out[7]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_mr|MemtoReg_out[7]~2_combout\ = (\cu|Decoder0~5_combout\ & ((\dm|Mux8~20_combout\))) # (!\cu|Decoder0~5_combout\ & (\alu|Add0|auto_generated|result_int[8]~16_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~5_combout\,
	datac => \alu|Add0|auto_generated|result_int[8]~16_combout\,
	datad => \dm|Mux8~20_combout\,
	combout => \m_mr|MemtoReg_out[7]~2_combout\);

-- Location: FF_X108_Y37_N5
\rf|rf_regs[10][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[7]~2_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[10][7]~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[10][7]~q\);

-- Location: LCCOMB_X108_Y37_N4
\rf|Mux16~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux16~0_combout\ = (\rf|rf_regs[10][7]~q\ & (\im|instruction~0_combout\ & ((!\im|internal_addr~1_combout\) # (!\im|Equal1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|Equal1~0_combout\,
	datab => \im|internal_addr~1_combout\,
	datac => \rf|rf_regs[10][7]~q\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux16~0_combout\);

-- Location: LCCOMB_X108_Y35_N12
\m_rd|WriteReg[2]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \m_rd|WriteReg[2]~0_combout\ = (\im|instruction~1_combout\) # ((!\cu|Decoder0~1_combout\ & (!\cu|Decoder0~0_combout\ & !\cu|Decoder0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~1_combout\,
	datab => \im|instruction~1_combout\,
	datac => \cu|Decoder0~0_combout\,
	datad => \cu|Decoder0~2_combout\,
	combout => \m_rd|WriteReg[2]~0_combout\);

-- Location: LCCOMB_X109_Y34_N18
\rf|Mux16~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux16~2_combout\ = (\m_rd|WriteReg[2]~0_combout\ & ((\m_rd|WriteReg[1]~2_combout\ & (\rf|Mux16~0_combout\)) # (!\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux16~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux16~0_combout\,
	datab => \rf|Mux16~1_combout\,
	datac => \m_rd|WriteReg[1]~2_combout\,
	datad => \m_rd|WriteReg[2]~0_combout\,
	combout => \rf|Mux16~2_combout\);

-- Location: LCCOMB_X110_Y34_N12
\rf|Mux16~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux16~5_combout\ = (\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux16~4_combout\) # ((\rf|Mux16~3_combout\) # (!\m_rd|WriteReg[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \rf|Mux16~4_combout\,
	datac => \m_rd|WriteReg[2]~0_combout\,
	datad => \rf|Mux16~3_combout\,
	combout => \rf|Mux16~5_combout\);

-- Location: LCCOMB_X109_Y34_N6
\rf|rf_regs[7][7]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[7][7]~13_combout\ = (\cu|Decoder0~3_combout\ & (\rf|rf_regs[7][7]~12_combout\ & ((\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|Equal1~0_combout\,
	datac => \cu|Decoder0~3_combout\,
	datad => \rf|rf_regs[7][7]~12_combout\,
	combout => \rf|rf_regs[7][7]~13_combout\);

-- Location: FF_X110_Y34_N27
\rf|rf_regs[7][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[7]~2_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[7][7]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[7][7]~q\);

-- Location: LCCOMB_X110_Y34_N26
\rf|Mux16~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux16~6_combout\ = (\rf|Mux16~5_combout\ & ((\im|instruction~1_combout\) # ((\rf|rf_regs[7][7]~q\) # (!\cu|Decoder0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux16~5_combout\,
	datab => \im|instruction~1_combout\,
	datac => \rf|rf_regs[7][7]~q\,
	datad => \cu|Decoder0~3_combout\,
	combout => \rf|Mux16~6_combout\);

-- Location: LCCOMB_X107_Y34_N12
\rf|Mux16~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux16~7_combout\ = (\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux16~2_combout\)) # (!\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux16~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux16~2_combout\,
	datac => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux16~6_combout\,
	combout => \rf|Mux16~7_combout\);

-- Location: LCCOMB_X110_Y34_N22
\rf|Mux17~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux17~2_combout\ = (\m_rd|WriteReg[2]~0_combout\ & ((\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux17~0_combout\))) # (!\m_rd|WriteReg[1]~2_combout\ & (\rf|Mux17~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \rf|Mux17~1_combout\,
	datac => \m_rd|WriteReg[2]~0_combout\,
	datad => \rf|Mux17~0_combout\,
	combout => \rf|Mux17~2_combout\);

-- Location: LCCOMB_X111_Y34_N6
\rf|Mux17~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux17~5_combout\ = (\m_rd|WriteReg[1]~2_combout\ & (((\rf|Mux17~3_combout\) # (\rf|Mux17~4_combout\)) # (!\m_rd|WriteReg[2]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \m_rd|WriteReg[2]~0_combout\,
	datac => \rf|Mux17~3_combout\,
	datad => \rf|Mux17~4_combout\,
	combout => \rf|Mux17~5_combout\);

-- Location: FF_X110_Y34_N29
\rf|rf_regs[7][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[6]~3_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[7][7]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[7][6]~q\);

-- Location: LCCOMB_X110_Y34_N28
\rf|Mux17~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux17~6_combout\ = (\rf|Mux17~5_combout\ & ((\im|instruction~1_combout\) # ((\rf|rf_regs[7][6]~q\) # (!\cu|Decoder0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux17~5_combout\,
	datab => \im|instruction~1_combout\,
	datac => \rf|rf_regs[7][6]~q\,
	datad => \cu|Decoder0~3_combout\,
	combout => \rf|Mux17~6_combout\);

-- Location: LCCOMB_X107_Y34_N6
\rf|Mux17~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux17~7_combout\ = (\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux17~2_combout\)) # (!\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux17~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux17~2_combout\,
	datac => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux17~6_combout\,
	combout => \rf|Mux17~7_combout\);

-- Location: FF_X110_Y34_N15
\rf|rf_regs[7][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[5]~4_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[7][7]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[7][5]~q\);

-- Location: LCCOMB_X110_Y34_N10
\rf|Mux18~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux18~5_combout\ = (\m_rd|WriteReg[1]~2_combout\ & (((\rf|Mux18~3_combout\) # (\rf|Mux18~4_combout\)) # (!\m_rd|WriteReg[2]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[2]~0_combout\,
	datab => \rf|Mux18~3_combout\,
	datac => \rf|Mux18~4_combout\,
	datad => \m_rd|WriteReg[1]~2_combout\,
	combout => \rf|Mux18~5_combout\);

-- Location: LCCOMB_X110_Y34_N14
\rf|Mux18~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux18~6_combout\ = (\rf|Mux18~5_combout\ & (((\im|instruction~1_combout\) # (\rf|rf_regs[7][5]~q\)) # (!\cu|Decoder0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~3_combout\,
	datab => \im|instruction~1_combout\,
	datac => \rf|rf_regs[7][5]~q\,
	datad => \rf|Mux18~5_combout\,
	combout => \rf|Mux18~6_combout\);

-- Location: LCCOMB_X111_Y34_N14
\rf|Mux18~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux18~2_combout\ = (\m_rd|WriteReg[2]~0_combout\ & ((\m_rd|WriteReg[1]~2_combout\ & (\rf|Mux18~0_combout\)) # (!\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux18~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \rf|Mux18~0_combout\,
	datac => \m_rd|WriteReg[2]~0_combout\,
	datad => \rf|Mux18~1_combout\,
	combout => \rf|Mux18~2_combout\);

-- Location: LCCOMB_X107_Y34_N0
\rf|Mux18~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux18~7_combout\ = (\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux18~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux18~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux18~6_combout\,
	datac => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux18~2_combout\,
	combout => \rf|Mux18~7_combout\);

-- Location: LCCOMB_X111_Y33_N10
\rf|Mux19~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux19~5_combout\ = (\m_rd|WriteReg[1]~2_combout\ & (((\rf|Mux19~4_combout\) # (\rf|Mux19~3_combout\)) # (!\m_rd|WriteReg[2]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[2]~0_combout\,
	datab => \rf|Mux19~4_combout\,
	datac => \rf|Mux19~3_combout\,
	datad => \m_rd|WriteReg[1]~2_combout\,
	combout => \rf|Mux19~5_combout\);

-- Location: FF_X110_Y34_N17
\rf|rf_regs[7][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[4]~5_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[7][7]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[7][4]~q\);

-- Location: LCCOMB_X110_Y34_N16
\rf|Mux19~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux19~6_combout\ = (\rf|Mux19~5_combout\ & ((\im|instruction~1_combout\) # ((\rf|rf_regs[7][4]~q\) # (!\cu|Decoder0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux19~5_combout\,
	datab => \im|instruction~1_combout\,
	datac => \rf|rf_regs[7][4]~q\,
	datad => \cu|Decoder0~3_combout\,
	combout => \rf|Mux19~6_combout\);

-- Location: LCCOMB_X111_Y33_N24
\rf|Mux19~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux19~2_combout\ = (\m_rd|WriteReg[2]~0_combout\ & ((\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux19~0_combout\))) # (!\m_rd|WriteReg[1]~2_combout\ & (\rf|Mux19~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \m_rd|WriteReg[2]~0_combout\,
	datac => \rf|Mux19~1_combout\,
	datad => \rf|Mux19~0_combout\,
	combout => \rf|Mux19~2_combout\);

-- Location: LCCOMB_X107_Y34_N30
\rf|Mux19~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux19~7_combout\ = (\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux19~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux19~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux19~6_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux19~2_combout\,
	combout => \rf|Mux19~7_combout\);

-- Location: LCCOMB_X109_Y34_N22
\rf|Mux20~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~3_combout\ = (\rf|rf_regs[3][3]~q\ & (((\im|internal_addr~1_combout\ & \im|Equal1~0_combout\)) # (!\im|instruction~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \rf|rf_regs[3][3]~q\,
	datac => \im|Equal1~0_combout\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux20~3_combout\);

-- Location: LCCOMB_X109_Y34_N12
\rf|Mux20~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~4_combout\ = (\rf|rf_regs[2][3]~q\ & (\im|instruction~0_combout\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \rf|rf_regs[2][3]~q\,
	datac => \im|Equal1~0_combout\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux20~4_combout\);

-- Location: LCCOMB_X109_Y34_N30
\rf|Mux20~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~5_combout\ = (\m_rd|WriteReg[1]~2_combout\ & (((\rf|Mux20~3_combout\) # (\rf|Mux20~4_combout\)) # (!\m_rd|WriteReg[2]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[2]~0_combout\,
	datab => \m_rd|WriteReg[1]~2_combout\,
	datac => \rf|Mux20~3_combout\,
	datad => \rf|Mux20~4_combout\,
	combout => \rf|Mux20~5_combout\);

-- Location: FF_X109_Y33_N1
\rf|rf_regs[7][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	asdata => \m_mr|MemtoReg_out[3]~7_combout\,
	clrn => \rst~input_o\,
	sload => VCC,
	ena => \rf|rf_regs[7][7]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[7][3]~q\);

-- Location: LCCOMB_X109_Y33_N0
\rf|Mux20~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~6_combout\ = (\rf|Mux20~5_combout\ & (((\rf|rf_regs[7][3]~q\) # (\im|instruction~1_combout\)) # (!\cu|Decoder0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux20~5_combout\,
	datab => \cu|Decoder0~3_combout\,
	datac => \rf|rf_regs[7][3]~q\,
	datad => \im|instruction~1_combout\,
	combout => \rf|Mux20~6_combout\);

-- Location: LCCOMB_X110_Y35_N2
\rf|Mux20~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~2_combout\ = ((\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux20~0_combout\))) # (!\m_rd|WriteReg[1]~2_combout\ & (\rf|Mux20~1_combout\))) # (!\m_rd|WriteReg[2]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111101001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \rf|Mux20~1_combout\,
	datac => \m_rd|WriteReg[2]~0_combout\,
	datad => \rf|Mux20~0_combout\,
	combout => \rf|Mux20~2_combout\);

-- Location: LCCOMB_X108_Y35_N16
\rf|Mux20~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux20~7_combout\ = (\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux20~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux20~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[3]~3_combout\,
	datab => \rf|Mux20~6_combout\,
	datad => \rf|Mux20~2_combout\,
	combout => \rf|Mux20~7_combout\);

-- Location: LCCOMB_X107_Y34_N18
\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\ = \rf|Mux20~7_combout\ $ (VCC)
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\ = CARRY(\rf|Mux20~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rf|Mux20~7_combout\,
	datad => VCC,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\);

-- Location: LCCOMB_X107_Y34_N20
\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\ = (\rf|Mux19~7_combout\ & (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\ & VCC)) # (!\rf|Mux19~7_combout\ & 
-- (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\ = CARRY((!\rf|Mux19~7_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux19~7_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\);

-- Location: LCCOMB_X107_Y34_N22
\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\ = (\rf|Mux18~7_combout\ & ((GND) # (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\))) # (!\rf|Mux18~7_combout\ & 
-- (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\ $ (GND)))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\ = CARRY((\rf|Mux18~7_combout\) # (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \rf|Mux18~7_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\);

-- Location: LCCOMB_X107_Y34_N24
\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\ = (\rf|Mux17~7_combout\ & (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\)) # (!\rf|Mux17~7_combout\ & 
-- ((\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\) # (GND)))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\ = CARRY((!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\) # (!\rf|Mux17~7_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux17~7_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\);

-- Location: LCCOMB_X107_Y34_N26
\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\ = (\rf|Mux16~7_combout\ & (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\ $ (GND))) # (!\rf|Mux16~7_combout\ & 
-- (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\ & VCC))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\ = CARRY((\rf|Mux16~7_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux16~7_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\);

-- Location: LCCOMB_X107_Y34_N28
\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ = !\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\);

-- Location: LCCOMB_X107_Y34_N4
\d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~33_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux16~2_combout\)) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- ((\rf|Mux16~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux16~2_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux16~6_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~33_combout\);

-- Location: LCCOMB_X107_Y34_N16
\d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~16_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~16_combout\);

-- Location: LCCOMB_X107_Y38_N0
\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\ = (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\);

-- Location: LCCOMB_X107_Y34_N14
\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux17~2_combout\)) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- ((\rf|Mux17~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux17~2_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux17~6_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\);

-- Location: LCCOMB_X107_Y34_N10
\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\);

-- Location: LCCOMB_X107_Y34_N8
\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux18~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux18~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux18~6_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux18~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\);

-- Location: LCCOMB_X106_Y38_N16
\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\);

-- Location: LCCOMB_X107_Y34_N2
\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux19~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux19~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux19~6_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux19~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\);

-- Location: LCCOMB_X108_Y35_N6
\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux20~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux20~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[3]~3_combout\,
	datab => \rf|Mux20~6_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \rf|Mux20~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\);

-- Location: LCCOMB_X107_Y38_N18
\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~20_combout\ = (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~20_combout\);

-- Location: LCCOMB_X110_Y34_N6
\rf|rf_regs[7][2]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[7][2]~20_combout\ = !\m_mr|MemtoReg_out[2]~8_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \m_mr|MemtoReg_out[2]~8_combout\,
	combout => \rf|rf_regs[7][2]~20_combout\);

-- Location: FF_X110_Y34_N7
\rf|rf_regs[7][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[7][2]~20_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[7][7]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[7][2]~q\);

-- Location: LCCOMB_X109_Y34_N24
\rf|Mux21~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux21~5_combout\ = (\m_rd|WriteReg[1]~2_combout\ & (\m_rd|WriteReg[2]~0_combout\ & ((\rf|Mux21~4_combout\) # (\rf|Mux21~3_combout\)))) # (!\m_rd|WriteReg[1]~2_combout\ & (((!\m_rd|WriteReg[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux21~4_combout\,
	datab => \rf|Mux21~3_combout\,
	datac => \m_rd|WriteReg[1]~2_combout\,
	datad => \m_rd|WriteReg[2]~0_combout\,
	combout => \rf|Mux21~5_combout\);

-- Location: LCCOMB_X109_Y34_N26
\rf|Mux21~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux21~6_combout\ = (\rf|Mux21~5_combout\) # ((!\rf|rf_regs[7][2]~q\ & (\cu|Decoder0~3_combout\ & !\im|instruction~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|rf_regs[7][2]~q\,
	datab => \rf|Mux21~5_combout\,
	datac => \cu|Decoder0~3_combout\,
	datad => \im|instruction~1_combout\,
	combout => \rf|Mux21~6_combout\);

-- Location: LCCOMB_X110_Y36_N18
\rf|Mux21~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux21~2_combout\ = ((\m_rd|WriteReg[1]~2_combout\ & (\rf|Mux21~0_combout\)) # (!\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux21~1_combout\)))) # (!\m_rd|WriteReg[2]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \rf|Mux21~0_combout\,
	datac => \rf|Mux21~1_combout\,
	datad => \m_rd|WriteReg[2]~0_combout\,
	combout => \rf|Mux21~2_combout\);

-- Location: LCCOMB_X107_Y40_N0
\d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~22_combout\ = (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux21~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux21~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux21~6_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \rf|Mux21~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~22_combout\);

-- Location: LCCOMB_X107_Y40_N10
\d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~21_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux21~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux21~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux21~6_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \rf|Mux21~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~21_combout\);

-- Location: LCCOMB_X107_Y38_N4
\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\ = (((\d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~22_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~21_combout\)))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\ = CARRY((\d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~22_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~21_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~22_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[49]~21_combout\,
	datad => VCC,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\);

-- Location: LCCOMB_X107_Y38_N6
\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\ & (((\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\) # 
-- (\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~20_combout\)))) # (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\ & (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\ & 
-- (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~20_combout\)))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\ = CARRY((!\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\ & (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~20_combout\ & 
-- !\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~20_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\);

-- Location: LCCOMB_X107_Y38_N8
\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\ & ((((\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\) # 
-- (\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\))))) # (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\) # 
-- ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\) # (GND))))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\ = CARRY((\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\) # ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\) # 
-- (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\);

-- Location: LCCOMB_X107_Y38_N10
\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\ & (((!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\)))) # 
-- (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\ & (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\)) # 
-- (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\) # (GND)))))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ = CARRY(((!\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\)) # 
-- (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111000011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\);

-- Location: LCCOMB_X107_Y38_N12
\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ & (((\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\) # 
-- (\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\)))) # (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ & ((((\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\) # 
-- (\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\)))))
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\ = CARRY((!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\) # 
-- (\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\);

-- Location: LCCOMB_X107_Y38_N14
\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\ = CARRY((!\d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~33_combout\ & (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~16_combout\ & 
-- !\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~33_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[54]~16_combout\,
	datad => VCC,
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\,
	cout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\);

-- Location: LCCOMB_X107_Y38_N16
\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ = \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\);

-- Location: LCCOMB_X107_Y40_N6
\d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux21~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux21~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datac => \rf|Mux21~6_combout\,
	datad => \rf|Mux21~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\);

-- Location: LCCOMB_X107_Y43_N8
\d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~28_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~28_combout\);

-- Location: LCCOMB_X107_Y39_N16
\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~28_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\);

-- Location: LCCOMB_X107_Y38_N30
\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & (((\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\) # 
-- (\d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\)))) # (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~34_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[53]~17_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\);

-- Location: LCCOMB_X107_Y38_N20
\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\) # 
-- ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\)))) # (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & (((\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~18_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[52]~35_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\);

-- Location: LCCOMB_X107_Y38_N2
\d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\) # 
-- ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\)))) # (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & (((\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~19_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[51]~36_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\);

-- Location: LCCOMB_X107_Y41_N10
\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\ $ (VCC)
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY(\d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\,
	datad => VCC,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X107_Y41_N12
\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & VCC)) # 
-- (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X107_Y41_N14
\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ $ (GND))) # 
-- (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & VCC))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X107_Y41_N16
\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY(!\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X107_Y41_N18
\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X107_Y41_N24
\d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ & \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\);

-- Location: LCCOMB_X107_Y41_N2
\d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\);

-- Location: LCCOMB_X107_Y41_N26
\d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\);

-- Location: LCCOMB_X107_Y41_N0
\d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ & \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\);

-- Location: LCCOMB_X107_Y41_N28
\d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\);

-- Location: LCCOMB_X107_Y41_N8
\d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\ & \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\);

-- Location: LCCOMB_X107_Y38_N28
\d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~26_combout\ = (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~26_combout\);

-- Location: LCCOMB_X107_Y38_N26
\d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\) # 
-- ((!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[50]~37_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\);

-- Location: LCCOMB_X106_Y38_N24
\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~26_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~26_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\);

-- Location: LCCOMB_X107_Y42_N24
\d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\);

-- Location: LCCOMB_X107_Y38_N24
\d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\) # 
-- ((\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\);

-- Location: LCCOMB_X107_Y42_N14
\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\) # (\d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\)))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\) # (\d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\,
	datad => VCC,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X107_Y42_N16
\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\ & 
-- (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\)))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\ & 
-- !\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X107_Y42_N18
\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\)))))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X107_Y42_N20
\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\ & 
-- !\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X107_Y42_N22
\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X107_Y42_N26
\d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\ = (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\);

-- Location: LCCOMB_X107_Y41_N20
\d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\);

-- Location: LCCOMB_X107_Y41_N30
\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\);

-- Location: LCCOMB_X107_Y42_N0
\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\ = (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\);

-- Location: LCCOMB_X107_Y42_N30
\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\);

-- Location: LCCOMB_X107_Y42_N28
\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\) # 
-- ((\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\);

-- Location: LCCOMB_X107_Y43_N30
\d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\);

-- Location: LCCOMB_X107_Y43_N2
\d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\) # 
-- ((\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\ & !\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\);

-- Location: LCCOMB_X107_Y42_N4
\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\) # (\d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\)))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\) # (\d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\,
	datad => VCC,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X107_Y42_N6
\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\ & 
-- (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\)))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\ & 
-- !\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X107_Y42_N8
\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\)))))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X107_Y42_N10
\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\ & 
-- !\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X107_Y42_N12
\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\);

-- Location: LCCOMB_X107_Y43_N10
\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\) # 
-- ((\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\);

-- Location: LCCOMB_X107_Y43_N28
\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\ = (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\);

-- Location: LCCOMB_X110_Y34_N18
\rf|Mux22~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux22~4_combout\ = (!\rf|rf_regs[2][1]~q\ & (\im|instruction~0_combout\ & ((!\im|internal_addr~1_combout\) # (!\im|Equal1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|rf_regs[2][1]~q\,
	datab => \im|Equal1~0_combout\,
	datac => \im|internal_addr~1_combout\,
	datad => \im|instruction~0_combout\,
	combout => \rf|Mux22~4_combout\);

-- Location: LCCOMB_X110_Y35_N26
\rf|Mux22~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux22~3_combout\ = (!\rf|rf_regs[3][1]~q\ & (((\im|Equal1~0_combout\ & \im|internal_addr~1_combout\)) # (!\im|instruction~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~0_combout\,
	datab => \rf|rf_regs[3][1]~q\,
	datac => \im|Equal1~0_combout\,
	datad => \im|internal_addr~1_combout\,
	combout => \rf|Mux22~3_combout\);

-- Location: LCCOMB_X110_Y34_N4
\rf|Mux22~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux22~5_combout\ = (\m_rd|WriteReg[1]~2_combout\ & (((\rf|Mux22~4_combout\) # (\rf|Mux22~3_combout\)) # (!\m_rd|WriteReg[2]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[2]~0_combout\,
	datab => \rf|Mux22~4_combout\,
	datac => \rf|Mux22~3_combout\,
	datad => \m_rd|WriteReg[1]~2_combout\,
	combout => \rf|Mux22~5_combout\);

-- Location: LCCOMB_X110_Y34_N24
\rf|rf_regs[7][1]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[7][1]~22_combout\ = !\m_mr|MemtoReg_out[1]~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \m_mr|MemtoReg_out[1]~9_combout\,
	combout => \rf|rf_regs[7][1]~22_combout\);

-- Location: FF_X110_Y34_N25
\rf|rf_regs[7][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[7][1]~22_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[7][7]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[7][1]~q\);

-- Location: LCCOMB_X110_Y34_N2
\rf|Mux22~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux22~6_combout\ = (\rf|Mux22~5_combout\ & (((\im|instruction~1_combout\) # (!\rf|rf_regs[7][1]~q\)) # (!\cu|Decoder0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \cu|Decoder0~3_combout\,
	datab => \im|instruction~1_combout\,
	datac => \rf|Mux22~5_combout\,
	datad => \rf|rf_regs[7][1]~q\,
	combout => \rf|Mux22~6_combout\);

-- Location: LCCOMB_X111_Y34_N4
\rf|Mux22~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux22~0_combout\ = (\im|instruction~0_combout\ & (\rf|rf_regs[8][1]~q\ & ((!\im|Equal1~0_combout\) # (!\im|internal_addr~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[8][1]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux22~0_combout\);

-- Location: LCCOMB_X111_Y34_N22
\rf|Mux22~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux22~2_combout\ = (\m_rd|WriteReg[1]~2_combout\ & (((\rf|Mux22~1_combout\)) # (!\m_rd|WriteReg[2]~0_combout\))) # (!\m_rd|WriteReg[1]~2_combout\ & (\m_rd|WriteReg[2]~0_combout\ & (\rf|Mux22~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \m_rd|WriteReg[2]~0_combout\,
	datac => \rf|Mux22~0_combout\,
	datad => \rf|Mux22~1_combout\,
	combout => \rf|Mux22~2_combout\);

-- Location: LCCOMB_X107_Y40_N12
\d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~31_combout\ = (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux22~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux22~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux22~6_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \rf|Mux22~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~31_combout\);

-- Location: LCCOMB_X107_Y40_N2
\d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~30_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux22~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux22~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux22~6_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \rf|Mux22~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~30_combout\);

-- Location: LCCOMB_X107_Y40_N20
\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~31_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~31_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[48]~30_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\);

-- Location: LCCOMB_X107_Y40_N8
\d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux22~2_combout\))) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- (\rf|Mux22~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datac => \rf|Mux22~6_combout\,
	datad => \rf|Mux22~2_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\);

-- Location: LCCOMB_X107_Y40_N28
\d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\) # 
-- ((!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\);

-- Location: LCCOMB_X107_Y40_N26
\d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~32_combout\ = (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~32_combout\);

-- Location: LCCOMB_X107_Y40_N14
\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~32_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~32_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\);

-- Location: LCCOMB_X107_Y40_N24
\d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\);

-- Location: LCCOMB_X107_Y43_N14
\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\ = (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\) # (\d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\)))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ = CARRY((\d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\) # (\d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\,
	datad => VCC,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\);

-- Location: LCCOMB_X107_Y43_N16
\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ & (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\ & 
-- (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\)))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\ & 
-- !\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\);

-- Location: LCCOMB_X107_Y43_N12
\d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\) # 
-- ((\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\);

-- Location: LCCOMB_X107_Y43_N0
\d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\ = (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\);

-- Location: LCCOMB_X107_Y43_N6
\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\);

-- Location: LCCOMB_X107_Y42_N2
\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\) # 
-- ((\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\);

-- Location: LCCOMB_X107_Y43_N18
\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & ((((\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\)))))
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\);

-- Location: LCCOMB_X107_Y43_N20
\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\ = CARRY((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\ & 
-- !\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datad => VCC,
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\,
	cout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\);

-- Location: LCCOMB_X107_Y43_N22
\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ = \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\);

-- Location: LCCOMB_X107_Y43_N24
\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\) # 
-- ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & (((\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\);

-- Location: LCCOMB_X107_Y43_N4
\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & (((\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\);

-- Location: LCCOMB_X111_Y34_N24
\rf|Mux23~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux23~0_combout\ = ((\rf|rf_regs[8][0]~q\) # ((\im|internal_addr~1_combout\ & \im|Equal1~0_combout\))) # (!\im|instruction~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|internal_addr~1_combout\,
	datab => \im|instruction~0_combout\,
	datac => \rf|rf_regs[8][0]~q\,
	datad => \im|Equal1~0_combout\,
	combout => \rf|Mux23~0_combout\);

-- Location: LCCOMB_X110_Y36_N10
\rf|Mux23~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux23~2_combout\ = (\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux23~1_combout\) # ((!\m_rd|WriteReg[2]~0_combout\)))) # (!\m_rd|WriteReg[1]~2_combout\ & (((\rf|Mux23~0_combout\ & \m_rd|WriteReg[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \rf|Mux23~1_combout\,
	datac => \rf|Mux23~0_combout\,
	datad => \m_rd|WriteReg[2]~0_combout\,
	combout => \rf|Mux23~2_combout\);

-- Location: LCCOMB_X109_Y35_N26
\rf|Mux23~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux23~3_combout\ = (\rf|Mux23~2_combout\) # ((\cu|Decoder0~3_combout\ & ((\im|internal_addr~0_combout\) # (!\im|instruction~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \im|instruction~0_combout\,
	datab => \im|internal_addr~0_combout\,
	datac => \rf|Mux23~2_combout\,
	datad => \cu|Decoder0~3_combout\,
	combout => \rf|Mux23~3_combout\);

-- Location: LCCOMB_X110_Y34_N30
\rf|Mux23~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux23~5_combout\ = (\m_rd|WriteReg[1]~2_combout\ & ((\rf|Mux23~4_combout\) # ((!\im|instruction~1_combout\ & \cu|Decoder0~3_combout\)))) # (!\m_rd|WriteReg[1]~2_combout\ & (((!\im|instruction~1_combout\ & !\cu|Decoder0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \m_rd|WriteReg[1]~2_combout\,
	datab => \rf|Mux23~4_combout\,
	datac => \im|instruction~1_combout\,
	datad => \cu|Decoder0~3_combout\,
	combout => \rf|Mux23~5_combout\);

-- Location: LCCOMB_X110_Y34_N20
\rf|rf_regs[7][0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|rf_regs[7][0]~16_combout\ = !\m_mr|MemtoReg_out[0]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \m_mr|MemtoReg_out[0]~1_combout\,
	combout => \rf|rf_regs[7][0]~16_combout\);

-- Location: FF_X110_Y34_N21
\rf|rf_regs[7][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~input_o\,
	d => \rf|rf_regs[7][0]~16_combout\,
	clrn => \rst~input_o\,
	ena => \rf|rf_regs[7][7]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \rf|rf_regs[7][0]~q\);

-- Location: LCCOMB_X110_Y34_N0
\rf|Mux23~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux23~6_combout\ = (\rf|Mux23~5_combout\ & (((\im|instruction~1_combout\) # (!\cu|Decoder0~3_combout\)) # (!\rf|rf_regs[7][0]~q\))) # (!\rf|Mux23~5_combout\ & (((!\im|instruction~1_combout\ & \cu|Decoder0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010011110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux23~5_combout\,
	datab => \rf|rf_regs[7][0]~q\,
	datac => \im|instruction~1_combout\,
	datad => \cu|Decoder0~3_combout\,
	combout => \rf|Mux23~6_combout\);

-- Location: LCCOMB_X107_Y35_N24
\d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~39_combout\ = (!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux23~3_combout\)) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- ((\rf|Mux23~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux23~3_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \rf|Mux23~6_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~39_combout\);

-- Location: LCCOMB_X107_Y35_N10
\d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~38_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux23~3_combout\)) # (!\m_rd|WriteReg[3]~3_combout\ & 
-- ((\rf|Mux23~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux23~3_combout\,
	datab => \m_rd|WriteReg[3]~3_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \rf|Mux23~6_combout\,
	combout => \d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~38_combout\);

-- Location: LCCOMB_X107_Y35_N28
\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~39_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~39_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[56]~38_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\);

-- Location: LCCOMB_X107_Y35_N18
\rf|Mux23~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \rf|Mux23~7_combout\ = (\m_rd|WriteReg[3]~3_combout\ & (\rf|Mux23~3_combout\)) # (!\m_rd|WriteReg[3]~3_combout\ & ((\rf|Mux23~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rf|Mux23~3_combout\,
	datac => \m_rd|WriteReg[3]~3_combout\,
	datad => \rf|Mux23~6_combout\,
	combout => \rf|Mux23~7_combout\);

-- Location: LCCOMB_X107_Y35_N12
\d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & ((\rf|Mux23~7_combout\))) # 
-- (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\,
	datad => \rf|Mux23~7_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\);

-- Location: LCCOMB_X107_Y43_N26
\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\) # 
-- ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & (((\d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\,
	combout => \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\);

-- Location: LCCOMB_X107_Y54_N0
\d_reg|o|WideOr6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|o|WideOr6~0_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ $ (((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	combout => \d_reg|o|WideOr6~0_combout\);

-- Location: LCCOMB_X107_Y54_N18
\d_reg|o|WideOr5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|o|WideOr5~0_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\) # (\d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\ $ 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & 
-- ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	combout => \d_reg|o|WideOr5~0_combout\);

-- Location: LCCOMB_X107_Y54_N12
\d_reg|o|WideOr4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|o|WideOr4~0_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\)) # (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & 
-- (\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\) # (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	combout => \d_reg|o|WideOr4~0_combout\);

-- Location: LCCOMB_X107_Y54_N6
\d_reg|o|WideOr3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|o|WideOr3~0_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\) # ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & 
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ $ 
-- (((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	combout => \d_reg|o|WideOr3~0_combout\);

-- Location: LCCOMB_X107_Y54_N4
\d_reg|o|WideOr2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|o|WideOr2~0_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\) # ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\))) # 
-- (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	combout => \d_reg|o|WideOr2~0_combout\);

-- Location: LCCOMB_X107_Y54_N26
\d_reg|o|WideOr1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|o|WideOr1~0_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\) # ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\ & 
-- \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & ((\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\) # 
-- ((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	combout => \d_reg|o|WideOr1~0_combout\);

-- Location: LCCOMB_X107_Y54_N24
\d_reg|o|WideOr0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|o|WideOr0~0_combout\ = (\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & ((!\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\) # 
-- (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))) # (!\d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & (\d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ $ 
-- (((\d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_reg|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datac => \d_reg|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	datad => \d_reg|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	combout => \d_reg|o|WideOr0~0_combout\);

-- Location: LCCOMB_X107_Y37_N10
\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\ $ (VCC)
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY(\d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\,
	datad => VCC,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X107_Y37_N12
\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ & (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & VCC)) # 
-- (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X107_Y37_N14
\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ & (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ $ (GND))) # 
-- (!\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & VCC))
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X107_Y37_N16
\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY(!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X107_Y37_N18
\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X107_Y39_N12
\d_reg|Div0|auto_generated|divider|divider|StageOut[23]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[62]~23_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\);

-- Location: LCCOMB_X107_Y37_N28
\d_reg|Div0|auto_generated|divider|divider|StageOut[23]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\);

-- Location: LCCOMB_X107_Y37_N24
\d_reg|Div0|auto_generated|divider|divider|StageOut[22]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\);

-- Location: LCCOMB_X107_Y37_N2
\d_reg|Div0|auto_generated|divider|divider|StageOut[22]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\);

-- Location: LCCOMB_X107_Y39_N6
\d_reg|Div0|auto_generated|divider|divider|StageOut[21]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\);

-- Location: LCCOMB_X107_Y39_N0
\d_reg|Div0|auto_generated|divider|divider|StageOut[21]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\);

-- Location: LCCOMB_X106_Y38_N10
\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~26_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~26_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\);

-- Location: LCCOMB_X107_Y39_N10
\d_reg|Div0|auto_generated|divider|divider|StageOut[20]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\);

-- Location: LCCOMB_X107_Y38_N22
\d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\) # 
-- ((!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[59]~40_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\);

-- Location: LCCOMB_X107_Y39_N22
\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\d_reg|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\) # (\d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\)))
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\d_reg|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\) # (\d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\,
	datad => VCC,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X107_Y39_N24
\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\d_reg|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\)))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\d_reg|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\ & 
-- (!\d_reg|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\)))
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\ & 
-- !\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X107_Y39_N26
\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\d_reg|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\)))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\d_reg|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\)))))
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\d_reg|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X107_Y39_N28
\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\ & 
-- !\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X107_Y39_N30
\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X107_Y37_N6
\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[60]~25_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\);

-- Location: LCCOMB_X107_Y39_N20
\d_reg|Div0|auto_generated|divider|divider|StageOut[28]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\);

-- Location: LCCOMB_X107_Y37_N20
\d_reg|Div0|auto_generated|divider|divider|StageOut[28]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[61]~24_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\);

-- Location: LCCOMB_X107_Y39_N2
\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\);

-- Location: LCCOMB_X106_Y39_N8
\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\);

-- Location: LCCOMB_X107_Y39_N14
\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\) # 
-- ((\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\);

-- Location: LCCOMB_X107_Y39_N18
\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~28_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\);

-- Location: LCCOMB_X107_Y39_N4
\d_reg|Div0|auto_generated|divider|divider|StageOut[25]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\);

-- Location: LCCOMB_X107_Y39_N8
\d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\) # 
-- ((!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|StageOut[58]~27_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\);

-- Location: LCCOMB_X106_Y39_N10
\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\d_reg|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\) # (\d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\)))
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\d_reg|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\) # (\d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\,
	datad => VCC,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X106_Y39_N12
\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\)))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\ & 
-- (!\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\)))
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\ & 
-- !\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X106_Y39_N14
\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\)))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\)))))
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X106_Y39_N16
\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\ & 
-- !\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X106_Y39_N18
\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\);

-- Location: LCCOMB_X106_Y39_N30
\d_reg|Div0|auto_generated|divider|divider|StageOut[33]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\) # 
-- ((\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\);

-- Location: LCCOMB_X106_Y39_N2
\d_reg|Div0|auto_generated|divider|divider|StageOut[33]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\);

-- Location: LCCOMB_X106_Y39_N0
\d_reg|Div0|auto_generated|divider|divider|StageOut[32]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\);

-- Location: LCCOMB_X106_Y39_N4
\d_reg|Div0|auto_generated|divider|divider|StageOut[32]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\) # 
-- ((!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\);

-- Location: LCCOMB_X106_Y39_N6
\d_reg|Div0|auto_generated|divider|divider|StageOut[31]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\) # 
-- ((\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\);

-- Location: LCCOMB_X106_Y38_N26
\d_reg|Div0|auto_generated|divider|divider|StageOut[31]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\);

-- Location: LCCOMB_X107_Y40_N22
\d_reg|Div0|auto_generated|divider|divider|StageOut[30]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\) # 
-- ((!\d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\,
	datad => \d_reg|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\);

-- Location: LCCOMB_X107_Y40_N16
\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ = (\d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\) # (\d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~32_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~29_combout\,
	datac => \d_reg|Mod0|auto_generated|divider|divider|StageOut[57]~32_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\);

-- Location: LCCOMB_X107_Y40_N30
\d_reg|Div0|auto_generated|divider|divider|StageOut[30]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\ = (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\);

-- Location: LCCOMB_X106_Y39_N20
\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\ = CARRY((\d_reg|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\) # (\d_reg|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\,
	datad => VCC,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\);

-- Location: LCCOMB_X106_Y39_N22
\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\ & 
-- !\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\);

-- Location: LCCOMB_X106_Y39_N24
\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ & ((\d_reg|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- (\d_reg|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\);

-- Location: LCCOMB_X106_Y39_N26
\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\ = CARRY((!\d_reg|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\ & 
-- !\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datad => VCC,
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\,
	cout => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\);

-- Location: LCCOMB_X106_Y39_N28
\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ = \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\,
	combout => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\);

-- Location: LCCOMB_X107_Y41_N22
\d_reg|t|WideOr6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|t|WideOr6~0_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ $ 
-- (((\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & 
-- (((!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_reg|t|WideOr6~0_combout\);

-- Location: LCCOMB_X107_Y37_N22
\d_reg|t|WideOr5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|t|WideOr5~0_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ $ (\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\)))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- (((!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|t|WideOr5~0_combout\);

-- Location: LCCOMB_X107_Y37_N0
\d_reg|t|WideOr4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|t|WideOr4~0_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & 
-- ((\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- (((!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|t|WideOr4~0_combout\);

-- Location: LCCOMB_X107_Y37_N8
\d_reg|t|WideOr3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|t|WideOr3~0_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ $ 
-- (((\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & 
-- (((!\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ & !\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010110011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|t|WideOr3~0_combout\);

-- Location: LCCOMB_X107_Y37_N30
\d_reg|t|WideOr2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|t|WideOr2~0_combout\ = ((\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))) # 
-- (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|t|WideOr2~0_combout\);

-- Location: LCCOMB_X107_Y37_N4
\d_reg|t|WideOr1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|t|WideOr1~0_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((!\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))) # 
-- (!\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ $ (!\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)) # 
-- (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|t|WideOr1~0_combout\);

-- Location: LCCOMB_X107_Y37_N26
\d_reg|t|WideOr0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_reg|t|WideOr0~0_combout\ = (\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ $ 
-- (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)))) # (!\d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (\d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\) # (\d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_reg|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_reg|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_reg|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_reg|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_reg|t|WideOr0~0_combout\);

-- Location: LCCOMB_X109_Y35_N10
\dm|Mux11~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux11~20_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux11~9_combout\)) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux11~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux11~9_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Mux11~19_combout\,
	combout => \dm|Mux11~20_combout\);

-- Location: LCCOMB_X109_Y33_N14
\dm|Mux12~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux12~20_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux12~9_combout\))) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux12~19_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \dm|Mux12~19_combout\,
	datac => \dm|Mux12~9_combout\,
	combout => \dm|Mux12~20_combout\);

-- Location: LCCOMB_X108_Y37_N20
\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\ = \dm|Mux12~20_combout\ $ (VCC)
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\ = CARRY(\dm|Mux12~20_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux12~20_combout\,
	datad => VCC,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\);

-- Location: LCCOMB_X108_Y37_N22
\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\ = (\dm|Mux11~20_combout\ & (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\ & VCC)) # (!\dm|Mux11~20_combout\ & 
-- (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\ = CARRY((!\dm|Mux11~20_combout\ & !\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux11~20_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~1\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\);

-- Location: LCCOMB_X108_Y37_N24
\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\ = (\dm|Mux10~20_combout\ & ((GND) # (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\))) # (!\dm|Mux10~20_combout\ & 
-- (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\ $ (GND)))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\ = CARRY((\dm|Mux10~20_combout\) # (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux10~20_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~3\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\);

-- Location: LCCOMB_X108_Y37_N26
\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\ = (\dm|Mux9~20_combout\ & (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\)) # (!\dm|Mux9~20_combout\ & 
-- ((\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\) # (GND)))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\ = CARRY((!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\) # (!\dm|Mux9~20_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \dm|Mux9~20_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~5\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\);

-- Location: LCCOMB_X108_Y37_N28
\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\ = (\dm|Mux8~20_combout\ & (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\ $ (GND))) # (!\dm|Mux8~20_combout\ & 
-- (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\ & VCC))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\ = CARRY((\dm|Mux8~20_combout\ & !\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \dm|Mux8~20_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~7\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\);

-- Location: LCCOMB_X108_Y37_N30
\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ = !\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~9\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\);

-- Location: LCCOMB_X109_Y37_N30
\d_data|Mod0|auto_generated|divider|divider|StageOut[54]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[54]~39_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux8~9_combout\))) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux8~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux8~19_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Mux8~9_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[54]~39_combout\);

-- Location: LCCOMB_X108_Y37_N10
\d_data|Mod0|auto_generated|divider|divider|StageOut[54]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[54]~28_combout\ = (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~8_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[54]~28_combout\);

-- Location: LCCOMB_X109_Y29_N18
\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\ & !\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~6_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\);

-- Location: LCCOMB_X110_Y38_N22
\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux9~9_combout\))) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux9~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux9~19_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Mux9~9_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\);

-- Location: LCCOMB_X110_Y38_N4
\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux10~9_combout\)) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux10~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux10~9_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Mux10~19_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\);

-- Location: LCCOMB_X108_Y37_N8
\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\ = (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~4_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\);

-- Location: LCCOMB_X109_Y33_N4
\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\ & !\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~2_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\);

-- Location: LCCOMB_X109_Y35_N28
\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux11~9_combout\)) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux11~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux11~9_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Mux11~19_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\);

-- Location: LCCOMB_X109_Y29_N28
\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~32_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\ & !\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~32_combout\);

-- Location: LCCOMB_X109_Y33_N26
\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux12~9_combout\)) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux12~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \dm|Mux12~9_combout\,
	datad => \dm|Mux12~19_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\);

-- Location: LCCOMB_X112_Y35_N2
\d_data|Mod0|auto_generated|divider|divider|StageOut[49]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[49]~45_combout\ = (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux13~9_combout\))) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux13~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux13~19_combout\,
	datab => \dm|Mux13~9_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[49]~45_combout\);

-- Location: LCCOMB_X113_Y35_N4
\d_data|Mod0|auto_generated|divider|divider|StageOut[49]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[49]~44_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux13~9_combout\)) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux13~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \dm|Mux13~9_combout\,
	datad => \dm|Mux13~19_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[49]~44_combout\);

-- Location: LCCOMB_X109_Y29_N0
\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\ = (((\d_data|Mod0|auto_generated|divider|divider|StageOut[49]~45_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[49]~44_combout\)))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\ = CARRY((\d_data|Mod0|auto_generated|divider|divider|StageOut[49]~45_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[49]~44_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[49]~45_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[49]~44_combout\,
	datad => VCC,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\);

-- Location: LCCOMB_X109_Y29_N2
\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\ & (((\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~32_combout\) # 
-- (\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\)))) # (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\ & (!\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~32_combout\ & 
-- (!\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\)))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\ = CARRY((!\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~32_combout\ & (!\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\ & 
-- !\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~32_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~1\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\);

-- Location: LCCOMB_X109_Y29_N4
\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\ & ((((\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\) # 
-- (\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\))))) # (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\) # 
-- ((\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\) # (GND))))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\ = CARRY((\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\) # ((\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\) # 
-- (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~3\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\);

-- Location: LCCOMB_X109_Y29_N6
\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\ & (((!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\)))) # 
-- (!\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\ & (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\)) # 
-- (!\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\) # (GND)))))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ = CARRY(((!\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\ & !\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\)) # 
-- (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111000011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~5\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\);

-- Location: LCCOMB_X109_Y29_N8
\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ & (((\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\) # 
-- (\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\)))) # (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ & ((((\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\) # 
-- (\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\)))))
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\ = CARRY((!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\) # 
-- (\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~7\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\);

-- Location: LCCOMB_X109_Y29_N10
\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\ = CARRY((!\d_data|Mod0|auto_generated|divider|divider|StageOut[54]~39_combout\ & (!\d_data|Mod0|auto_generated|divider|divider|StageOut[54]~28_combout\ & 
-- !\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[54]~39_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[54]~28_combout\,
	datad => VCC,
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~9\,
	cout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\);

-- Location: LCCOMB_X109_Y29_N12
\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ = \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[7]~11_cout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\);

-- Location: LCCOMB_X109_Y29_N30
\d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\) # 
-- ((\d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\)))) # (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & (((\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~40_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[6]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[53]~29_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\);

-- Location: LCCOMB_X109_Y29_N16
\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\) # 
-- ((\d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\)))) # (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & (((\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~41_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[52]~30_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[5]~6_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\);

-- Location: LCCOMB_X109_Y29_N26
\d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\) # 
-- ((\d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\)))) # (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & (((\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~31_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[4]~4_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[51]~42_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\);

-- Location: LCCOMB_X110_Y25_N0
\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\ $ (VCC)
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY(\d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\,
	datad => VCC,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X110_Y25_N2
\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ & (\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & VCC)) # 
-- (!\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ & !\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X110_Y25_N4
\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\ & (\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ $ (GND))) # 
-- (!\d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & VCC))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((\d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\ & !\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X110_Y25_N6
\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY(!\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X110_Y25_N8
\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X110_Y25_N16
\d_data|Mod1|auto_generated|divider|divider|StageOut[23]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\);

-- Location: LCCOMB_X110_Y25_N30
\d_data|Mod1|auto_generated|divider|divider|StageOut[23]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\);

-- Location: LCCOMB_X110_Y25_N26
\d_data|Mod1|auto_generated|divider|divider|StageOut[22]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\);

-- Location: LCCOMB_X110_Y25_N20
\d_data|Mod1|auto_generated|divider|divider|StageOut[22]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\ = (!\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\);

-- Location: LCCOMB_X110_Y25_N12
\d_data|Mod1|auto_generated|divider|divider|StageOut[21]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\ = (!\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\);

-- Location: LCCOMB_X110_Y25_N18
\d_data|Mod1|auto_generated|divider|divider|StageOut[21]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\);

-- Location: LCCOMB_X109_Y29_N14
\d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\) # 
-- ((!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~0_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[50]~43_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\);

-- Location: LCCOMB_X109_Y29_N20
\d_data|Mod0|auto_generated|divider|divider|StageOut[59]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~36_combout\ = (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~36_combout\);

-- Location: LCCOMB_X109_Y27_N28
\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[59]~36_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~36_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\);

-- Location: LCCOMB_X111_Y26_N28
\d_data|Mod1|auto_generated|divider|divider|StageOut[20]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\ = (!\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\);

-- Location: LCCOMB_X109_Y29_N24
\d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\) # 
-- ((!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\);

-- Location: LCCOMB_X111_Y25_N10
\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\d_data|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\) # (\d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\)))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\d_data|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\) # (\d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~36_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\,
	datad => VCC,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X111_Y25_N12
\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\d_data|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\ & 
-- (!\d_data|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\)))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\ & 
-- !\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[21]~35_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[21]~34_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X111_Y25_N14
\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\d_data|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\d_data|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\)))))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[22]~32_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[22]~33_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X111_Y25_N16
\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\ & 
-- !\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[23]~31_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[23]~30_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X111_Y25_N18
\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X110_Y25_N22
\d_data|Mod1|auto_generated|divider|divider|StageOut[28]~56\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- (\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\)) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\);

-- Location: LCCOMB_X111_Y25_N0
\d_data|Mod1|auto_generated|divider|divider|StageOut[28]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ & !\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\);

-- Location: LCCOMB_X111_Y26_N22
\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\);

-- Location: LCCOMB_X110_Y25_N28
\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- (\d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\)) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\);

-- Location: LCCOMB_X112_Y26_N4
\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\);

-- Location: LCCOMB_X111_Y26_N20
\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\) # 
-- ((\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[20]~49_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\);

-- Location: LCCOMB_X110_Y26_N12
\d_data|Mod0|auto_generated|divider|divider|StageOut[58]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~37_combout\ = (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~37_combout\);

-- Location: LCCOMB_X113_Y35_N30
\d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux13~9_combout\))) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux13~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \dm|Mux13~19_combout\,
	datac => \dm|Mux13~9_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\);

-- Location: LCCOMB_X110_Y26_N16
\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[58]~37_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~37_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\);

-- Location: LCCOMB_X111_Y26_N0
\d_data|Mod1|auto_generated|divider|divider|StageOut[25]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\ = (!\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\);

-- Location: LCCOMB_X110_Y26_N20
\d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\) # 
-- ((\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\ & !\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\);

-- Location: LCCOMB_X111_Y26_N6
\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\d_data|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\) # (\d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\)))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\d_data|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\) # (\d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~40_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\,
	datad => VCC,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X111_Y26_N8
\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\ & 
-- (!\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\)))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\ & 
-- !\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~39_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X111_Y26_N10
\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\)))))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~38_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X111_Y26_N12
\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\ & 
-- !\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[28]~56_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[28]~37_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X111_Y26_N14
\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\);

-- Location: LCCOMB_X111_Y26_N26
\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\) # 
-- ((!\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[25]~51_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\);

-- Location: LCCOMB_X111_Y26_N24
\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\ = (!\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\);

-- Location: LCCOMB_X111_Y26_N16
\d_data|Mod1|auto_generated|divider|divider|StageOut[33]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\ = (!\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\);

-- Location: LCCOMB_X111_Y26_N18
\d_data|Mod1|auto_generated|divider|divider|StageOut[33]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\) # 
-- ((!\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[27]~57_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\);

-- Location: LCCOMB_X111_Y26_N2
\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ & !\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\);

-- Location: LCCOMB_X111_Y26_N4
\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\) # 
-- ((!\d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[26]~50_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\);

-- Location: LCCOMB_X112_Y34_N18
\d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux14~9_combout\))) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux14~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux14~19_combout\,
	datab => \dm|Mux14~9_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\);

-- Location: LCCOMB_X109_Y35_N22
\d_data|Mod0|auto_generated|divider|divider|StageOut[48]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[48]~51_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux14~9_combout\)) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux14~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \dm|Mux14~9_combout\,
	datad => \dm|Mux14~19_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[48]~51_combout\);

-- Location: LCCOMB_X109_Y35_N4
\d_data|Mod0|auto_generated|divider|divider|StageOut[48]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[48]~52_combout\ = (!\d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux14~9_combout\)) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux14~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~10_combout\,
	datac => \dm|Mux14~9_combout\,
	datad => \dm|Mux14~19_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[48]~52_combout\);

-- Location: LCCOMB_X109_Y35_N14
\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[48]~51_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[48]~52_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[48]~51_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[48]~52_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\);

-- Location: LCCOMB_X110_Y26_N10
\d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\) # 
-- ((!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\);

-- Location: LCCOMB_X110_Y26_N22
\d_data|Mod0|auto_generated|divider|divider|StageOut[57]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~38_combout\ = (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~38_combout\);

-- Location: LCCOMB_X110_Y26_N14
\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[57]~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~38_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\);

-- Location: LCCOMB_X111_Y26_N30
\d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\ = (!\d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\);

-- Location: LCCOMB_X112_Y26_N14
\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\ = (((\d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\) # (\d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\)))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ = CARRY((\d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\) # (\d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\,
	datad => VCC,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\);

-- Location: LCCOMB_X112_Y26_N16
\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ & (((\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\ & 
-- (!\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\)))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\ & 
-- !\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~3\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\);

-- Location: LCCOMB_X112_Y26_N18
\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & (((\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & ((((\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\)))))
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~5\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\);

-- Location: LCCOMB_X112_Y26_N20
\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\ = CARRY((!\d_data|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\ & 
-- !\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[33]~52_combout\,
	datad => VCC,
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~7\,
	cout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\);

-- Location: LCCOMB_X112_Y26_N22
\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ = \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[4]~9_cout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\);

-- Location: LCCOMB_X112_Y26_N24
\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\) # 
-- ((\d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & (((\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~54_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[31]~43_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[2]~4_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\);

-- Location: LCCOMB_X112_Y26_N2
\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\) # 
-- ((\d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & (((\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~55_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[1]~2_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[30]~44_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\);

-- Location: LCCOMB_X112_Y26_N10
\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\) # 
-- ((\d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & (((\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~42_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[32]~53_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[3]~6_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\);

-- Location: LCCOMB_X109_Y35_N8
\d_data|Mod0|auto_generated|divider|divider|StageOut[56]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[56]~47_combout\ = (!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux15~9_combout\)) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux15~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \dm|Mux15~9_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Mux15~19_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[56]~47_combout\);

-- Location: LCCOMB_X109_Y35_N18
\d_data|Mod0|auto_generated|divider|divider|StageOut[56]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod0|auto_generated|divider|divider|StageOut[56]~46_combout\ = (\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & ((\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux15~9_combout\)) # 
-- (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux15~19_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \dm|Mux15~9_combout\,
	datac => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	datad => \dm|Mux15~19_combout\,
	combout => \d_data|Mod0|auto_generated|divider|divider|StageOut[56]~46_combout\);

-- Location: LCCOMB_X109_Y35_N24
\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[56]~47_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[56]~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[56]~47_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[56]~46_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\);

-- Location: LCCOMB_X113_Y35_N12
\dm|Mux15~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \dm|Mux15~20_combout\ = (\alu|Add0|auto_generated|result_int[5]~10_combout\ & (\dm|Mux15~9_combout\)) # (!\alu|Add0|auto_generated|result_int[5]~10_combout\ & ((\dm|Mux15~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \dm|Mux15~9_combout\,
	datab => \dm|Mux15~19_combout\,
	datad => \alu|Add0|auto_generated|result_int[5]~10_combout\,
	combout => \dm|Mux15~20_combout\);

-- Location: LCCOMB_X113_Y35_N18
\d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\ = (\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & ((\dm|Mux15~20_combout\))) # 
-- (!\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\ & (\d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[0]~0_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|add_sub_7_result_int[5]~10_combout\,
	datad => \dm|Mux15~20_combout\,
	combout => \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\);

-- Location: LCCOMB_X114_Y19_N20
\d_data|o|WideOr6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|o|WideOr6~0_combout\ = (\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & (((\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ $ (((!\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000111100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	combout => \d_data|o|WideOr6~0_combout\);

-- Location: LCCOMB_X114_Y19_N14
\d_data|o|WideOr5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|o|WideOr5~0_combout\ = (\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\) # (\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ $ 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & (\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	combout => \d_data|o|WideOr5~0_combout\);

-- Location: LCCOMB_X114_Y19_N4
\d_data|o|WideOr4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|o|WideOr4~0_combout\ = (\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & (((\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & 
-- (\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\) # (!\d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	combout => \d_data|o|WideOr4~0_combout\);

-- Location: LCCOMB_X114_Y19_N26
\d_data|o|WideOr3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|o|WideOr3~0_combout\ = (\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\) # ((\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & 
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & (\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ $ 
-- (((!\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100111100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	combout => \d_data|o|WideOr3~0_combout\);

-- Location: LCCOMB_X114_Y19_N28
\d_data|o|WideOr2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|o|WideOr2~0_combout\ = (\d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\) # ((\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\))) # 
-- (!\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & (\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	combout => \d_data|o|WideOr2~0_combout\);

-- Location: LCCOMB_X114_Y19_N10
\d_data|o|WideOr1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|o|WideOr1~0_combout\ = (\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\) # ((\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ & 
-- \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & ((\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\) # 
-- ((!\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110111100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	combout => \d_data|o|WideOr1~0_combout\);

-- Location: LCCOMB_X114_Y19_N0
\d_data|o|WideOr0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|o|WideOr0~0_combout\ = (\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & (!\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\ & ((!\d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\) # 
-- (!\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\)))) # (!\d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\ & (\d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\ $ 
-- ((\d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011000011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod1|auto_generated|divider|divider|StageOut[37]~47_combout\,
	datab => \d_data|Mod1|auto_generated|divider|divider|StageOut[36]~46_combout\,
	datac => \d_data|Mod1|auto_generated|divider|divider|StageOut[38]~48_combout\,
	datad => \d_data|Mod1|auto_generated|divider|divider|StageOut[35]~45_combout\,
	combout => \d_data|o|WideOr0~0_combout\);

-- Location: LCCOMB_X110_Y27_N18
\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\ $ (VCC)
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY(\d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\,
	datad => VCC,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X110_Y27_N20
\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ & (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & VCC)) # 
-- (!\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ & (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X110_Y27_N22
\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\ & (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ $ (GND))) # 
-- (!\d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\ & (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & VCC))
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((\d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X110_Y27_N24
\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY(!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X110_Y27_N26
\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X110_Y27_N30
\d_data|Div0|auto_generated|divider|divider|StageOut[23]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[62]~33_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\);

-- Location: LCCOMB_X110_Y27_N16
\d_data|Div0|auto_generated|divider|divider|StageOut[23]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\);

-- Location: LCCOMB_X109_Y27_N16
\d_data|Div0|auto_generated|divider|divider|StageOut[22]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\);

-- Location: LCCOMB_X110_Y27_N14
\d_data|Div0|auto_generated|divider|divider|StageOut[22]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\ = (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\);

-- Location: LCCOMB_X110_Y27_N12
\d_data|Div0|auto_generated|divider|divider|StageOut[21]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\);

-- Location: LCCOMB_X110_Y27_N28
\d_data|Div0|auto_generated|divider|divider|StageOut[21]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\ = (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\);

-- Location: LCCOMB_X109_Y29_N22
\d_data|Div0|auto_generated|divider|divider|StageOut[20]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\) # 
-- ((!\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\ & \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[3]~2_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\);

-- Location: LCCOMB_X109_Y27_N14
\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[59]~36_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~48_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[59]~36_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\);

-- Location: LCCOMB_X109_Y27_N30
\d_data|Div0|auto_generated|divider|divider|StageOut[20]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\);

-- Location: LCCOMB_X110_Y27_N0
\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\d_data|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\) # (\d_data|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\)))
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\d_data|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\) # (\d_data|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[20]~36_combout\,
	datad => VCC,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X110_Y27_N2
\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\d_data|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\)))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\d_data|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\ & 
-- (!\d_data|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\)))
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\ & (!\d_data|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\ & 
-- !\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[21]~34_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[21]~35_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X110_Y27_N4
\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\d_data|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\)))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\d_data|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\)))))
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\d_data|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[22]~32_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[22]~33_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X110_Y27_N6
\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ & (!\d_data|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\ & 
-- !\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[23]~31_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X110_Y27_N8
\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X109_Y27_N10
\d_data|Div0|auto_generated|divider|divider|StageOut[28]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|StageOut[61]~34_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\);

-- Location: LCCOMB_X109_Y27_N8
\d_data|Div0|auto_generated|divider|divider|StageOut[28]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\ = (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\);

-- Location: LCCOMB_X109_Y27_N6
\d_data|Div0|auto_generated|divider|divider|StageOut[27]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\ = (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\);

-- Location: LCCOMB_X110_Y27_N10
\d_data|Div0|auto_generated|divider|divider|StageOut[27]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- (\d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\)) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[60]~35_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\);

-- Location: LCCOMB_X109_Y27_N12
\d_data|Div0|auto_generated|divider|divider|StageOut[26]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\ = (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\);

-- Location: LCCOMB_X109_Y27_N2
\d_data|Div0|auto_generated|divider|divider|StageOut[26]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\) # 
-- ((\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[20]~45_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\);

-- Location: LCCOMB_X110_Y26_N24
\d_data|Div0|auto_generated|divider|divider|StageOut[25]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\) # 
-- ((\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\ & !\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[2]~0_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\);

-- Location: LCCOMB_X110_Y26_N0
\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[58]~37_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~37_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[58]~49_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\);

-- Location: LCCOMB_X109_Y26_N0
\d_data|Div0|auto_generated|divider|divider|StageOut[25]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\);

-- Location: LCCOMB_X109_Y27_N18
\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\d_data|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\) # (\d_data|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\)))
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\d_data|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\) # (\d_data|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[25]~40_combout\,
	datad => VCC,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X109_Y27_N20
\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\d_data|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\)))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\d_data|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\ & 
-- (!\d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\)))
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\ & (!\d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\ & 
-- !\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[26]~39_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X109_Y27_N22
\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\d_data|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\)))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\d_data|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\)))))
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\d_data|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[27]~38_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X109_Y27_N24
\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\ & (!\d_data|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\ & 
-- !\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[28]~52_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[28]~37_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X109_Y27_N26
\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\);

-- Location: LCCOMB_X109_Y26_N10
\d_data|Div0|auto_generated|divider|divider|StageOut[33]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\ = (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\);

-- Location: LCCOMB_X109_Y27_N0
\d_data|Div0|auto_generated|divider|divider|StageOut[33]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\) # 
-- ((!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[27]~53_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\);

-- Location: LCCOMB_X109_Y27_N4
\d_data|Div0|auto_generated|divider|divider|StageOut[32]~49\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\) # 
-- ((\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|StageOut[26]~46_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\);

-- Location: LCCOMB_X109_Y26_N16
\d_data|Div0|auto_generated|divider|divider|StageOut[32]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\);

-- Location: LCCOMB_X109_Y26_N6
\d_data|Div0|auto_generated|divider|divider|StageOut[31]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\);

-- Location: LCCOMB_X110_Y26_N18
\d_data|Div0|auto_generated|divider|divider|StageOut[31]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\) # 
-- ((!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[25]~47_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\);

-- Location: LCCOMB_X110_Y26_N26
\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\ = (\d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\) # (\d_data|Mod0|auto_generated|divider|divider|StageOut[57]~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~38_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\);

-- Location: LCCOMB_X109_Y26_N8
\d_data|Div0|auto_generated|divider|divider|StageOut[30]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\ = (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[0]~10_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\);

-- Location: LCCOMB_X110_Y26_N28
\d_data|Div0|auto_generated|divider|divider|StageOut[30]~51\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((\d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\) # 
-- ((\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\ & !\d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Mod0|auto_generated|divider|divider|StageOut[57]~50_combout\,
	datab => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[1]~14_combout\,
	datac => \d_data|Mod0|auto_generated|divider|divider|add_sub_7_result_int[8]~12_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \d_data|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\);

-- Location: LCCOMB_X109_Y26_N20
\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\ = CARRY((\d_data|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\) # (\d_data|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[30]~44_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[30]~51_combout\,
	datad => VCC,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\);

-- Location: LCCOMB_X109_Y26_N22
\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\ & (!\d_data|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\ & 
-- !\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[31]~43_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[31]~50_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[1]~1_cout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\);

-- Location: LCCOMB_X109_Y26_N24
\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\ & ((\d_data|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\) # 
-- (\d_data|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[32]~49_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[32]~42_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[2]~3_cout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\);

-- Location: LCCOMB_X109_Y26_N26
\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\ = CARRY((!\d_data|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\ & (!\d_data|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\ & 
-- !\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|StageOut[33]~48_combout\,
	datad => VCC,
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[3]~5_cout\,
	cout => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\);

-- Location: LCCOMB_X109_Y26_N28
\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ = \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[4]~7_cout\,
	combout => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\);

-- Location: LCCOMB_X110_Y26_N4
\d_data|t|WideOr6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|t|WideOr6~0_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ $ 
-- (((\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & 
-- (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101110010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	combout => \d_data|t|WideOr6~0_combout\);

-- Location: LCCOMB_X110_Y26_N2
\d_data|t|WideOr5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|t|WideOr5~0_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ $ (\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\)))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- (((!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011100011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	combout => \d_data|t|WideOr5~0_combout\);

-- Location: LCCOMB_X109_Y26_N30
\d_data|t|WideOr4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|t|WideOr4~0_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & 
-- ((\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|t|WideOr4~0_combout\);

-- Location: LCCOMB_X109_Y26_N12
\d_data|t|WideOr3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|t|WideOr3~0_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ $ 
-- (((\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & 
-- (((!\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ & !\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010111010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|t|WideOr3~0_combout\);

-- Location: LCCOMB_X109_Y26_N18
\d_data|t|WideOr2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|t|WideOr2~0_combout\ = ((\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & ((!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))) # 
-- (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|t|WideOr2~0_combout\);

-- Location: LCCOMB_X109_Y26_N4
\d_data|t|WideOr1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|t|WideOr1~0_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- ((!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (!\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))) 
-- # (!\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\ & ((\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ $ (!\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)) # 
-- (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111101010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|t|WideOr1~0_combout\);

-- Location: LCCOMB_X109_Y26_N2
\d_data|t|WideOr0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \d_data|t|WideOr0~0_combout\ = (\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ $ 
-- (((\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))) # (!\d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ & (\d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\) # (\d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d_data|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \d_data|Div0|auto_generated|divider|divider|add_sub_7_result_int[5]~8_combout\,
	datac => \d_data|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	datad => \d_data|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \d_data|t|WideOr0~0_combout\);

ww_reg_probe_segments(0) <= \reg_probe_segments[0]~output_o\;

ww_reg_probe_segments(1) <= \reg_probe_segments[1]~output_o\;

ww_reg_probe_segments(2) <= \reg_probe_segments[2]~output_o\;

ww_reg_probe_segments(3) <= \reg_probe_segments[3]~output_o\;

ww_reg_probe_segments(4) <= \reg_probe_segments[4]~output_o\;

ww_reg_probe_segments(5) <= \reg_probe_segments[5]~output_o\;

ww_reg_probe_segments(6) <= \reg_probe_segments[6]~output_o\;

ww_reg_probe_segments(7) <= \reg_probe_segments[7]~output_o\;

ww_reg_probe_segments(8) <= \reg_probe_segments[8]~output_o\;

ww_reg_probe_segments(9) <= \reg_probe_segments[9]~output_o\;

ww_reg_probe_segments(10) <= \reg_probe_segments[10]~output_o\;

ww_reg_probe_segments(11) <= \reg_probe_segments[11]~output_o\;

ww_reg_probe_segments(12) <= \reg_probe_segments[12]~output_o\;

ww_reg_probe_segments(13) <= \reg_probe_segments[13]~output_o\;

ww_data_probe_segments(0) <= \data_probe_segments[0]~output_o\;

ww_data_probe_segments(1) <= \data_probe_segments[1]~output_o\;

ww_data_probe_segments(2) <= \data_probe_segments[2]~output_o\;

ww_data_probe_segments(3) <= \data_probe_segments[3]~output_o\;

ww_data_probe_segments(4) <= \data_probe_segments[4]~output_o\;

ww_data_probe_segments(5) <= \data_probe_segments[5]~output_o\;

ww_data_probe_segments(6) <= \data_probe_segments[6]~output_o\;

ww_data_probe_segments(7) <= \data_probe_segments[7]~output_o\;

ww_data_probe_segments(8) <= \data_probe_segments[8]~output_o\;

ww_data_probe_segments(9) <= \data_probe_segments[9]~output_o\;

ww_data_probe_segments(10) <= \data_probe_segments[10]~output_o\;

ww_data_probe_segments(11) <= \data_probe_segments[11]~output_o\;

ww_data_probe_segments(12) <= \data_probe_segments[12]~output_o\;

ww_data_probe_segments(13) <= \data_probe_segments[13]~output_o\;
END structure;


