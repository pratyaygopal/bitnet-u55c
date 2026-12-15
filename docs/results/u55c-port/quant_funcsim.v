// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
// Date        : Thu Dec  3 00:15:26 2026
// Host        : linux-ssh-02.ews.illinois.edu running 64-bit Red Hat Enterprise Linux 9.9 (Plow)
// Command     : write_verilog -force -mode funcsim
//               /home/pratyay2/fpga_bitnet_u55c/build/u55c_quant_netlist/quant_funcsim.v
// Design      : bf16_quant_element
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xcu55c-fsvh2892-2L-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
module bf16_quant_element
   (clk,
    resetn,
    in_valid,
    in_ready,
    in_value,
    in_scale,
    in_bank,
    in_last,
    in_error,
    out_valid,
    out_ready,
    out_coefficient,
    out_q,
    out_last,
    out_error);
  input clk;
  input resetn;
  input in_valid;
  output in_ready;
  input [15:0]in_value;
  input [31:0]in_scale;
  input [7:0]in_bank;
  input in_last;
  input in_error;
  output out_valid;
  input out_ready;
  output [15:0]out_coefficient;
  output [7:0]out_q;
  output out_last;
  output out_error;

  wire [22:0]A;
  wire CEA2;
  wire [7:0]bank_q;
  wire clk;
  wire [14:0]coefficient_q;
  wire \coefficient_q[0]_i_1_n_0 ;
  wire \coefficient_q[10]_i_1_n_0 ;
  wire \coefficient_q[11]_i_1_n_0 ;
  wire \coefficient_q[12]_i_1_n_0 ;
  wire \coefficient_q[13]_i_1_n_0 ;
  wire \coefficient_q[14]_i_10_n_0 ;
  wire \coefficient_q[14]_i_11_n_0 ;
  wire \coefficient_q[14]_i_12_n_0 ;
  wire \coefficient_q[14]_i_13_n_0 ;
  wire \coefficient_q[14]_i_14_n_0 ;
  wire \coefficient_q[14]_i_15_n_0 ;
  wire \coefficient_q[14]_i_16_n_0 ;
  wire \coefficient_q[14]_i_17_n_0 ;
  wire \coefficient_q[14]_i_1_n_0 ;
  wire \coefficient_q[14]_i_3_n_0 ;
  wire \coefficient_q[14]_i_4_n_0 ;
  wire \coefficient_q[14]_i_5_n_0 ;
  wire \coefficient_q[14]_i_6_n_0 ;
  wire \coefficient_q[14]_i_7_n_0 ;
  wire \coefficient_q[14]_i_8_n_0 ;
  wire \coefficient_q[14]_i_9_n_0 ;
  wire \coefficient_q[1]_i_1_n_0 ;
  wire \coefficient_q[2]_i_1_n_0 ;
  wire \coefficient_q[3]_i_1_n_0 ;
  wire \coefficient_q[4]_i_1_n_0 ;
  wire \coefficient_q[5]_i_1_n_0 ;
  wire \coefficient_q[6]_i_1_n_0 ;
  wire \coefficient_q[7]_i_1_n_0 ;
  wire \coefficient_q[8]_i_1_n_0 ;
  wire \coefficient_q[9]_i_1_n_0 ;
  wire \coefficient_q_reg[11]_i_2_n_98 ;
  wire \coefficient_q_reg[11]_i_2_n_99 ;
  wire \coefficient_q_reg[13]_i_2_n_98 ;
  wire \coefficient_q_reg[13]_i_2_n_99 ;
  wire \coefficient_q_reg[14]_i_2_n_47 ;
  wire \coefficient_q_reg[1]_i_2_n_98 ;
  wire \coefficient_q_reg[1]_i_2_n_99 ;
  wire \coefficient_q_reg[3]_i_2_n_98 ;
  wire \coefficient_q_reg[3]_i_2_n_99 ;
  wire \coefficient_q_reg[5]_i_2_n_98 ;
  wire \coefficient_q_reg[5]_i_2_n_99 ;
  wire \coefficient_q_reg[7]_i_2_n_98 ;
  wire \coefficient_q_reg[7]_i_2_n_99 ;
  wire \coefficient_q_reg[9]_i_2_n_98 ;
  wire \coefficient_q_reg[9]_i_2_n_99 ;
  wire [31:0]data1;
  wire [7:0]detect_bank;
  wire detect_error;
  wire [10:0]detect_integer_shift_q;
  wire [10:0]detect_integer_shift_q0;
  wire \detect_integer_shift_q[10]_i_2_n_0 ;
  wire \detect_integer_shift_q[10]_i_3_n_0 ;
  wire \detect_integer_shift_q[7]_i_10_n_0 ;
  wire \detect_integer_shift_q[7]_i_11_n_0 ;
  wire \detect_integer_shift_q[7]_i_12_n_0 ;
  wire \detect_integer_shift_q[7]_i_13_n_0 ;
  wire \detect_integer_shift_q[7]_i_14_n_0 ;
  wire \detect_integer_shift_q[7]_i_15_n_0 ;
  wire \detect_integer_shift_q[7]_i_16_n_0 ;
  wire \detect_integer_shift_q[7]_i_2_n_0 ;
  wire \detect_integer_shift_q[7]_i_3_n_0 ;
  wire \detect_integer_shift_q[7]_i_4_n_0 ;
  wire \detect_integer_shift_q[7]_i_5_n_0 ;
  wire \detect_integer_shift_q[7]_i_6_n_0 ;
  wire \detect_integer_shift_q[7]_i_7_n_0 ;
  wire \detect_integer_shift_q[7]_i_8_n_0 ;
  wire \detect_integer_shift_q[7]_i_9_n_0 ;
  wire \detect_integer_shift_q_reg[10]_i_1_n_6 ;
  wire \detect_integer_shift_q_reg[10]_i_1_n_7 ;
  wire \detect_integer_shift_q_reg[7]_i_1_n_0 ;
  wire \detect_integer_shift_q_reg[7]_i_1_n_1 ;
  wire \detect_integer_shift_q_reg[7]_i_1_n_2 ;
  wire \detect_integer_shift_q_reg[7]_i_1_n_3 ;
  wire \detect_integer_shift_q_reg[7]_i_1_n_4 ;
  wire \detect_integer_shift_q_reg[7]_i_1_n_5 ;
  wire \detect_integer_shift_q_reg[7]_i_1_n_6 ;
  wire \detect_integer_shift_q_reg[7]_i_1_n_7 ;
  wire detect_last;
  wire detect_overflow;
  wire detect_overflow_i_1_n_0;
  wire detect_overflow_i_2_n_0;
  wire detect_overflow_i_3_n_0;
  wire detect_overflow_i_4_n_0;
  wire detect_overflow_i_5_n_0;
  wire detect_overflow_i_6_n_0;
  wire detect_overflow_i_7_n_0;
  wire detect_overflow_i_8_n_0;
  wire detect_overflow_reg_n_0;
  wire detect_sign;
  wire detect_valid;
  wire detect_valid_i_1_n_0;
  wire error_q;
  wire g0_b0_n_0;
  wire g0_b10_n_0;
  wire g0_b11_n_0;
  wire g0_b12_n_0;
  wire g0_b13_n_0;
  wire g0_b1_n_0;
  wire g0_b2_n_0;
  wire g0_b3_n_0;
  wire g0_b4_n_0;
  wire g0_b5_n_0;
  wire g0_b6_n_0;
  wire g0_b7_n_0;
  wire g0_b8_n_0;
  wire g0_b9_n_0;
  wire g1_b10_n_0;
  wire g1_b11_n_0;
  wire g1_b12_n_0;
  wire g1_b13_n_0;
  wire g1_b14_n_0;
  wire g1_b6_n_0;
  wire g1_b7_n_0;
  wire g1_b8_n_0;
  wire g1_b9_n_0;
  wire [7:0]in_bank;
  wire in_error;
  wire in_last;
  wire in_ready;
  wire [31:0]in_scale;
  wire in_valid;
  wire [15:0]in_value;
  wire last_q;
  wire [7:7]level_bank;
  wire level_error;
  wire level_error0;
  wire level_error_i_100_n_0;
  wire level_error_i_101_n_0;
  wire level_error_i_102_n_0;
  wire level_error_i_103_n_0;
  wire level_error_i_104_n_0;
  wire level_error_i_105_n_0;
  wire level_error_i_106_n_0;
  wire level_error_i_107_n_0;
  wire level_error_i_108_n_0;
  wire level_error_i_109_n_0;
  wire level_error_i_10_n_0;
  wire level_error_i_110_n_0;
  wire level_error_i_111_n_0;
  wire level_error_i_112_n_0;
  wire level_error_i_113_n_0;
  wire level_error_i_114_n_0;
  wire level_error_i_115_n_0;
  wire level_error_i_116_n_0;
  wire level_error_i_117_n_0;
  wire level_error_i_118_n_0;
  wire level_error_i_119_n_0;
  wire level_error_i_11_n_0;
  wire level_error_i_120_n_0;
  wire level_error_i_121_n_0;
  wire level_error_i_122_n_0;
  wire level_error_i_123_n_0;
  wire level_error_i_124_n_0;
  wire level_error_i_125_n_0;
  wire level_error_i_126_n_0;
  wire level_error_i_12_n_0;
  wire level_error_i_13_n_0;
  wire level_error_i_14_n_0;
  wire level_error_i_15_n_0;
  wire level_error_i_16_n_0;
  wire level_error_i_17_n_0;
  wire level_error_i_18_n_0;
  wire level_error_i_19_n_0;
  wire level_error_i_20_n_0;
  wire level_error_i_23_n_0;
  wire level_error_i_24_n_0;
  wire level_error_i_25_n_0;
  wire level_error_i_26_n_0;
  wire level_error_i_28_n_0;
  wire level_error_i_29_n_0;
  wire level_error_i_2_n_0;
  wire level_error_i_30_n_0;
  wire level_error_i_31_n_0;
  wire level_error_i_32_n_0;
  wire level_error_i_33_n_0;
  wire level_error_i_34_n_0;
  wire level_error_i_35_n_0;
  wire level_error_i_36_n_0;
  wire level_error_i_37_n_0;
  wire level_error_i_38_n_0;
  wire level_error_i_39_n_0;
  wire level_error_i_3_n_0;
  wire level_error_i_40_n_0;
  wire level_error_i_41_n_0;
  wire level_error_i_42_n_0;
  wire level_error_i_43_n_0;
  wire level_error_i_44_n_0;
  wire level_error_i_45_n_0;
  wire level_error_i_46_n_0;
  wire level_error_i_47_n_0;
  wire level_error_i_48_n_0;
  wire level_error_i_49_n_0;
  wire level_error_i_4_n_0;
  wire level_error_i_5_n_0;
  wire level_error_i_6_n_0;
  wire level_error_i_74_n_0;
  wire level_error_i_75_n_0;
  wire level_error_i_76_n_0;
  wire level_error_i_77_n_0;
  wire level_error_i_78_n_0;
  wire level_error_i_79_n_0;
  wire level_error_i_7_n_0;
  wire level_error_i_80_n_0;
  wire level_error_i_81_n_0;
  wire level_error_i_82_n_0;
  wire level_error_i_83_n_0;
  wire level_error_i_84_n_0;
  wire level_error_i_85_n_0;
  wire level_error_i_86_n_0;
  wire level_error_i_87_n_0;
  wire level_error_i_88_n_0;
  wire level_error_i_89_n_0;
  wire level_error_i_8_n_0;
  wire level_error_i_90_n_0;
  wire level_error_i_91_n_0;
  wire level_error_i_92_n_0;
  wire level_error_i_93_n_0;
  wire level_error_i_94_n_0;
  wire level_error_i_95_n_0;
  wire level_error_i_96_n_0;
  wire level_error_i_97_n_0;
  wire level_error_i_98_n_0;
  wire level_error_i_99_n_0;
  wire level_error_i_9_n_0;
  wire level_error_reg_i_21_n_1;
  wire level_error_reg_i_21_n_2;
  wire level_error_reg_i_21_n_3;
  wire level_error_reg_i_21_n_4;
  wire level_error_reg_i_21_n_5;
  wire level_error_reg_i_21_n_6;
  wire level_error_reg_i_21_n_7;
  wire level_error_reg_i_22_n_0;
  wire level_error_reg_i_22_n_1;
  wire level_error_reg_i_22_n_2;
  wire level_error_reg_i_22_n_3;
  wire level_error_reg_i_22_n_4;
  wire level_error_reg_i_22_n_5;
  wire level_error_reg_i_22_n_6;
  wire level_error_reg_i_22_n_7;
  wire level_error_reg_i_27_n_0;
  wire level_error_reg_i_27_n_1;
  wire level_error_reg_i_27_n_2;
  wire level_error_reg_i_27_n_3;
  wire level_error_reg_i_27_n_4;
  wire level_error_reg_i_27_n_5;
  wire level_error_reg_i_27_n_6;
  wire level_error_reg_i_27_n_7;
  wire level_last;
  wire level_sign;
  wire level_sign_reg_n_0;
  wire level_valid;
  wire level_valid_i_1_n_0;
  wire mantissa0;
  wire [7:0]operand_bank;
  wire operand_error;
  wire operand_error0;
  wire operand_error_i_2_n_0;
  wire operand_error_i_3_n_0;
  wire operand_error_i_4_n_0;
  wire operand_error_i_5_n_0;
  wire operand_error_i_6_n_0;
  wire operand_error_i_7_n_0;
  wire operand_last;
  wire operand_power;
  wire [9:0]operand_power0;
  wire \operand_power[7]_i_10_n_0 ;
  wire \operand_power[7]_i_11_n_0 ;
  wire \operand_power[7]_i_12_n_0 ;
  wire \operand_power[7]_i_13_n_0 ;
  wire \operand_power[7]_i_14_n_0 ;
  wire \operand_power[7]_i_2_n_0 ;
  wire \operand_power[7]_i_3_n_0 ;
  wire \operand_power[7]_i_4_n_0 ;
  wire \operand_power[7]_i_5_n_0 ;
  wire \operand_power[7]_i_6_n_0 ;
  wire \operand_power[7]_i_7_n_0 ;
  wire \operand_power[7]_i_8_n_0 ;
  wire \operand_power[7]_i_9_n_0 ;
  wire \operand_power[9]_i_2_n_0 ;
  wire \operand_power_reg[7]_i_1_n_0 ;
  wire \operand_power_reg[7]_i_1_n_1 ;
  wire \operand_power_reg[7]_i_1_n_2 ;
  wire \operand_power_reg[7]_i_1_n_3 ;
  wire \operand_power_reg[7]_i_1_n_4 ;
  wire \operand_power_reg[7]_i_1_n_5 ;
  wire \operand_power_reg[7]_i_1_n_6 ;
  wire \operand_power_reg[7]_i_1_n_7 ;
  wire \operand_power_reg[9]_i_1_n_7 ;
  wire \operand_power_reg_n_0_[0] ;
  wire \operand_power_reg_n_0_[1] ;
  wire \operand_power_reg_n_0_[2] ;
  wire \operand_power_reg_n_0_[3] ;
  wire \operand_power_reg_n_0_[4] ;
  wire \operand_power_reg_n_0_[5] ;
  wire \operand_power_reg_n_0_[6] ;
  wire \operand_power_reg_n_0_[7] ;
  wire \operand_power_reg_n_0_[8] ;
  wire \operand_power_reg_n_0_[9] ;
  wire operand_sign_reg_n_0;
  wire operand_valid;
  wire operand_valid_i_1_n_0;
  wire [15:0]out_coefficient;
  wire \out_coefficient[14]_i_1_n_0 ;
  wire \out_coefficient[15]_i_10_n_0 ;
  wire \out_coefficient[15]_i_1_n_0 ;
  wire \out_coefficient[15]_i_2_n_0 ;
  wire \out_coefficient[15]_i_4_n_0 ;
  wire \out_coefficient[15]_i_5_n_0 ;
  wire \out_coefficient[15]_i_6_n_0 ;
  wire \out_coefficient[15]_i_7_n_0 ;
  wire \out_coefficient[15]_i_8_n_0 ;
  wire \out_coefficient[15]_i_9_n_0 ;
  wire \out_coefficient[7]_i_2_n_0 ;
  wire \out_coefficient[7]_i_3_n_0 ;
  wire \out_coefficient[7]_i_4_n_0 ;
  wire \out_coefficient[7]_i_5_n_0 ;
  wire \out_coefficient[7]_i_6_n_0 ;
  wire \out_coefficient[7]_i_7_n_0 ;
  wire \out_coefficient[7]_i_8_n_0 ;
  wire \out_coefficient[7]_i_9_n_0 ;
  wire \out_coefficient_reg[15]_i_3_n_1 ;
  wire \out_coefficient_reg[15]_i_3_n_10 ;
  wire \out_coefficient_reg[15]_i_3_n_11 ;
  wire \out_coefficient_reg[15]_i_3_n_12 ;
  wire \out_coefficient_reg[15]_i_3_n_13 ;
  wire \out_coefficient_reg[15]_i_3_n_14 ;
  wire \out_coefficient_reg[15]_i_3_n_15 ;
  wire \out_coefficient_reg[15]_i_3_n_2 ;
  wire \out_coefficient_reg[15]_i_3_n_3 ;
  wire \out_coefficient_reg[15]_i_3_n_4 ;
  wire \out_coefficient_reg[15]_i_3_n_5 ;
  wire \out_coefficient_reg[15]_i_3_n_6 ;
  wire \out_coefficient_reg[15]_i_3_n_7 ;
  wire \out_coefficient_reg[15]_i_3_n_8 ;
  wire \out_coefficient_reg[15]_i_3_n_9 ;
  wire \out_coefficient_reg[7]_i_1_n_0 ;
  wire \out_coefficient_reg[7]_i_1_n_1 ;
  wire \out_coefficient_reg[7]_i_1_n_10 ;
  wire \out_coefficient_reg[7]_i_1_n_11 ;
  wire \out_coefficient_reg[7]_i_1_n_12 ;
  wire \out_coefficient_reg[7]_i_1_n_13 ;
  wire \out_coefficient_reg[7]_i_1_n_14 ;
  wire \out_coefficient_reg[7]_i_1_n_15 ;
  wire \out_coefficient_reg[7]_i_1_n_2 ;
  wire \out_coefficient_reg[7]_i_1_n_3 ;
  wire \out_coefficient_reg[7]_i_1_n_4 ;
  wire \out_coefficient_reg[7]_i_1_n_5 ;
  wire \out_coefficient_reg[7]_i_1_n_6 ;
  wire \out_coefficient_reg[7]_i_1_n_7 ;
  wire \out_coefficient_reg[7]_i_1_n_8 ;
  wire \out_coefficient_reg[7]_i_1_n_9 ;
  wire out_error;
  wire out_last;
  wire [7:0]out_q;
  wire \out_q[1]_i_1_n_0 ;
  wire \out_q[2]_i_1_n_0 ;
  wire \out_q[3]_i_1_n_0 ;
  wire \out_q[4]_i_1_n_0 ;
  wire \out_q[5]_i_1_n_0 ;
  wire \out_q[6]_i_1_n_0 ;
  wire \out_q[6]_i_2_n_0 ;
  wire \out_q[7]_i_1_n_0 ;
  wire \out_q[7]_i_2_n_0 ;
  wire \out_q[7]_i_3_n_0 ;
  wire out_ready;
  wire out_valid;
  wire out_valid_i_1_n_0;
  wire out_valid_i_2_n_0;
  wire [33:2]p_0_in;
  wire [15:0]p_0_in2_in;
  wire [0:0]p_1_in;
  wire [31:1]p_1_in__0;
  wire [31:1]p_1_in__1;
  wire [6:0]p_1_out;
  wire \p_1_out[0]_i_10_n_0 ;
  wire \p_1_out[0]_i_11_n_0 ;
  wire \p_1_out[0]_i_12_n_0 ;
  wire \p_1_out[0]_i_13_n_0 ;
  wire \p_1_out[0]_i_1_n_0 ;
  wire \p_1_out[0]_i_2_n_0 ;
  wire \p_1_out[0]_i_3_n_0 ;
  wire \p_1_out[0]_i_4_n_0 ;
  wire \p_1_out[0]_i_5_n_0 ;
  wire \p_1_out[0]_i_6_n_0 ;
  wire \p_1_out[0]_i_7_n_0 ;
  wire \p_1_out[0]_i_8_n_0 ;
  wire \p_1_out[0]_i_9_n_0 ;
  wire \p_1_out[1]_i_13_n_0 ;
  wire \p_1_out[1]_i_14_n_0 ;
  wire \p_1_out[1]_i_15_n_0 ;
  wire \p_1_out[1]_i_16_n_0 ;
  wire \p_1_out[1]_i_17_n_0 ;
  wire \p_1_out[1]_i_18_n_0 ;
  wire \p_1_out[1]_i_19_n_0 ;
  wire \p_1_out[1]_i_1_n_0 ;
  wire \p_1_out[1]_i_20_n_0 ;
  wire \p_1_out[1]_i_21_n_0 ;
  wire \p_1_out[1]_i_22_n_0 ;
  wire \p_1_out[1]_i_23_n_0 ;
  wire \p_1_out[1]_i_24_n_0 ;
  wire \p_1_out[1]_i_25_n_0 ;
  wire \p_1_out[1]_i_26_n_0 ;
  wire \p_1_out[1]_i_27_n_0 ;
  wire \p_1_out[1]_i_28_n_0 ;
  wire \p_1_out[1]_i_29_n_0 ;
  wire \p_1_out[1]_i_2_n_0 ;
  wire \p_1_out[1]_i_2_n_1 ;
  wire \p_1_out[1]_i_2_n_2 ;
  wire \p_1_out[1]_i_2_n_3 ;
  wire \p_1_out[1]_i_2_n_4 ;
  wire \p_1_out[1]_i_2_n_5 ;
  wire \p_1_out[1]_i_2_n_6 ;
  wire \p_1_out[1]_i_2_n_7 ;
  wire \p_1_out[1]_i_30_n_0 ;
  wire \p_1_out[1]_i_31_n_0 ;
  wire \p_1_out[1]_i_32_n_0 ;
  wire \p_1_out[1]_i_33_n_0 ;
  wire \p_1_out[1]_i_34_n_0 ;
  wire \p_1_out[1]_i_35_n_0 ;
  wire \p_1_out[1]_i_36_n_0 ;
  wire \p_1_out[1]_i_37_n_0 ;
  wire \p_1_out[1]_i_38_n_0 ;
  wire \p_1_out[1]_i_39_n_0 ;
  wire \p_1_out[1]_i_3_n_0 ;
  wire \p_1_out[1]_i_40_n_0 ;
  wire \p_1_out[1]_i_41_n_0 ;
  wire \p_1_out[1]_i_42_n_0 ;
  wire \p_1_out[1]_i_43_n_0 ;
  wire \p_1_out[1]_i_44_n_0 ;
  wire \p_1_out[1]_i_45_n_0 ;
  wire \p_1_out[1]_i_46_n_0 ;
  wire \p_1_out[1]_i_47_n_0 ;
  wire \p_1_out[1]_i_4_n_0 ;
  wire \p_1_out[1]_i_5_n_0 ;
  wire \p_1_out[2]_i_1_n_0 ;
  wire \p_1_out[2]_i_2_n_0 ;
  wire \p_1_out[2]_i_3_n_0 ;
  wire \p_1_out[3]_i_1_n_0 ;
  wire \p_1_out[3]_i_2_n_0 ;
  wire \p_1_out[3]_i_3_n_0 ;
  wire \p_1_out[4]_i_1_n_0 ;
  wire \p_1_out[4]_i_2_n_0 ;
  wire \p_1_out[4]_i_3_n_0 ;
  wire \p_1_out[5]_i_1_n_0 ;
  wire \p_1_out[5]_i_2_n_0 ;
  wire \p_1_out[5]_i_3_n_0 ;
  wire \p_1_out[6]_i_1_n_0 ;
  wire \p_1_out[6]_i_2_n_0 ;
  wire \p_1_out[6]_i_3_n_0 ;
  wire \p_1_out[6]_i_4_n_0 ;
  wire \p_1_out[6]_i_5_n_0 ;
  wire \p_1_out[6]_i_6_n_0 ;
  wire \p_1_out[6]_i_7_n_0 ;
  wire p_4_in;
  wire p_7_in;
  wire power_q;
  wire \power_q_reg_n_0_[0] ;
  wire \power_q_reg_n_0_[1] ;
  wire \power_q_reg_n_0_[2] ;
  wire \power_q_reg_n_0_[3] ;
  wire \power_q_reg_n_0_[4] ;
  wire \power_q_reg_n_0_[5] ;
  wire \power_q_reg_n_0_[6] ;
  wire \power_q_reg_n_0_[7] ;
  wire \power_q_reg_n_0_[8] ;
  wire \power_q_reg_n_0_[9] ;
  wire product_q_reg_i_29_n_0;
  wire product_q_reg_n_100;
  wire product_q_reg_n_101;
  wire product_q_reg_n_102;
  wire product_q_reg_n_103;
  wire product_q_reg_n_104;
  wire product_q_reg_n_105;
  wire product_q_reg_n_90;
  wire product_q_reg_n_91;
  wire product_q_reg_n_92;
  wire product_q_reg_n_93;
  wire product_q_reg_n_94;
  wire product_q_reg_n_95;
  wire product_q_reg_n_96;
  wire product_q_reg_n_97;
  wire product_q_reg_n_98;
  wire product_q_reg_n_99;
  wire [3:1]product_shift_q0;
  wire \product_shift_q[0]_i_1_n_0 ;
  wire \product_shift_q[0]_i_2_n_0 ;
  wire \product_shift_q[0]_i_3_n_0 ;
  wire \product_shift_q[0]_i_4_n_0 ;
  wire \product_shift_q[0]_i_5_n_0 ;
  wire \product_shift_q[1]_i_2_n_0 ;
  wire \product_shift_q[1]_i_3_n_0 ;
  wire \product_shift_q[1]_i_4_n_0 ;
  wire \product_shift_q[1]_i_5_n_0 ;
  wire \product_shift_q[1]_i_6_n_0 ;
  wire \product_shift_q[1]_i_7_n_0 ;
  wire \product_shift_q[1]_i_8_n_0 ;
  wire \product_shift_q[2]_i_10_n_0 ;
  wire \product_shift_q[2]_i_11_n_0 ;
  wire \product_shift_q[2]_i_12_n_0 ;
  wire \product_shift_q[2]_i_13_n_0 ;
  wire \product_shift_q[2]_i_14_n_0 ;
  wire \product_shift_q[2]_i_2_n_0 ;
  wire \product_shift_q[2]_i_3_n_0 ;
  wire \product_shift_q[2]_i_4_n_0 ;
  wire \product_shift_q[2]_i_5_n_0 ;
  wire \product_shift_q[2]_i_6_n_0 ;
  wire \product_shift_q[2]_i_7_n_0 ;
  wire \product_shift_q[2]_i_8_n_0 ;
  wire \product_shift_q[2]_i_9_n_0 ;
  wire \product_shift_q[4]_i_1_n_0 ;
  wire \product_shift_q[5]_i_10_n_0 ;
  wire \product_shift_q[5]_i_11_n_0 ;
  wire \product_shift_q[5]_i_1_n_0 ;
  wire \product_shift_q[5]_i_2_n_0 ;
  wire \product_shift_q[5]_i_3_n_0 ;
  wire \product_shift_q[5]_i_4_n_0 ;
  wire \product_shift_q[5]_i_5_n_0 ;
  wire \product_shift_q[5]_i_6_n_0 ;
  wire \product_shift_q[5]_i_7_n_0 ;
  wire \product_shift_q[5]_i_8_n_0 ;
  wire \product_shift_q[5]_i_9_n_0 ;
  wire \product_shift_q_reg_n_0_[0] ;
  wire \product_shift_q_reg_n_0_[1] ;
  wire \product_shift_q_reg_n_0_[2] ;
  wire \product_shift_q_reg_n_0_[3] ;
  wire \product_shift_q_reg_n_0_[4] ;
  wire \product_shift_q_reg_n_0_[5] ;
  wire product_valid;
  wire product_valid_i_1_n_0;
  wire resetn;
  wire rom_error;
  wire rom_last;
  wire rom_level;
  wire \rom_level_reg_n_0_[0] ;
  wire \rom_level_reg_n_0_[1] ;
  wire \rom_level_reg_n_0_[2] ;
  wire \rom_level_reg_n_0_[3] ;
  wire \rom_level_reg_n_0_[4] ;
  wire \rom_level_reg_n_0_[5] ;
  wire \rom_level_reg_n_0_[6] ;
  wire rom_sign;
  wire rom_sign_reg_n_0;
  wire rom_valid;
  wire rom_valid_i_1_n_0;
  wire [6:0]round_bank;
  wire [7:7]round_bank__0;
  wire round_error;
  wire [31:0]round_jam32_return;
  wire round_last;
  wire round_overflow;
  wire round_overflow_reg_n_0;
  wire round_sign;
  wire round_valid;
  wire round_valid_i_1_n_0;
  wire [31:0]rounded_q;
  wire \rounded_q[0]_i_2_n_0 ;
  wire \rounded_q[0]_i_3_n_0 ;
  wire \rounded_q[10]_i_2_n_0 ;
  wire \rounded_q[10]_i_3_n_0 ;
  wire \rounded_q[11]_i_2_n_0 ;
  wire \rounded_q[11]_i_3_n_0 ;
  wire \rounded_q[12]_i_2_n_0 ;
  wire \rounded_q[12]_i_3_n_0 ;
  wire \rounded_q[13]_i_2_n_0 ;
  wire \rounded_q[13]_i_3_n_0 ;
  wire \rounded_q[14]_i_2_n_0 ;
  wire \rounded_q[14]_i_3_n_0 ;
  wire \rounded_q[15]_i_13_n_0 ;
  wire \rounded_q[15]_i_14_n_0 ;
  wire \rounded_q[15]_i_15_n_0 ;
  wire \rounded_q[15]_i_16_n_0 ;
  wire \rounded_q[15]_i_17_n_0 ;
  wire \rounded_q[15]_i_18_n_0 ;
  wire \rounded_q[15]_i_19_n_0 ;
  wire \rounded_q[15]_i_20_n_0 ;
  wire \rounded_q[15]_i_21_n_0 ;
  wire \rounded_q[15]_i_22_n_0 ;
  wire \rounded_q[15]_i_23_n_0 ;
  wire \rounded_q[15]_i_24_n_0 ;
  wire \rounded_q[15]_i_25_n_0 ;
  wire \rounded_q[15]_i_26_n_0 ;
  wire \rounded_q[15]_i_27_n_0 ;
  wire \rounded_q[15]_i_28_n_0 ;
  wire \rounded_q[15]_i_29_n_0 ;
  wire \rounded_q[15]_i_2_n_0 ;
  wire \rounded_q[15]_i_4_n_0 ;
  wire \rounded_q[16]_i_2_n_0 ;
  wire \rounded_q[16]_i_3_n_0 ;
  wire \rounded_q[16]_i_4_n_0 ;
  wire \rounded_q[17]_i_2_n_0 ;
  wire \rounded_q[17]_i_3_n_0 ;
  wire \rounded_q[17]_i_4_n_0 ;
  wire \rounded_q[18]_i_2_n_0 ;
  wire \rounded_q[18]_i_3_n_0 ;
  wire \rounded_q[18]_i_4_n_0 ;
  wire \rounded_q[19]_i_2_n_0 ;
  wire \rounded_q[19]_i_3_n_0 ;
  wire \rounded_q[1]_i_2_n_0 ;
  wire \rounded_q[1]_i_3_n_0 ;
  wire \rounded_q[20]_i_2_n_0 ;
  wire \rounded_q[20]_i_3_n_0 ;
  wire \rounded_q[21]_i_2_n_0 ;
  wire \rounded_q[21]_i_3_n_0 ;
  wire \rounded_q[22]_i_2_n_0 ;
  wire \rounded_q[22]_i_3_n_0 ;
  wire \rounded_q[23]_i_13_n_0 ;
  wire \rounded_q[23]_i_14_n_0 ;
  wire \rounded_q[23]_i_15_n_0 ;
  wire \rounded_q[23]_i_16_n_0 ;
  wire \rounded_q[23]_i_17_n_0 ;
  wire \rounded_q[23]_i_18_n_0 ;
  wire \rounded_q[23]_i_19_n_0 ;
  wire \rounded_q[23]_i_20_n_0 ;
  wire \rounded_q[23]_i_21_n_0 ;
  wire \rounded_q[23]_i_22_n_0 ;
  wire \rounded_q[23]_i_23_n_0 ;
  wire \rounded_q[23]_i_24_n_0 ;
  wire \rounded_q[23]_i_25_n_0 ;
  wire \rounded_q[23]_i_2_n_0 ;
  wire \rounded_q[23]_i_4_n_0 ;
  wire \rounded_q[24]_i_2_n_0 ;
  wire \rounded_q[24]_i_3_n_0 ;
  wire \rounded_q[24]_i_4_n_0 ;
  wire \rounded_q[25]_i_2_n_0 ;
  wire \rounded_q[25]_i_3_n_0 ;
  wire \rounded_q[26]_i_2_n_0 ;
  wire \rounded_q[26]_i_3_n_0 ;
  wire \rounded_q[27]_i_2_n_0 ;
  wire \rounded_q[27]_i_3_n_0 ;
  wire \rounded_q[27]_i_4_n_0 ;
  wire \rounded_q[27]_i_5_n_0 ;
  wire \rounded_q[28]_i_2_n_0 ;
  wire \rounded_q[28]_i_3_n_0 ;
  wire \rounded_q[28]_i_4_n_0 ;
  wire \rounded_q[28]_i_5_n_0 ;
  wire \rounded_q[28]_i_6_n_0 ;
  wire \rounded_q[29]_i_2_n_0 ;
  wire \rounded_q[29]_i_3_n_0 ;
  wire \rounded_q[29]_i_4_n_0 ;
  wire \rounded_q[2]_i_2_n_0 ;
  wire \rounded_q[2]_i_3_n_0 ;
  wire \rounded_q[30]_i_3_n_0 ;
  wire \rounded_q[30]_i_6_n_0 ;
  wire \rounded_q[30]_i_7_n_0 ;
  wire \rounded_q[30]_i_8_n_0 ;
  wire \rounded_q[30]_i_9_n_0 ;
  wire \rounded_q[31]_i_10_n_0 ;
  wire \rounded_q[31]_i_11_n_0 ;
  wire \rounded_q[31]_i_20_n_0 ;
  wire \rounded_q[31]_i_21_n_0 ;
  wire \rounded_q[31]_i_23_n_0 ;
  wire \rounded_q[31]_i_24_n_0 ;
  wire \rounded_q[31]_i_25_n_0 ;
  wire \rounded_q[31]_i_26_n_0 ;
  wire \rounded_q[31]_i_27_n_0 ;
  wire \rounded_q[31]_i_28_n_0 ;
  wire \rounded_q[31]_i_29_n_0 ;
  wire \rounded_q[31]_i_30_n_0 ;
  wire \rounded_q[31]_i_31_n_0 ;
  wire \rounded_q[31]_i_32_n_0 ;
  wire \rounded_q[31]_i_33_n_0 ;
  wire \rounded_q[31]_i_34_n_0 ;
  wire \rounded_q[31]_i_35_n_0 ;
  wire \rounded_q[31]_i_36_n_0 ;
  wire \rounded_q[31]_i_3_n_0 ;
  wire \rounded_q[31]_i_4_n_0 ;
  wire \rounded_q[31]_i_6_n_0 ;
  wire \rounded_q[31]_i_7_n_0 ;
  wire \rounded_q[31]_i_8_n_0 ;
  wire \rounded_q[31]_i_9_n_0 ;
  wire \rounded_q[3]_i_2_n_0 ;
  wire \rounded_q[4]_i_2_n_0 ;
  wire \rounded_q[5]_i_2_n_0 ;
  wire \rounded_q[6]_i_2_n_0 ;
  wire \rounded_q[6]_i_3_n_0 ;
  wire \rounded_q[6]_i_4_n_0 ;
  wire \rounded_q[6]_i_5_n_0 ;
  wire \rounded_q[7]_i_13_n_0 ;
  wire \rounded_q[7]_i_14_n_0 ;
  wire \rounded_q[7]_i_15_n_0 ;
  wire \rounded_q[7]_i_16_n_0 ;
  wire \rounded_q[7]_i_17_n_0 ;
  wire \rounded_q[7]_i_18_n_0 ;
  wire \rounded_q[7]_i_19_n_0 ;
  wire \rounded_q[7]_i_20_n_0 ;
  wire \rounded_q[7]_i_21_n_0 ;
  wire \rounded_q[7]_i_22_n_0 ;
  wire \rounded_q[7]_i_23_n_0 ;
  wire \rounded_q[7]_i_24_n_0 ;
  wire \rounded_q[7]_i_25_n_0 ;
  wire \rounded_q[7]_i_26_n_0 ;
  wire \rounded_q[7]_i_27_n_0 ;
  wire \rounded_q[7]_i_28_n_0 ;
  wire \rounded_q[7]_i_29_n_0 ;
  wire \rounded_q[7]_i_2_n_0 ;
  wire \rounded_q[7]_i_30_n_0 ;
  wire \rounded_q[7]_i_31_n_0 ;
  wire \rounded_q[7]_i_32_n_0 ;
  wire \rounded_q[7]_i_33_n_0 ;
  wire \rounded_q[7]_i_34_n_0 ;
  wire \rounded_q[7]_i_35_n_0 ;
  wire \rounded_q[7]_i_36_n_0 ;
  wire \rounded_q[7]_i_37_n_0 ;
  wire \rounded_q[7]_i_38_n_0 ;
  wire \rounded_q[7]_i_39_n_0 ;
  wire \rounded_q[7]_i_40_n_0 ;
  wire \rounded_q[7]_i_4_n_0 ;
  wire \rounded_q[8]_i_2_n_0 ;
  wire \rounded_q[8]_i_3_n_0 ;
  wire \rounded_q[9]_i_2_n_0 ;
  wire \rounded_q[9]_i_3_n_0 ;
  wire \rounded_q_reg[15]_i_3_n_0 ;
  wire \rounded_q_reg[15]_i_3_n_1 ;
  wire \rounded_q_reg[15]_i_3_n_10 ;
  wire \rounded_q_reg[15]_i_3_n_11 ;
  wire \rounded_q_reg[15]_i_3_n_12 ;
  wire \rounded_q_reg[15]_i_3_n_13 ;
  wire \rounded_q_reg[15]_i_3_n_14 ;
  wire \rounded_q_reg[15]_i_3_n_15 ;
  wire \rounded_q_reg[15]_i_3_n_2 ;
  wire \rounded_q_reg[15]_i_3_n_3 ;
  wire \rounded_q_reg[15]_i_3_n_4 ;
  wire \rounded_q_reg[15]_i_3_n_5 ;
  wire \rounded_q_reg[15]_i_3_n_6 ;
  wire \rounded_q_reg[15]_i_3_n_7 ;
  wire \rounded_q_reg[15]_i_3_n_8 ;
  wire \rounded_q_reg[15]_i_3_n_9 ;
  wire \rounded_q_reg[23]_i_3_n_0 ;
  wire \rounded_q_reg[23]_i_3_n_1 ;
  wire \rounded_q_reg[23]_i_3_n_10 ;
  wire \rounded_q_reg[23]_i_3_n_11 ;
  wire \rounded_q_reg[23]_i_3_n_12 ;
  wire \rounded_q_reg[23]_i_3_n_13 ;
  wire \rounded_q_reg[23]_i_3_n_14 ;
  wire \rounded_q_reg[23]_i_3_n_15 ;
  wire \rounded_q_reg[23]_i_3_n_2 ;
  wire \rounded_q_reg[23]_i_3_n_3 ;
  wire \rounded_q_reg[23]_i_3_n_4 ;
  wire \rounded_q_reg[23]_i_3_n_5 ;
  wire \rounded_q_reg[23]_i_3_n_6 ;
  wire \rounded_q_reg[23]_i_3_n_7 ;
  wire \rounded_q_reg[23]_i_3_n_8 ;
  wire \rounded_q_reg[23]_i_3_n_9 ;
  wire \rounded_q_reg[30]_i_2_n_0 ;
  wire \rounded_q_reg[30]_i_4_n_0 ;
  wire \rounded_q_reg[30]_i_5_n_0 ;
  wire \rounded_q_reg[31]_i_22_n_0 ;
  wire \rounded_q_reg[31]_i_5_n_1 ;
  wire \rounded_q_reg[31]_i_5_n_10 ;
  wire \rounded_q_reg[31]_i_5_n_11 ;
  wire \rounded_q_reg[31]_i_5_n_12 ;
  wire \rounded_q_reg[31]_i_5_n_13 ;
  wire \rounded_q_reg[31]_i_5_n_14 ;
  wire \rounded_q_reg[31]_i_5_n_15 ;
  wire \rounded_q_reg[31]_i_5_n_2 ;
  wire \rounded_q_reg[31]_i_5_n_3 ;
  wire \rounded_q_reg[31]_i_5_n_4 ;
  wire \rounded_q_reg[31]_i_5_n_5 ;
  wire \rounded_q_reg[31]_i_5_n_6 ;
  wire \rounded_q_reg[31]_i_5_n_7 ;
  wire \rounded_q_reg[31]_i_5_n_8 ;
  wire \rounded_q_reg[31]_i_5_n_9 ;
  wire \rounded_q_reg[7]_i_3_n_0 ;
  wire \rounded_q_reg[7]_i_3_n_1 ;
  wire \rounded_q_reg[7]_i_3_n_10 ;
  wire \rounded_q_reg[7]_i_3_n_11 ;
  wire \rounded_q_reg[7]_i_3_n_12 ;
  wire \rounded_q_reg[7]_i_3_n_13 ;
  wire \rounded_q_reg[7]_i_3_n_14 ;
  wire \rounded_q_reg[7]_i_3_n_15 ;
  wire \rounded_q_reg[7]_i_3_n_2 ;
  wire \rounded_q_reg[7]_i_3_n_3 ;
  wire \rounded_q_reg[7]_i_3_n_4 ;
  wire \rounded_q_reg[7]_i_3_n_5 ;
  wire \rounded_q_reg[7]_i_3_n_6 ;
  wire \rounded_q_reg[7]_i_3_n_7 ;
  wire \rounded_q_reg[7]_i_3_n_8 ;
  wire \rounded_q_reg[7]_i_3_n_9 ;
  wire [10:0]shift;
  wire sign_q_reg_n_0;
  wire \NLW_coefficient_q_reg[11]_i_2_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[11]_i_2_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[11]_i_2_DBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[11]_i_2_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[11]_i_2_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[11]_i_2_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[11]_i_2_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[11]_i_2_CASDOUTPB_UNCONNECTED ;
  wire [31:2]\NLW_coefficient_q_reg[11]_i_2_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[11]_i_2_DOUTBDOUT_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[11]_i_2_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[11]_i_2_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_coefficient_q_reg[11]_i_2_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_coefficient_q_reg[11]_i_2_RDADDRECC_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[13]_i_2_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[13]_i_2_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[13]_i_2_DBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[13]_i_2_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[13]_i_2_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[13]_i_2_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[13]_i_2_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[13]_i_2_CASDOUTPB_UNCONNECTED ;
  wire [31:2]\NLW_coefficient_q_reg[13]_i_2_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[13]_i_2_DOUTBDOUT_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[13]_i_2_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[13]_i_2_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_coefficient_q_reg[13]_i_2_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_coefficient_q_reg[13]_i_2_RDADDRECC_UNCONNECTED ;
  wire [15:0]\NLW_coefficient_q_reg[14]_i_2_CASDOUTA_UNCONNECTED ;
  wire [15:0]\NLW_coefficient_q_reg[14]_i_2_CASDOUTB_UNCONNECTED ;
  wire [1:0]\NLW_coefficient_q_reg[14]_i_2_CASDOUTPA_UNCONNECTED ;
  wire [1:0]\NLW_coefficient_q_reg[14]_i_2_CASDOUTPB_UNCONNECTED ;
  wire [15:1]\NLW_coefficient_q_reg[14]_i_2_DOUTADOUT_UNCONNECTED ;
  wire [15:0]\NLW_coefficient_q_reg[14]_i_2_DOUTBDOUT_UNCONNECTED ;
  wire [1:0]\NLW_coefficient_q_reg[14]_i_2_DOUTPADOUTP_UNCONNECTED ;
  wire [1:0]\NLW_coefficient_q_reg[14]_i_2_DOUTPBDOUTP_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[1]_i_2_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[1]_i_2_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[1]_i_2_DBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[1]_i_2_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[1]_i_2_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[1]_i_2_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[1]_i_2_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[1]_i_2_CASDOUTPB_UNCONNECTED ;
  wire [31:2]\NLW_coefficient_q_reg[1]_i_2_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[1]_i_2_DOUTBDOUT_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[1]_i_2_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[1]_i_2_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_coefficient_q_reg[1]_i_2_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_coefficient_q_reg[1]_i_2_RDADDRECC_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[3]_i_2_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[3]_i_2_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[3]_i_2_DBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[3]_i_2_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[3]_i_2_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[3]_i_2_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[3]_i_2_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[3]_i_2_CASDOUTPB_UNCONNECTED ;
  wire [31:2]\NLW_coefficient_q_reg[3]_i_2_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[3]_i_2_DOUTBDOUT_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[3]_i_2_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[3]_i_2_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_coefficient_q_reg[3]_i_2_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_coefficient_q_reg[3]_i_2_RDADDRECC_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[5]_i_2_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[5]_i_2_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[5]_i_2_DBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[5]_i_2_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[5]_i_2_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[5]_i_2_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[5]_i_2_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[5]_i_2_CASDOUTPB_UNCONNECTED ;
  wire [31:2]\NLW_coefficient_q_reg[5]_i_2_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[5]_i_2_DOUTBDOUT_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[5]_i_2_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[5]_i_2_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_coefficient_q_reg[5]_i_2_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_coefficient_q_reg[5]_i_2_RDADDRECC_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[7]_i_2_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[7]_i_2_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[7]_i_2_DBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[7]_i_2_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[7]_i_2_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[7]_i_2_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[7]_i_2_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[7]_i_2_CASDOUTPB_UNCONNECTED ;
  wire [31:2]\NLW_coefficient_q_reg[7]_i_2_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[7]_i_2_DOUTBDOUT_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[7]_i_2_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[7]_i_2_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_coefficient_q_reg[7]_i_2_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_coefficient_q_reg[7]_i_2_RDADDRECC_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[9]_i_2_CASOUTDBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[9]_i_2_CASOUTSBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[9]_i_2_DBITERR_UNCONNECTED ;
  wire \NLW_coefficient_q_reg[9]_i_2_SBITERR_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[9]_i_2_CASDOUTA_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[9]_i_2_CASDOUTB_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[9]_i_2_CASDOUTPA_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[9]_i_2_CASDOUTPB_UNCONNECTED ;
  wire [31:2]\NLW_coefficient_q_reg[9]_i_2_DOUTADOUT_UNCONNECTED ;
  wire [31:0]\NLW_coefficient_q_reg[9]_i_2_DOUTBDOUT_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[9]_i_2_DOUTPADOUTP_UNCONNECTED ;
  wire [3:0]\NLW_coefficient_q_reg[9]_i_2_DOUTPBDOUTP_UNCONNECTED ;
  wire [7:0]\NLW_coefficient_q_reg[9]_i_2_ECCPARITY_UNCONNECTED ;
  wire [8:0]\NLW_coefficient_q_reg[9]_i_2_RDADDRECC_UNCONNECTED ;
  wire [7:2]\NLW_detect_integer_shift_q_reg[10]_i_1_CO_UNCONNECTED ;
  wire [7:3]\NLW_detect_integer_shift_q_reg[10]_i_1_O_UNCONNECTED ;
  wire [7:7]NLW_level_error_reg_i_21_CO_UNCONNECTED;
  wire [7:1]\NLW_operand_power_reg[9]_i_1_CO_UNCONNECTED ;
  wire [7:2]\NLW_operand_power_reg[9]_i_1_O_UNCONNECTED ;
  wire [7:7]\NLW_out_coefficient_reg[15]_i_3_CO_UNCONNECTED ;
  wire NLW_product_q_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_product_q_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_product_q_reg_OVERFLOW_UNCONNECTED;
  wire NLW_product_q_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_product_q_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_product_q_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_product_q_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_product_q_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_product_q_reg_CARRYOUT_UNCONNECTED;
  wire [47:32]NLW_product_q_reg_P_UNCONNECTED;
  wire [47:0]NLW_product_q_reg_PCOUT_UNCONNECTED;
  wire [7:0]NLW_product_q_reg_XOROUT_UNCONNECTED;
  wire [7:7]\NLW_rounded_q_reg[31]_i_5_CO_UNCONNECTED ;

  FDRE \bank_q_reg[0] 
       (.C(clk),
        .CE(power_q),
        .D(operand_bank[0]),
        .Q(bank_q[0]),
        .R(out_valid_i_1_n_0));
  FDRE \bank_q_reg[1] 
       (.C(clk),
        .CE(power_q),
        .D(operand_bank[1]),
        .Q(bank_q[1]),
        .R(out_valid_i_1_n_0));
  FDRE \bank_q_reg[2] 
       (.C(clk),
        .CE(power_q),
        .D(operand_bank[2]),
        .Q(bank_q[2]),
        .R(out_valid_i_1_n_0));
  FDRE \bank_q_reg[3] 
       (.C(clk),
        .CE(power_q),
        .D(operand_bank[3]),
        .Q(bank_q[3]),
        .R(out_valid_i_1_n_0));
  FDRE \bank_q_reg[4] 
       (.C(clk),
        .CE(power_q),
        .D(operand_bank[4]),
        .Q(bank_q[4]),
        .R(out_valid_i_1_n_0));
  FDRE \bank_q_reg[5] 
       (.C(clk),
        .CE(power_q),
        .D(operand_bank[5]),
        .Q(bank_q[5]),
        .R(out_valid_i_1_n_0));
  FDRE \bank_q_reg[6] 
       (.C(clk),
        .CE(power_q),
        .D(operand_bank[6]),
        .Q(bank_q[6]),
        .R(out_valid_i_1_n_0));
  FDRE \bank_q_reg[7] 
       (.C(clk),
        .CE(power_q),
        .D(operand_bank[7]),
        .Q(bank_q[7]),
        .R(out_valid_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F20)) 
    \coefficient_q[0]_i_1 
       (.I0(g0_b0_n_0),
        .I1(p_1_out[6]),
        .I2(level_bank),
        .I3(\coefficient_q_reg[1]_i_2_n_99 ),
        .O(\coefficient_q[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \coefficient_q[10]_i_1 
       (.I0(g1_b10_n_0),
        .I1(p_1_out[6]),
        .I2(g0_b10_n_0),
        .I3(level_bank),
        .I4(\coefficient_q_reg[11]_i_2_n_99 ),
        .O(\coefficient_q[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \coefficient_q[11]_i_1 
       (.I0(g1_b11_n_0),
        .I1(p_1_out[6]),
        .I2(g0_b11_n_0),
        .I3(level_bank),
        .I4(\coefficient_q_reg[11]_i_2_n_98 ),
        .O(\coefficient_q[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \coefficient_q[12]_i_1 
       (.I0(g1_b12_n_0),
        .I1(p_1_out[6]),
        .I2(g0_b12_n_0),
        .I3(level_bank),
        .I4(\coefficient_q_reg[13]_i_2_n_99 ),
        .O(\coefficient_q[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \coefficient_q[13]_i_1 
       (.I0(g1_b13_n_0),
        .I1(p_1_out[6]),
        .I2(g0_b13_n_0),
        .I3(level_bank),
        .I4(\coefficient_q_reg[13]_i_2_n_98 ),
        .O(\coefficient_q[13]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \coefficient_q[14]_i_1 
       (.I0(p_1_out[6]),
        .I1(g1_b14_n_0),
        .I2(level_bank),
        .I3(\coefficient_q_reg[14]_i_2_n_47 ),
        .O(\coefficient_q[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_10 
       (.I0(round_bank[0]),
        .I1(resetn),
        .O(\coefficient_q[14]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_11 
       (.I0(\p_1_out[6]_i_1_n_0 ),
        .I1(resetn),
        .O(\coefficient_q[14]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_12 
       (.I0(\p_1_out[5]_i_1_n_0 ),
        .I1(resetn),
        .O(\coefficient_q[14]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_13 
       (.I0(\p_1_out[4]_i_1_n_0 ),
        .I1(resetn),
        .O(\coefficient_q[14]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \coefficient_q[14]_i_14 
       (.I0(round_overflow_reg_n_0),
        .I1(\p_1_out[3]_i_2_n_0 ),
        .I2(resetn),
        .O(\coefficient_q[14]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \coefficient_q[14]_i_15 
       (.I0(round_overflow_reg_n_0),
        .I1(\p_1_out[2]_i_2_n_0 ),
        .I2(resetn),
        .O(\coefficient_q[14]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h0455040400000000)) 
    \coefficient_q[14]_i_16 
       (.I0(round_overflow_reg_n_0),
        .I1(data1[1]),
        .I2(\p_1_out[1]_i_3_n_0 ),
        .I3(\p_1_out[1]_i_4_n_0 ),
        .I4(level_error_i_6_n_0),
        .I5(resetn),
        .O(\coefficient_q[14]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h0040555500000000)) 
    \coefficient_q[14]_i_17 
       (.I0(round_overflow_reg_n_0),
        .I1(level_error_i_6_n_0),
        .I2(rounded_q[0]),
        .I3(\p_1_out[0]_i_2_n_0 ),
        .I4(\p_1_out[0]_i_3_n_0 ),
        .I5(resetn),
        .O(\coefficient_q[14]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hA2AAAAAAFFFFFFFF)) 
    \coefficient_q[14]_i_3 
       (.I0(round_valid),
        .I1(rom_valid),
        .I2(out_ready),
        .I3(out_valid),
        .I4(level_valid),
        .I5(resetn),
        .O(\coefficient_q[14]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_4 
       (.I0(round_bank[6]),
        .I1(resetn),
        .O(\coefficient_q[14]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_5 
       (.I0(round_bank[5]),
        .I1(resetn),
        .O(\coefficient_q[14]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_6 
       (.I0(round_bank[4]),
        .I1(resetn),
        .O(\coefficient_q[14]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_7 
       (.I0(round_bank[3]),
        .I1(resetn),
        .O(\coefficient_q[14]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_8 
       (.I0(round_bank[2]),
        .I1(resetn),
        .O(\coefficient_q[14]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \coefficient_q[14]_i_9 
       (.I0(round_bank[1]),
        .I1(resetn),
        .O(\coefficient_q[14]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h2F20)) 
    \coefficient_q[1]_i_1 
       (.I0(g0_b1_n_0),
        .I1(p_1_out[6]),
        .I2(level_bank),
        .I3(\coefficient_q_reg[1]_i_2_n_98 ),
        .O(\coefficient_q[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2F20)) 
    \coefficient_q[2]_i_1 
       (.I0(g0_b2_n_0),
        .I1(p_1_out[6]),
        .I2(level_bank),
        .I3(\coefficient_q_reg[3]_i_2_n_99 ),
        .O(\coefficient_q[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2F20)) 
    \coefficient_q[3]_i_1 
       (.I0(g0_b3_n_0),
        .I1(p_1_out[6]),
        .I2(level_bank),
        .I3(\coefficient_q_reg[3]_i_2_n_98 ),
        .O(\coefficient_q[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2F20)) 
    \coefficient_q[4]_i_1 
       (.I0(g0_b4_n_0),
        .I1(p_1_out[6]),
        .I2(level_bank),
        .I3(\coefficient_q_reg[5]_i_2_n_99 ),
        .O(\coefficient_q[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2F20)) 
    \coefficient_q[5]_i_1 
       (.I0(g0_b5_n_0),
        .I1(p_1_out[6]),
        .I2(level_bank),
        .I3(\coefficient_q_reg[5]_i_2_n_98 ),
        .O(\coefficient_q[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \coefficient_q[6]_i_1 
       (.I0(g1_b6_n_0),
        .I1(p_1_out[6]),
        .I2(g0_b6_n_0),
        .I3(level_bank),
        .I4(\coefficient_q_reg[7]_i_2_n_99 ),
        .O(\coefficient_q[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \coefficient_q[7]_i_1 
       (.I0(g1_b7_n_0),
        .I1(p_1_out[6]),
        .I2(g0_b7_n_0),
        .I3(level_bank),
        .I4(\coefficient_q_reg[7]_i_2_n_98 ),
        .O(\coefficient_q[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \coefficient_q[8]_i_1 
       (.I0(g1_b8_n_0),
        .I1(p_1_out[6]),
        .I2(g0_b8_n_0),
        .I3(level_bank),
        .I4(\coefficient_q_reg[9]_i_2_n_99 ),
        .O(\coefficient_q[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \coefficient_q[9]_i_1 
       (.I0(g1_b9_n_0),
        .I1(p_1_out[6]),
        .I2(g0_b9_n_0),
        .I3(level_bank),
        .I4(\coefficient_q_reg[9]_i_2_n_98 ),
        .O(\coefficient_q[9]_i_1_n_0 ));
  FDRE \coefficient_q_reg[0] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[0]_i_1_n_0 ),
        .Q(coefficient_q[0]),
        .R(1'b0));
  FDRE \coefficient_q_reg[10] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[10]_i_1_n_0 ),
        .Q(coefficient_q[10]),
        .R(1'b0));
  FDRE \coefficient_q_reg[11] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[11]_i_1_n_0 ),
        .Q(coefficient_q[11]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "245760" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "11" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h3FFFEAAA95554000FFFFAAAA55550000FFFFAAAA55550000FFFFAAAA55550000),
    .INIT_01(256'h0FFFFAAA955540003FFFEAAA955540003FFFAAAA55550000FFFFAAAA55550000),
    .INIT_02(256'h03FFFEAAA55550000FFFFAAAA55540003FFFEAAA95554000FFFFAAAA55550000),
    .INIT_03(256'h00FFFEAAA955540003FFFAAAA55550000FFFEAAA955540003FFFAAAA55550000),
    .INIT_04(256'h003FFFAAAA55550003FFFEAAA95550000FFFFAAA955540003FFFAAAA55550000),
    .INIT_05(256'h000FFFEAAA95550000FFFFAAA955540003FFFAAAA55540003FFFEAAA55550000),
    .INIT_06(256'h000FFFFAAAA55540003FFFAAAA55540003FFFEAAA55550003FFFEAAA55550000),
    .INIT_07(256'h0003FFFEAAA55550003FFFEAAA55550003FFFEAAA55550003FFFEAAA55550000),
    .INIT_08(256'h4000FFFFAAA95554000FFFFAAA95550000FFFEAAA95550000FFFEAAA95550000),
    .INIT_09(256'h50003FFFAAAA55540003FFFAAAA5554000FFFFAAA95554000FFFEAAA95550000),
    .INIT_0A(256'h54000FFFEAAA95550003FFFEAAA55540003FFFAAA95554000FFFEAAA95550000),
    .INIT_0B(256'h550003FFFAAA95554000FFFEAAA95550003FFFAAAA5554000FFFFAAA95550000),
    .INIT_0C(256'h554000FFFEAAA55540003FFFAAA95550000FFFEAAA55540003FFFAAA95550000),
    .INIT_0D(256'h554000FFFFAAA95550003FFFAAAA5554000FFFEAAA55550003FFFAAA95550000),
    .INIT_0E(256'h5550003FFFAAAA5554000FFFEAAA5554000FFFFAAA95550003FFFAAA95550000),
    .INIT_0F(256'h5554000FFFEAAA5554000FFFFAAA95550003FFFAAA95550003FFFAAA95550000),
    .INIT_10(256'h95550003FFFAAA95550003FFFAAA95550003FFFAAA95550003FFFAAA95550000),
    .INIT_11(256'hA5554000FFFEAAA5554000FFFEAAA5554000FFFEAAA5554000FFFEAAA5554000),
    .INIT_12(256'hA9555000FFFEAAA5554000FFFEAAA5554000FFFEAAA5554000FFFEAAA5554000),
    .INIT_13(256'hAA5550003FFFAAA95550003FFFAAA9555000FFFEAAA5554000FFFEAAA5554000),
    .INIT_14(256'hAA5554000FFFEAAA5550003FFFAAA95550003FFFAAA5554000FFFEAAA5554000),
    .INIT_15(256'hAA95550003FFEAAA5554000FFFEAAA5550003FFFAAA9555000FFFEAAA5554000),
    .INIT_16(256'hAAA5554003FFFAAA9555000FFFEAAA5554003FFFAAA9555000FFFEAAA5554000),
    .INIT_17(256'hAAA9555000FFFEAAA5550003FFFAAA5554000FFFEAA95550003FFEAAA5554000),
    .INIT_18(256'hEAAA5550003FFEAAA5554003FFFAAA9555000FFFEAA95550003FFEAAA5554000),
    .INIT_19(256'hFAAA5554003FFFAAA9554000FFFEAA9555000FFFEAAA5550003FFFAAA5554000),
    .INIT_1A(256'hFEAA9555000FFFEAA95550003FFEAAA5550003FFEAAA5554003FFFAAA5554000),
    .INIT_1B(256'hFEAAA5550003FFEAAA5550003FFFAAA5554003FFFAAA5554003FFFAAA5554000),
    .INIT_1C(256'hFFAAA9554003FFFAAA9554000FFFAAA9554003FFFAAA9554003FFFAAA5554000),
    .INIT_1D(256'hFFEAA9555000FFFEAA9555000FFFEAA9554000FFFAAA9554000FFFAAA9554000),
    .INIT_1E(256'hFFFAAA5554003FFEAAA5550003FFEAA9555000FFFEAA9554000FFFAAA9554000),
    .INIT_1F(256'hFFFAAA9554003FFFAAA5554003FFEAAA555000FFFEAA9555000FFFAAA9554000),
    .INIT_20(256'h3FFEAAA555000FFFAAA9554003FFFAAA5554003FFEAA9555000FFFAAA9554000),
    .INIT_21(256'h0FFFAAA5554003FFEAA9555000FFFAAA9554003FFEAAA555000FFFEAA9554000),
    .INIT_22(256'h0FFFEAA9554003FFFAAA555000FFFEAA9554003FFFAAA555000FFFEAA9554000),
    .INIT_23(256'h03FFEAAA555000FFFAAA5554003FFEAA9555000FFFAAA5550003FFEAA9554000),
    .INIT_24(256'h00FFFAAA5554003FFEAA9554003FFFAAA555000FFFAAA5554003FFEAA9554000),
    .INIT_25(256'h003FFEAA9554003FFEAA9555000FFFAAA555000FFFAAA9554003FFEAA9554000),
    .INIT_26(256'h003FFFAAA555000FFFAAA555000FFFAAA5554003FFEAA9554003FFEAA9554000),
    .INIT_27(256'h000FFFAAA555000FFFAAA9554003FFEAA9554003FFEAA9554003FFEAA9554000),
    .INIT_28(256'h4003FFEAA9554003FFEAA9554003FFEAA9554003FFEAA9554003FFEAA9554000),
    .INIT_29(256'h5000FFFAAA555003FFFAAA555000FFFAAA555003FFFAAA555003FFFAA9554000),
    .INIT_2A(256'h5000FFFAAA555000FFFAAA555000FFFAAA555000FFFAAA555000FFFAAA555000),
    .INIT_2B(256'h54003FFEAA9554003FFEAA955000FFFAAA555000FFFAAA555000FFFAAA555000),
    .INIT_2C(256'h55000FFFAAA554003FFEAA9554003FFEAA955400FFFAAA555000FFFAAA555000),
    .INIT_2D(256'h55400FFFAAA555000FFFAA9554003FFEAA9554003FFAAA555000FFFAAA555000),
    .INIT_2E(256'h554003FFEAA955400FFFAAA555000FFEAA9554003FFEAA955000FFFAAA555000),
    .INIT_2F(256'h555000FFFAA9554003FFEAA555000FFFAAA554003FFEAA955400FFFAAA555000),
    .INIT_30(256'h955400FFFAAA555003FFEAA955400FFFAAA555003FFEAA955400FFFAAA555000),
    .INIT_31(256'hA554003FFEAA955000FFFAA9554003FFEAA555000FFEAA9554003FFAAA555000),
    .INIT_32(256'hA555000FFEAA955400FFFAAA554003FFEAA955000FFFAA9554003FFAAA555000),
    .INIT_33(256'hA955400FFFAAA554003FFEAA555000FFEAA955400FFFAAA554003FFEAA555000),
    .INIT_34(256'hAA554003FFEAA555003FFEAA955000FFFAA955400FFFAAA554003FFEAA555000),
    .INIT_35(256'hAA555000FFEAA955000FFEAA955400FFFAAA554003FFAAA555003FFEAA555000),
    .INIT_36(256'hAA955400FFFAA955400FFFAAA554003FFAAA554003FFEAA555003FFEAA555000),
    .INIT_37(256'hAAA554003FFAAA554003FFAAA554003FFEAA555003FFEAA555003FFEAA555000),
    .INIT_38(256'hEAA555003FFEAA555003FFEAA555003FFEAA555003FFEAA555003FFEAA555000),
    .INIT_39(256'hFAA955400FFEAA955000FFEAA955000FFEAA955000FFEAA955000FFEAA955000),
    .INIT_3A(256'hFAAA554003FFAAA55400FFFAA955400FFFAA955400FFEAA955000FFEAA955000),
    .INIT_3B(256'hFEAA555003FFEAA554003FFAAA55400FFFAA955400FFFAA955000FFEAA955000),
    .INIT_3C(256'hFFAA955000FFEAA955003FFEAA554003FFAAA55400FFFAA955400FFEAA955000),
    .INIT_3D(256'hFFAAA55400FFFAA955000FFEAA555003FFEAA554003FFAA955400FFEAA955000),
    .INIT_3E(256'hFFEAA555003FFAAA55400FFEAA955003FFEAA555003FFAA955400FFEAA955000),
    .INIT_3F(256'hFFEAA955003FFEAA554003FFAA955400FFEAA555003FFAAA55400FFFAA955000),
    .INIT_40(256'h3FFAA955400FFEAA955003FFAAA55400FFEAA955003FFEAA55400FFFAA955000),
    .INIT_41(256'h3FFEAA554003FFAA955003FFEAA55400FFFAA955003FFEAA55400FFFAA955000),
    .INIT_42(256'h0FFEAA955003FFAAA55400FFEAA555003FFAA955400FFEAA554003FFAA955000),
    .INIT_43(256'h03FFAA955000FFEAA55400FFFAA955003FFAAA55400FFEAA555003FFAA955000),
    .INIT_44(256'h03FFEAA55400FFEAA955003FFAA955003FFEAA55400FFEAA555003FFAA955000),
    .INIT_45(256'h00FFEAA555003FFAA955003FFAA955400FFEAA55400FFEAA955003FFAA955000),
    .INIT_46(256'h003FFAA955003FFAA955400FFEAA55400FFEAA554003FFAA955003FFAA955000),
    .INIT_47(256'h003FFAA955400FFEAA55400FFEAA55400FFEAA955003FFAA955003FFAA955000),
    .INIT_48(256'h400FFEAA55400FFEAA55400FFEAA955003FFAA955003FFAA955003FFAA955000),
    .INIT_49(256'h4003FFAA955003FFAA955003FFAA955003FFAA955003FFAA955003FFAA955000),
    .INIT_4A(256'h5003FFAA955003FFAA955003FFAA955003FFAA955003FFAA955003FFAA955000),
    .INIT_4B(256'h5400FFEAA55400FFEAA55400FFEAA55400FFEAA55400FFEAA55400FFEAA55400),
    .INIT_4C(256'h5400FFEAA55400FFEAA55400FFEAA55400FFEAA55400FFEAA55400FFEAA55400),
    .INIT_4D(256'h55003FFAA955003FFAA95500FFEAA55400FFEAA55400FFEAA55400FFEAA55400),
    .INIT_4E(256'h55403FFAA955003FFAA955003FFAA95500FFEAA55400FFEAA55400FFEAA55400),
    .INIT_4F(256'h55400FFEAA55400FFEA955003FFAA955003FFAA95400FFEAA55400FFEAA55400),
    .INIT_50(256'h955003FEAA55400FFEAA55403FFAA955003FFAA95500FFEAA55400FFEAA55400),
    .INIT_51(256'h955003FFAA955003FEAA55400FFEAA55003FFAA955003FFAA55400FFEAA55400),
    .INIT_52(256'hA55400FFEA955003FFAA95500FFEAA55400FFAA955003FFAA95400FFEAA55400),
    .INIT_53(256'hA95400FFEAA55403FFAA955003FEAA55400FFEA955003FFAA95400FFEAA55400),
    .INIT_54(256'hA955003FFAA55400FFEAA55003FFAA95400FFEAA55403FFAA95500FFEAA55400),
    .INIT_55(256'hAA55403FFAA95500FFEAA55403FFAA95500FFEAA55403FFAA95500FFEAA55400),
    .INIT_56(256'hAA55400FFEA955003FFAA55400FFAA955003FEAA55400FFAA955003FEAA55400),
    .INIT_57(256'hAA95500FFEAA55403FFAA95400FFEA955003FFAA55400FFAA955003FEAA55400),
    .INIT_58(256'hEA955003FFAA55400FFAA95500FFEAA55003FFAA95400FFEA955003FEAA55400),
    .INIT_59(256'hEAA55403FFAA95400FFEAA55003FEAA55403FFAA95500FFEA955003FEAA55400),
    .INIT_5A(256'hFAA95400FFEA955003FEAA55403FFAA55400FFAA95500FFEAA55003FFAA55400),
    .INIT_5B(256'hFEA95500FFEAA55003FFAA55403FFAA95400FFEA95500FFEAA55003FFAA55400),
    .INIT_5C(256'hFEAA55003FFAA55403FFAA95400FFAA95500FFEA955003FEAA55003FFAA55400),
    .INIT_5D(256'hFFAA55403FFAA95400FFAA95500FFEA95500FFEAA55003FEAA55403FFAA55400),
    .INIT_5E(256'hFFAA95400FFEA95500FFEA95500FFEAA55003FEAA55003FFAA55403FFAA55400),
    .INIT_5F(256'hFFEA95500FFEAA55003FEAA55003FEAA55003FFAA55403FFAA55403FFAA55400),
    .INIT_60(256'h3FEAA55003FEAA55403FFAA55403FFAA55403FFAA55403FFAA55403FFAA55400),
    .INIT_61(256'h3FFAA55403FFAA55403FFAA95403FFAA55403FFAA55403FFAA55403FFAA55400),
    .INIT_62(256'h0FFAA95400FFAA95400FFAA95400FFAA95400FFAA95400FFAA95400FFAA95400),
    .INIT_63(256'h0FFEA95500FFEA95500FFEA95500FFEA95400FFAA95400FFAA95400FFAA95400),
    .INIT_64(256'h03FEAA55003FEAA55003FEAA5500FFEA95500FFEA95500FFAA95400FFAA95400),
    .INIT_65(256'h00FFAA55403FFAA55403FEAA55003FEAA5500FFEA95500FFEA95400FFAA95400),
    .INIT_66(256'h00FFEA95400FFAA95403FFAA55403FEAA55003FEA95500FFEA95400FFAA95400),
    .INIT_67(256'h003FEA95500FFEA95400FFAA95403FFAA55003FEAA5500FFEA95500FFAA95400),
    .INIT_68(256'h403FFAA55003FEA95500FFEA95400FFAA55403FEAA55003FEA95500FFAA95400),
    .INIT_69(256'h400FFAA55403FEAA55003FEA95500FFAA95403FFAA55003FEA95500FFAA95400),
    .INIT_6A(256'h500FFEA95400FFAA55403FEAA5500FFEA95400FFAA55403FEAA5500FFEA95400),
    .INIT_6B(256'h5003FEA95500FFAA95403FFAA5500FFEA95400FFAA55403FEAA5500FFEA95400),
    .INIT_6C(256'h5403FFAA5500FFEA95400FFAA55403FEA95500FFAA95403FEAA5500FFEA95400),
    .INIT_6D(256'h5400FFAA55403FEA95500FFAA95403FEAA5500FFAA95403FFAA5500FFEA95400),
    .INIT_6E(256'h5500FFEA95403FFAA5500FFEA95403FFAA5500FFEA95403FFAA5500FFEA95400),
    .INIT_6F(256'h55003FEA95400FFAA55003FEA95400FFAA55003FEA95400FFAA55003FEA95400),
    .INIT_70(256'h95403FEAA5500FFAA95403FEAA5500FFAA55403FEA95500FFAA55003FEA95400),
    .INIT_71(256'h95500FFAA55003FEA95403FFAA5500FFAA95403FEA95500FFAA55003FEA95400),
    .INIT_72(256'hA5500FFAA95403FEA95500FFAA5500FFEA95403FEAA5500FFAA55403FEA95400),
    .INIT_73(256'hA55403FEA95403FFAA5500FFAA95403FEA95403FFAA5500FFAA55403FEA95400),
    .INIT_74(256'hA95403FEA95500FFAA5500FFEA95403FEA95400FFAA5500FFAA95403FEA95400),
    .INIT_75(256'hA95400FFAA5500FFAA95403FEA95403FEAA5500FFAA5500FFEA95403FEA95400),
    .INIT_76(256'hAA5500FFAA55403FEA95403FEA95500FFAA5500FFAA55003FEA95403FEA95400),
    .INIT_77(256'hAA55003FEA95403FEA95403FFAA5500FFAA5500FFAA55403FEA95403FEA95400),
    .INIT_78(256'hEA95403FEA95403FFAA5500FFAA5500FFAA5500FFEA95403FEA95403FEA95400),
    .INIT_79(256'hEA95400FFAA5500FFAA5500FFAA5500FFAA95403FEA95403FEA95403FEA95400),
    .INIT_7A(256'hFAA5500FFAA5500FFAA5500FFEA95403FEA95403FEA95403FEA95403FEA95400),
    .INIT_7B(256'hFAA5500FFAA95403FEA95403FEA95403FEA95403FEA95403FEA95403FEA95400),
    .INIT_7C(256'hFEA95403FEA95403FEA95403FEA95403FEA95403FEA95403FEA95403FEA95400),
    .INIT_7D(256'hFEA95403FEA95403FEA95403FEA95403FEA95403FEA95403FEA95403FEA95400),
    .INIT_7E(256'hFFAA5500FFAA5500FFAA5500FFAA5500FFAA5500FFAA5500FFAA5500FFAA5500),
    .INIT_7F(256'hFFAA5500FFAA5500FFAA5500FFAA5500FFAA5500FFAA5500FFAA5500FFAA5500),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(2),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(2),
    .WRITE_WIDTH_B(0)) 
    \coefficient_q_reg[11]_i_2 
       (.ADDRARDADDR({\coefficient_q[14]_i_4_n_0 ,\coefficient_q[14]_i_5_n_0 ,\coefficient_q[14]_i_6_n_0 ,\coefficient_q[14]_i_7_n_0 ,\coefficient_q[14]_i_8_n_0 ,\coefficient_q[14]_i_9_n_0 ,\coefficient_q[14]_i_10_n_0 ,\coefficient_q[14]_i_11_n_0 ,\coefficient_q[14]_i_12_n_0 ,\coefficient_q[14]_i_13_n_0 ,\coefficient_q[14]_i_14_n_0 ,\coefficient_q[14]_i_15_n_0 ,\coefficient_q[14]_i_16_n_0 ,\coefficient_q[14]_i_17_n_0 ,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_coefficient_q_reg[11]_i_2_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_coefficient_q_reg[11]_i_2_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_coefficient_q_reg[11]_i_2_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_coefficient_q_reg[11]_i_2_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_coefficient_q_reg[11]_i_2_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_coefficient_q_reg[11]_i_2_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_coefficient_q_reg[11]_i_2_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_coefficient_q_reg[11]_i_2_DOUTADOUT_UNCONNECTED [31:2],\coefficient_q_reg[11]_i_2_n_98 ,\coefficient_q_reg[11]_i_2_n_99 }),
        .DOUTBDOUT(\NLW_coefficient_q_reg[11]_i_2_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP(\NLW_coefficient_q_reg[11]_i_2_DOUTPADOUTP_UNCONNECTED [3:0]),
        .DOUTPBDOUTP(\NLW_coefficient_q_reg[11]_i_2_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_coefficient_q_reg[11]_i_2_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(\coefficient_q[14]_i_3_n_0 ),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_coefficient_q_reg[11]_i_2_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_coefficient_q_reg[11]_i_2_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  FDRE \coefficient_q_reg[12] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[12]_i_1_n_0 ),
        .Q(coefficient_q[12]),
        .R(1'b0));
  FDRE \coefficient_q_reg[13] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[13]_i_1_n_0 ),
        .Q(coefficient_q[13]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "245760" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "13" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h3FFFFFFFFFFFFFFFAAAAAAAAAAAAAAAA55555555555555550000000000000000),
    .INIT_01(256'h0FFFFFFFFFFFFFFFEAAAAAAAAAAAAAAA95555555555555550000000000000000),
    .INIT_02(256'h03FFFFFFFFFFFFFFFAAAAAAAAAAAAAAA95555555555555550000000000000000),
    .INIT_03(256'h00FFFFFFFFFFFFFFFEAAAAAAAAAAAAAAA5555555555555554000000000000000),
    .INIT_04(256'h003FFFFFFFFFFFFFFEAAAAAAAAAAAAAAA5555555555555554000000000000000),
    .INIT_05(256'h000FFFFFFFFFFFFFFFAAAAAAAAAAAAAAA9555555555555554000000000000000),
    .INIT_06(256'h000FFFFFFFFFFFFFFFEAAAAAAAAAAAAAA9555555555555554000000000000000),
    .INIT_07(256'h0003FFFFFFFFFFFFFFEAAAAAAAAAAAAAA9555555555555554000000000000000),
    .INIT_08(256'h0000FFFFFFFFFFFFFFFAAAAAAAAAAAAAAA555555555555555000000000000000),
    .INIT_09(256'h00003FFFFFFFFFFFFFFEAAAAAAAAAAAAAA555555555555555000000000000000),
    .INIT_0A(256'h00000FFFFFFFFFFFFFFEAAAAAAAAAAAAAA955555555555555000000000000000),
    .INIT_0B(256'h000003FFFFFFFFFFFFFFAAAAAAAAAAAAAA955555555555555000000000000000),
    .INIT_0C(256'h000000FFFFFFFFFFFFFFEAAAAAAAAAAAAAA55555555555555400000000000000),
    .INIT_0D(256'h000000FFFFFFFFFFFFFFEAAAAAAAAAAAAAA55555555555555400000000000000),
    .INIT_0E(256'h0000003FFFFFFFFFFFFFFAAAAAAAAAAAAAA55555555555555400000000000000),
    .INIT_0F(256'h0000000FFFFFFFFFFFFFFAAAAAAAAAAAAAA95555555555555400000000000000),
    .INIT_10(256'h00000003FFFFFFFFFFFFFEAAAAAAAAAAAAA95555555555555400000000000000),
    .INIT_11(256'h00000000FFFFFFFFFFFFFFAAAAAAAAAAAAAA5555555555555500000000000000),
    .INIT_12(256'h00000000FFFFFFFFFFFFFFAAAAAAAAAAAAAA5555555555555500000000000000),
    .INIT_13(256'h000000003FFFFFFFFFFFFFEAAAAAAAAAAAAA5555555555555500000000000000),
    .INIT_14(256'h000000000FFFFFFFFFFFFFEAAAAAAAAAAAAA9555555555555500000000000000),
    .INIT_15(256'h0000000003FFFFFFFFFFFFFAAAAAAAAAAAAA9555555555555500000000000000),
    .INIT_16(256'h0000000003FFFFFFFFFFFFFAAAAAAAAAAAAA9555555555555500000000000000),
    .INIT_17(256'h0000000000FFFFFFFFFFFFFEAAAAAAAAAAAAA555555555555540000000000000),
    .INIT_18(256'h00000000003FFFFFFFFFFFFEAAAAAAAAAAAAA555555555555540000000000000),
    .INIT_19(256'h00000000003FFFFFFFFFFFFFAAAAAAAAAAAAA555555555555540000000000000),
    .INIT_1A(256'h00000000000FFFFFFFFFFFFFEAAAAAAAAAAAA955555555555540000000000000),
    .INIT_1B(256'h000000000003FFFFFFFFFFFFEAAAAAAAAAAAA955555555555540000000000000),
    .INIT_1C(256'h000000000003FFFFFFFFFFFFFAAAAAAAAAAAA955555555555540000000000000),
    .INIT_1D(256'h000000000000FFFFFFFFFFFFFAAAAAAAAAAAAA55555555555550000000000000),
    .INIT_1E(256'h0000000000003FFFFFFFFFFFFEAAAAAAAAAAAA55555555555550000000000000),
    .INIT_1F(256'h0000000000003FFFFFFFFFFFFEAAAAAAAAAAAA55555555555550000000000000),
    .INIT_20(256'h4000000000000FFFFFFFFFFFFEAAAAAAAAAAAA95555555555550000000000000),
    .INIT_21(256'h50000000000003FFFFFFFFFFFFAAAAAAAAAAAA95555555555550000000000000),
    .INIT_22(256'h50000000000003FFFFFFFFFFFFAAAAAAAAAAAA95555555555550000000000000),
    .INIT_23(256'h54000000000000FFFFFFFFFFFFEAAAAAAAAAAAA5555555555554000000000000),
    .INIT_24(256'h550000000000003FFFFFFFFFFFEAAAAAAAAAAAA5555555555554000000000000),
    .INIT_25(256'h554000000000003FFFFFFFFFFFFAAAAAAAAAAAA5555555555554000000000000),
    .INIT_26(256'h554000000000000FFFFFFFFFFFFAAAAAAAAAAAA9555555555554000000000000),
    .INIT_27(256'h555000000000000FFFFFFFFFFFFEAAAAAAAAAAA9555555555554000000000000),
    .INIT_28(256'h5554000000000003FFFFFFFFFFFEAAAAAAAAAAA9555555555554000000000000),
    .INIT_29(256'h5555000000000003FFFFFFFFFFFFAAAAAAAAAAA9555555555554000000000000),
    .INIT_2A(256'h5555000000000000FFFFFFFFFFFFAAAAAAAAAAAA555555555555000000000000),
    .INIT_2B(256'h55554000000000003FFFFFFFFFFFAAAAAAAAAAAA555555555555000000000000),
    .INIT_2C(256'h55555000000000003FFFFFFFFFFFEAAAAAAAAAAA555555555555000000000000),
    .INIT_2D(256'h55555000000000000FFFFFFFFFFFEAAAAAAAAAAA955555555555000000000000),
    .INIT_2E(256'h55555400000000000FFFFFFFFFFFFAAAAAAAAAAA955555555555000000000000),
    .INIT_2F(256'h555555000000000003FFFFFFFFFFFAAAAAAAAAAA955555555555000000000000),
    .INIT_30(256'h555555000000000003FFFFFFFFFFFAAAAAAAAAAA955555555555000000000000),
    .INIT_31(256'h555555400000000000FFFFFFFFFFFEAAAAAAAAAAA55555555555400000000000),
    .INIT_32(256'h555555500000000000FFFFFFFFFFFEAAAAAAAAAAA55555555555400000000000),
    .INIT_33(256'h5555555000000000003FFFFFFFFFFFAAAAAAAAAAA55555555555400000000000),
    .INIT_34(256'h5555555400000000003FFFFFFFFFFFAAAAAAAAAAA55555555555400000000000),
    .INIT_35(256'h5555555500000000000FFFFFFFFFFFAAAAAAAAAAA95555555555400000000000),
    .INIT_36(256'h5555555500000000000FFFFFFFFFFFEAAAAAAAAAA95555555555400000000000),
    .INIT_37(256'h55555555400000000003FFFFFFFFFFEAAAAAAAAAA95555555555400000000000),
    .INIT_38(256'h55555555400000000003FFFFFFFFFFEAAAAAAAAAA95555555555400000000000),
    .INIT_39(256'h55555555500000000000FFFFFFFFFFFAAAAAAAAAAA5555555555500000000000),
    .INIT_3A(256'h55555555540000000000FFFFFFFFFFFAAAAAAAAAAA5555555555500000000000),
    .INIT_3B(256'h555555555400000000003FFFFFFFFFFAAAAAAAAAAA5555555555500000000000),
    .INIT_3C(256'h555555555500000000003FFFFFFFFFFEAAAAAAAAAA5555555555500000000000),
    .INIT_3D(256'h555555555500000000000FFFFFFFFFFEAAAAAAAAAA9555555555500000000000),
    .INIT_3E(256'h555555555540000000000FFFFFFFFFFEAAAAAAAAAA9555555555500000000000),
    .INIT_3F(256'h5555555555400000000003FFFFFFFFFFAAAAAAAAAA9555555555500000000000),
    .INIT_40(256'h9555555555500000000003FFFFFFFFFFAAAAAAAAAA9555555555500000000000),
    .INIT_41(256'h9555555555540000000003FFFFFFFFFFAAAAAAAAAA9555555555500000000000),
    .INIT_42(256'hA555555555540000000000FFFFFFFFFFEAAAAAAAAAA555555555540000000000),
    .INIT_43(256'hA955555555550000000000FFFFFFFFFFEAAAAAAAAAA555555555540000000000),
    .INIT_44(256'hA9555555555500000000003FFFFFFFFFEAAAAAAAAAA555555555540000000000),
    .INIT_45(256'hAA555555555540000000003FFFFFFFFFFAAAAAAAAAA555555555540000000000),
    .INIT_46(256'hAA955555555540000000000FFFFFFFFFFAAAAAAAAAA955555555540000000000),
    .INIT_47(256'hAA955555555550000000000FFFFFFFFFFAAAAAAAAAA955555555540000000000),
    .INIT_48(256'hAAA55555555550000000000FFFFFFFFFFEAAAAAAAAA955555555540000000000),
    .INIT_49(256'hAAA955555555540000000003FFFFFFFFFEAAAAAAAAA955555555540000000000),
    .INIT_4A(256'hAAA955555555540000000003FFFFFFFFFEAAAAAAAAA955555555540000000000),
    .INIT_4B(256'hAAAA55555555550000000000FFFFFFFFFFAAAAAAAAAA55555555550000000000),
    .INIT_4C(256'hAAAA55555555550000000000FFFFFFFFFFAAAAAAAAAA55555555550000000000),
    .INIT_4D(256'hAAAA95555555554000000000FFFFFFFFFFAAAAAAAAAA55555555550000000000),
    .INIT_4E(256'hAAAA955555555540000000003FFFFFFFFFAAAAAAAAAA55555555550000000000),
    .INIT_4F(256'hAAAAA55555555550000000003FFFFFFFFFEAAAAAAAAA55555555550000000000),
    .INIT_50(256'hAAAAA95555555550000000003FFFFFFFFFEAAAAAAAAA55555555550000000000),
    .INIT_51(256'hAAAAA95555555554000000000FFFFFFFFFEAAAAAAAAA95555555550000000000),
    .INIT_52(256'hAAAAAA5555555554000000000FFFFFFFFFFAAAAAAAAA95555555550000000000),
    .INIT_53(256'hAAAAAA55555555540000000003FFFFFFFFFAAAAAAAAA95555555550000000000),
    .INIT_54(256'hAAAAAA95555555550000000003FFFFFFFFFAAAAAAAAA95555555550000000000),
    .INIT_55(256'hAAAAAA95555555550000000003FFFFFFFFFAAAAAAAAA95555555550000000000),
    .INIT_56(256'hAAAAAAA5555555554000000000FFFFFFFFFEAAAAAAAAA5555555554000000000),
    .INIT_57(256'hAAAAAAA5555555554000000000FFFFFFFFFEAAAAAAAAA5555555554000000000),
    .INIT_58(256'hAAAAAAA9555555555000000000FFFFFFFFFEAAAAAAAAA5555555554000000000),
    .INIT_59(256'hAAAAAAA95555555550000000003FFFFFFFFEAAAAAAAAA5555555554000000000),
    .INIT_5A(256'hAAAAAAAA5555555554000000003FFFFFFFFFAAAAAAAAA5555555554000000000),
    .INIT_5B(256'hAAAAAAAA5555555554000000003FFFFFFFFFAAAAAAAAA5555555554000000000),
    .INIT_5C(256'hAAAAAAAA9555555554000000000FFFFFFFFFAAAAAAAAA9555555554000000000),
    .INIT_5D(256'hAAAAAAAA9555555555000000000FFFFFFFFFAAAAAAAAA9555555554000000000),
    .INIT_5E(256'hAAAAAAAAA555555555000000000FFFFFFFFFEAAAAAAAA9555555554000000000),
    .INIT_5F(256'hAAAAAAAAA5555555554000000003FFFFFFFFEAAAAAAAA9555555554000000000),
    .INIT_60(256'hEAAAAAAAA9555555554000000003FFFFFFFFEAAAAAAAA9555555554000000000),
    .INIT_61(256'hEAAAAAAAA9555555554000000003FFFFFFFFEAAAAAAAA9555555554000000000),
    .INIT_62(256'hFAAAAAAAAA555555555000000000FFFFFFFFFAAAAAAAAA555555555000000000),
    .INIT_63(256'hFAAAAAAAAA555555555000000000FFFFFFFFFAAAAAAAAA555555555000000000),
    .INIT_64(256'hFEAAAAAAAA955555555400000000FFFFFFFFFAAAAAAAAA555555555000000000),
    .INIT_65(256'hFFAAAAAAAA9555555554000000003FFFFFFFFAAAAAAAAA555555555000000000),
    .INIT_66(256'hFFAAAAAAAAA555555554000000003FFFFFFFFEAAAAAAAA555555555000000000),
    .INIT_67(256'hFFEAAAAAAAA555555555000000003FFFFFFFFEAAAAAAAA555555555000000000),
    .INIT_68(256'hFFEAAAAAAAA955555555000000000FFFFFFFFEAAAAAAAA955555555000000000),
    .INIT_69(256'hFFFAAAAAAAA955555555400000000FFFFFFFFEAAAAAAAA955555555000000000),
    .INIT_6A(256'hFFFAAAAAAAAA55555555400000000FFFFFFFFFAAAAAAAA955555555000000000),
    .INIT_6B(256'hFFFEAAAAAAAA55555555400000000FFFFFFFFFAAAAAAAA955555555000000000),
    .INIT_6C(256'hFFFEAAAAAAAA555555555000000003FFFFFFFFAAAAAAAA955555555000000000),
    .INIT_6D(256'hFFFFAAAAAAAA955555555000000003FFFFFFFFAAAAAAAA955555555000000000),
    .INIT_6E(256'hFFFFAAAAAAAA955555555000000003FFFFFFFFAAAAAAAA955555555000000000),
    .INIT_6F(256'hFFFFEAAAAAAAA55555555400000000FFFFFFFFEAAAAAAAA55555555400000000),
    .INIT_70(256'hFFFFEAAAAAAAA55555555400000000FFFFFFFFEAAAAAAAA55555555400000000),
    .INIT_71(256'hFFFFFAAAAAAAA95555555400000000FFFFFFFFEAAAAAAAA55555555400000000),
    .INIT_72(256'hFFFFFAAAAAAAA95555555500000000FFFFFFFFEAAAAAAAA55555555400000000),
    .INIT_73(256'hFFFFFEAAAAAAA955555555000000003FFFFFFFEAAAAAAAA55555555400000000),
    .INIT_74(256'hFFFFFEAAAAAAAA55555555000000003FFFFFFFFAAAAAAAA55555555400000000),
    .INIT_75(256'hFFFFFFAAAAAAAA55555555400000003FFFFFFFFAAAAAAAA55555555400000000),
    .INIT_76(256'hFFFFFFAAAAAAAA95555555400000000FFFFFFFFAAAAAAAA95555555400000000),
    .INIT_77(256'hFFFFFFEAAAAAAA95555555400000000FFFFFFFFAAAAAAAA95555555400000000),
    .INIT_78(256'hFFFFFFEAAAAAAA95555555500000000FFFFFFFFAAAAAAAA95555555400000000),
    .INIT_79(256'hFFFFFFFAAAAAAAA5555555500000000FFFFFFFFEAAAAAAA95555555400000000),
    .INIT_7A(256'hFFFFFFFAAAAAAAA55555555000000003FFFFFFFEAAAAAAA95555555400000000),
    .INIT_7B(256'hFFFFFFFAAAAAAAA95555555400000003FFFFFFFEAAAAAAA95555555400000000),
    .INIT_7C(256'hFFFFFFFEAAAAAAA95555555400000003FFFFFFFEAAAAAAA95555555400000000),
    .INIT_7D(256'hFFFFFFFEAAAAAAA95555555400000003FFFFFFFEAAAAAAA95555555400000000),
    .INIT_7E(256'hFFFFFFFFAAAAAAAA5555555500000000FFFFFFFFAAAAAAAA5555555500000000),
    .INIT_7F(256'hFFFFFFFFAAAAAAAA5555555500000000FFFFFFFFAAAAAAAA5555555500000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(2),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(2),
    .WRITE_WIDTH_B(0)) 
    \coefficient_q_reg[13]_i_2 
       (.ADDRARDADDR({\coefficient_q[14]_i_4_n_0 ,\coefficient_q[14]_i_5_n_0 ,\coefficient_q[14]_i_6_n_0 ,\coefficient_q[14]_i_7_n_0 ,\coefficient_q[14]_i_8_n_0 ,\coefficient_q[14]_i_9_n_0 ,\coefficient_q[14]_i_10_n_0 ,\coefficient_q[14]_i_11_n_0 ,\coefficient_q[14]_i_12_n_0 ,\coefficient_q[14]_i_13_n_0 ,\coefficient_q[14]_i_14_n_0 ,\coefficient_q[14]_i_15_n_0 ,\coefficient_q[14]_i_16_n_0 ,\coefficient_q[14]_i_17_n_0 ,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_coefficient_q_reg[13]_i_2_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_coefficient_q_reg[13]_i_2_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_coefficient_q_reg[13]_i_2_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_coefficient_q_reg[13]_i_2_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_coefficient_q_reg[13]_i_2_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_coefficient_q_reg[13]_i_2_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_coefficient_q_reg[13]_i_2_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_coefficient_q_reg[13]_i_2_DOUTADOUT_UNCONNECTED [31:2],\coefficient_q_reg[13]_i_2_n_98 ,\coefficient_q_reg[13]_i_2_n_99 }),
        .DOUTBDOUT(\NLW_coefficient_q_reg[13]_i_2_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP(\NLW_coefficient_q_reg[13]_i_2_DOUTPADOUTP_UNCONNECTED [3:0]),
        .DOUTPBDOUTP(\NLW_coefficient_q_reg[13]_i_2_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_coefficient_q_reg[13]_i_2_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(\coefficient_q[14]_i_3_n_0 ),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_coefficient_q_reg[13]_i_2_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_coefficient_q_reg[13]_i_2_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  FDRE \coefficient_q_reg[14] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[14]_i_1_n_0 ),
        .Q(coefficient_q[14]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d1" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "245760" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAMB18E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'hC000000000000000000000000000000080000000000000000000000000000000),
    .INIT_01(256'hF0000000000000000000000000000000E0000000000000000000000000000000),
    .INIT_02(256'hFC000000000000000000000000000000F8000000000000000000000000000000),
    .INIT_03(256'hFE000000000000000000000000000000FC000000000000000000000000000000),
    .INIT_04(256'hFF800000000000000000000000000000FF000000000000000000000000000000),
    .INIT_05(256'hFFE00000000000000000000000000000FFC00000000000000000000000000000),
    .INIT_06(256'hFFF00000000000000000000000000000FFF00000000000000000000000000000),
    .INIT_07(256'hFFFC0000000000000000000000000000FFF80000000000000000000000000000),
    .INIT_08(256'hFFFF0000000000000000000000000000FFFE0000000000000000000000000000),
    .INIT_09(256'hFFFF8000000000000000000000000000FFFF0000000000000000000000000000),
    .INIT_0A(256'hFFFFE000000000000000000000000000FFFFC000000000000000000000000000),
    .INIT_0B(256'hFFFFF000000000000000000000000000FFFFE000000000000000000000000000),
    .INIT_0C(256'hFFFFF800000000000000000000000000FFFFF800000000000000000000000000),
    .INIT_0D(256'hFFFFFE00000000000000000000000000FFFFFC00000000000000000000000000),
    .INIT_0E(256'hFFFFFF00000000000000000000000000FFFFFE00000000000000000000000000),
    .INIT_0F(256'hFFFFFF80000000000000000000000000FFFFFF80000000000000000000000000),
    .INIT_10(256'hFFFFFFE0000000000000000000000000FFFFFFC0000000000000000000000000),
    .INIT_11(256'hFFFFFFF0000000000000000000000000FFFFFFE0000000000000000000000000),
    .INIT_12(256'hFFFFFFF8000000000000000000000000FFFFFFF8000000000000000000000000),
    .INIT_13(256'hFFFFFFFC000000000000000000000000FFFFFFFC000000000000000000000000),
    .INIT_14(256'hFFFFFFFE000000000000000000000000FFFFFFFE000000000000000000000000),
    .INIT_15(256'hFFFFFFFF800000000000000000000000FFFFFFFF000000000000000000000000),
    .INIT_16(256'hFFFFFFFFC00000000000000000000000FFFFFFFF800000000000000000000000),
    .INIT_17(256'hFFFFFFFFE00000000000000000000000FFFFFFFFC00000000000000000000000),
    .INIT_18(256'hFFFFFFFFF00000000000000000000000FFFFFFFFE00000000000000000000000),
    .INIT_19(256'hFFFFFFFFF80000000000000000000000FFFFFFFFF00000000000000000000000),
    .INIT_1A(256'hFFFFFFFFFC0000000000000000000000FFFFFFFFF80000000000000000000000),
    .INIT_1B(256'hFFFFFFFFFE0000000000000000000000FFFFFFFFFC0000000000000000000000),
    .INIT_1C(256'hFFFFFFFFFF0000000000000000000000FFFFFFFFFE0000000000000000000000),
    .INIT_1D(256'hFFFFFFFFFF8000000000000000000000FFFFFFFFFF0000000000000000000000),
    .INIT_1E(256'hFFFFFFFFFFC000000000000000000000FFFFFFFFFF8000000000000000000000),
    .INIT_1F(256'hFFFFFFFFFFE000000000000000000000FFFFFFFFFFC000000000000000000000),
    .INIT_20(256'hFFFFFFFFFFE000000000000000000000FFFFFFFFFFE000000000000000000000),
    .INIT_21(256'hFFFFFFFFFFF000000000000000000000FFFFFFFFFFF000000000000000000000),
    .INIT_22(256'hFFFFFFFFFFF800000000000000000000FFFFFFFFFFF800000000000000000000),
    .INIT_23(256'hFFFFFFFFFFFC00000000000000000000FFFFFFFFFFFC00000000000000000000),
    .INIT_24(256'hFFFFFFFFFFFE00000000000000000000FFFFFFFFFFFC00000000000000000000),
    .INIT_25(256'hFFFFFFFFFFFF00000000000000000000FFFFFFFFFFFE00000000000000000000),
    .INIT_26(256'hFFFFFFFFFFFF00000000000000000000FFFFFFFFFFFF00000000000000000000),
    .INIT_27(256'hFFFFFFFFFFFF80000000000000000000FFFFFFFFFFFF80000000000000000000),
    .INIT_28(256'hFFFFFFFFFFFFC0000000000000000000FFFFFFFFFFFF80000000000000000000),
    .INIT_29(256'hFFFFFFFFFFFFE0000000000000000000FFFFFFFFFFFFC0000000000000000000),
    .INIT_2A(256'hFFFFFFFFFFFFE0000000000000000000FFFFFFFFFFFFE0000000000000000000),
    .INIT_2B(256'hFFFFFFFFFFFFF0000000000000000000FFFFFFFFFFFFF0000000000000000000),
    .INIT_2C(256'hFFFFFFFFFFFFF8000000000000000000FFFFFFFFFFFFF0000000000000000000),
    .INIT_2D(256'hFFFFFFFFFFFFF8000000000000000000FFFFFFFFFFFFF8000000000000000000),
    .INIT_2E(256'hFFFFFFFFFFFFFC000000000000000000FFFFFFFFFFFFFC000000000000000000),
    .INIT_2F(256'hFFFFFFFFFFFFFE000000000000000000FFFFFFFFFFFFFC000000000000000000),
    .INIT_30(256'hFFFFFFFFFFFFFE000000000000000000FFFFFFFFFFFFFE000000000000000000),
    .INIT_31(256'hFFFFFFFFFFFFFF000000000000000000FFFFFFFFFFFFFF000000000000000000),
    .INIT_32(256'hFFFFFFFFFFFFFF800000000000000000FFFFFFFFFFFFFF000000000000000000),
    .INIT_33(256'hFFFFFFFFFFFFFF800000000000000000FFFFFFFFFFFFFF800000000000000000),
    .INIT_34(256'hFFFFFFFFFFFFFFC00000000000000000FFFFFFFFFFFFFFC00000000000000000),
    .INIT_35(256'hFFFFFFFFFFFFFFC00000000000000000FFFFFFFFFFFFFFC00000000000000000),
    .INIT_36(256'hFFFFFFFFFFFFFFE00000000000000000FFFFFFFFFFFFFFE00000000000000000),
    .INIT_37(256'hFFFFFFFFFFFFFFF00000000000000000FFFFFFFFFFFFFFE00000000000000000),
    .INIT_38(256'hFFFFFFFFFFFFFFF00000000000000000FFFFFFFFFFFFFFF00000000000000000),
    .INIT_39(256'hFFFFFFFFFFFFFFF80000000000000000FFFFFFFFFFFFFFF00000000000000000),
    .INIT_3A(256'hFFFFFFFFFFFFFFF80000000000000000FFFFFFFFFFFFFFF80000000000000000),
    .INIT_3B(256'hFFFFFFFFFFFFFFFC0000000000000000FFFFFFFFFFFFFFFC0000000000000000),
    .INIT_3C(256'hFFFFFFFFFFFFFFFC0000000000000000FFFFFFFFFFFFFFFC0000000000000000),
    .INIT_3D(256'hFFFFFFFFFFFFFFFE0000000000000000FFFFFFFFFFFFFFFE0000000000000000),
    .INIT_3E(256'hFFFFFFFFFFFFFFFE0000000000000000FFFFFFFFFFFFFFFE0000000000000000),
    .INIT_3F(256'hFFFFFFFFFFFFFFFF0000000000000000FFFFFFFFFFFFFFFF0000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(1),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(1),
    .WRITE_WIDTH_B(0)) 
    \coefficient_q_reg[14]_i_2 
       (.ADDRARDADDR({\coefficient_q[14]_i_4_n_0 ,\coefficient_q[14]_i_5_n_0 ,\coefficient_q[14]_i_6_n_0 ,\coefficient_q[14]_i_7_n_0 ,\coefficient_q[14]_i_8_n_0 ,\coefficient_q[14]_i_9_n_0 ,\coefficient_q[14]_i_10_n_0 ,\coefficient_q[14]_i_11_n_0 ,\coefficient_q[14]_i_12_n_0 ,\coefficient_q[14]_i_13_n_0 ,\coefficient_q[14]_i_14_n_0 ,\coefficient_q[14]_i_15_n_0 ,\coefficient_q[14]_i_16_n_0 ,\coefficient_q[14]_i_17_n_0 }),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_coefficient_q_reg[14]_i_2_CASDOUTA_UNCONNECTED [15:0]),
        .CASDOUTB(\NLW_coefficient_q_reg[14]_i_2_CASDOUTB_UNCONNECTED [15:0]),
        .CASDOUTPA(\NLW_coefficient_q_reg[14]_i_2_CASDOUTPA_UNCONNECTED [1:0]),
        .CASDOUTPB(\NLW_coefficient_q_reg[14]_i_2_CASDOUTPB_UNCONNECTED [1:0]),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1}),
        .DOUTADOUT({\NLW_coefficient_q_reg[14]_i_2_DOUTADOUT_UNCONNECTED [15:1],\coefficient_q_reg[14]_i_2_n_47 }),
        .DOUTBDOUT(\NLW_coefficient_q_reg[14]_i_2_DOUTBDOUT_UNCONNECTED [15:0]),
        .DOUTPADOUTP(\NLW_coefficient_q_reg[14]_i_2_DOUTPADOUTP_UNCONNECTED [1:0]),
        .DOUTPBDOUTP(\NLW_coefficient_q_reg[14]_i_2_DOUTPBDOUTP_UNCONNECTED [1:0]),
        .ENARDEN(\coefficient_q[14]_i_3_n_0 ),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
  FDRE \coefficient_q_reg[1] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[1]_i_1_n_0 ),
        .Q(coefficient_q[1]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "245760" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "1" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_02(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_06(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_0A(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_0E(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_12(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_16(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_1A(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_1E(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_22(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_26(256'h00000000000000000000000000000000000000000000000000000000000000AC),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000088),
    .INIT_2A(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_2E(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_32(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_36(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_3A(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_3E(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_41(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_45(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_49(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_4D(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_51(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_55(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_59(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_5D(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_61(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_65(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_69(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_6D(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_71(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_75(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_79(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000024),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_7D(256'h000000000000000000000000000000000000000000000000000000000000002C),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000008),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(2),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(2),
    .WRITE_WIDTH_B(0)) 
    \coefficient_q_reg[1]_i_2 
       (.ADDRARDADDR({\coefficient_q[14]_i_4_n_0 ,\coefficient_q[14]_i_5_n_0 ,\coefficient_q[14]_i_6_n_0 ,\coefficient_q[14]_i_7_n_0 ,\coefficient_q[14]_i_8_n_0 ,\coefficient_q[14]_i_9_n_0 ,\coefficient_q[14]_i_10_n_0 ,\coefficient_q[14]_i_11_n_0 ,\coefficient_q[14]_i_12_n_0 ,\coefficient_q[14]_i_13_n_0 ,\coefficient_q[14]_i_14_n_0 ,\coefficient_q[14]_i_15_n_0 ,\coefficient_q[14]_i_16_n_0 ,\coefficient_q[14]_i_17_n_0 ,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_coefficient_q_reg[1]_i_2_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_coefficient_q_reg[1]_i_2_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_coefficient_q_reg[1]_i_2_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_coefficient_q_reg[1]_i_2_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_coefficient_q_reg[1]_i_2_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_coefficient_q_reg[1]_i_2_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_coefficient_q_reg[1]_i_2_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_coefficient_q_reg[1]_i_2_DOUTADOUT_UNCONNECTED [31:2],\coefficient_q_reg[1]_i_2_n_98 ,\coefficient_q_reg[1]_i_2_n_99 }),
        .DOUTBDOUT(\NLW_coefficient_q_reg[1]_i_2_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP(\NLW_coefficient_q_reg[1]_i_2_DOUTPADOUTP_UNCONNECTED [3:0]),
        .DOUTPBDOUTP(\NLW_coefficient_q_reg[1]_i_2_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_coefficient_q_reg[1]_i_2_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(\coefficient_q[14]_i_3_n_0 ),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_coefficient_q_reg[1]_i_2_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_coefficient_q_reg[1]_i_2_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  FDRE \coefficient_q_reg[2] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[2]_i_1_n_0 ),
        .Q(coefficient_q[2]),
        .R(1'b0));
  FDRE \coefficient_q_reg[3] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[3]_i_1_n_0 ),
        .Q(coefficient_q[3]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "245760" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "3" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000AAA540),
    .INIT_01(256'h000000000000000000000000000000000000000000000000000000000AA03E50),
    .INIT_02(256'h000000000000000000000000000000000000000000000000000000002A0A5390),
    .INIT_03(256'h000000000000000000000000000000000000000000000000000000002828E4E4),
    .INIT_04(256'h00000000000000000000000000000000000000000000000000000000A0824924),
    .INIT_05(256'h00000000000000000000000000000000000000000000000000000000A208D234),
    .INIT_06(256'h000000000000000000000000000000000000000000000000000000008A223774),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000088888888),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000008222DC8),
    .INIT_09(256'h000000000000000000000000000000000000000000000000000000000228B6D8),
    .INIT_0A(256'h000000000000000000000000000000000000000000000000000000002282DB18),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000020A06C6C),
    .INIT_0C(256'h00000000000000000000000000000000000000000000000000000000280AC1AC),
    .INIT_0D(256'h000000000000000000000000000000000000000000000000000000002A805ABC),
    .INIT_0E(256'h000000000000000000000000000000000000000000000000000000000AAABFFC),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h00000000000000000000000000000000000000000000000000000000002AA540),
    .INIT_11(256'h000000000000000000000000000000000000000000000000000000000AA03E50),
    .INIT_12(256'h000000000000000000000000000000000000000000000000000000000A029390),
    .INIT_13(256'h00000000000000000000000000000000000000000000000000000000082824E4),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000828924),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000002089234),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000002223774),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000008888888),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000008A22DC8),
    .INIT_19(256'h000000000000000000000000000000000000000000000000000000000A28B6D8),
    .INIT_1A(256'h00000000000000000000000000000000000000000000000000000000028A1B18),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000A0AC6C),
    .INIT_1C(256'h00000000000000000000000000000000000000000000000000000000082A05AC),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000002001ABC),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000002AABFFC),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h00000000000000000000000000000000000000000000000000000000000AA940),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000002A83E50),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000002829390),
    .INIT_23(256'h00000000000000000000000000000000000000000000000000000000002824E4),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000A28D24),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000002881234),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000002223774),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000888888),
    .INIT_28(256'h00000000000000000000000000000000000000000000000000000000008221C8),
    .INIT_29(256'h000000000000000000000000000000000000000000000000000000000220B6D8),
    .INIT_2A(256'h00000000000000000000000000000000000000000000000000000000000A2B58),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000A0AC6C),
    .INIT_2C(256'h00000000000000000000000000000000000000000000000000000000002A05AC),
    .INIT_2D(256'h000000000000000000000000000000000000000000000000000000000000AAFC),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000AA8F3C),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000800000),
    .INIT_30(256'h000000000000000000000000000000000000000000000000000000000002A940),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000A80E90),
    .INIT_32(256'h000000000000000000000000000000000000000000000000000000000082A3D0),
    .INIT_33(256'h00000000000000000000000000000000000000000000000000000000000828E4),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000A28D24),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000882274),
    .INIT_36(256'h00000000000000000000000000000000000000000000000000000000002287B4),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000288C88),
    .INIT_38(256'h00000000000000000000000000000000000000000000000000000000008A21C8),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000208618),
    .INIT_3A(256'h00000000000000000000000000000000000000000000000000000000000A2B58),
    .INIT_3B(256'h000000000000000000000000000000000000000000000000000000000000A06C),
    .INIT_3C(256'h00000000000000000000000000000000000000000000000000000000002A05AC),
    .INIT_3D(256'h000000000000000000000000000000000000000000000000000000000000AAFC),
    .INIT_3E(256'h00000000000000000000000000000000000000000000000000000000002A0F3C),
    .INIT_3F(256'h00000000000000000000000000000000000000000000000000000000002A0500),
    .INIT_40(256'h000000000000000000000000000000000000000000000000000000000000AA50),
    .INIT_41(256'h00000000000000000000000000000000000000000000000000000000002A0F90),
    .INIT_42(256'h000000000000000000000000000000000000000000000000000000000000A0E4),
    .INIT_43(256'h00000000000000000000000000000000000000000000000000000000000A29E4),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000208E34),
    .INIT_45(256'h00000000000000000000000000000000000000000000000000000000000A2374),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000288488),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000228D88),
    .INIT_48(256'h00000000000000000000000000000000000000000000000000000000000822D8),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000228718),
    .INIT_4A(256'h000000000000000000000000000000000000000000000000000000000008286C),
    .INIT_4B(256'h000000000000000000000000000000000000000000000000000000000002A16C),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000080ABC),
    .INIT_4D(256'h000000000000000000000000000000000000000000000000000000000002ABFC),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h00000000000000000000000000000000000000000000000000000000000A8100),
    .INIT_50(256'h000000000000000000000000000000000000000000000000000000000000AA50),
    .INIT_51(256'h00000000000000000000000000000000000000000000000000000000000A0390),
    .INIT_52(256'h000000000000000000000000000000000000000000000000000000000000A0E4),
    .INIT_53(256'h00000000000000000000000000000000000000000000000000000000000A29E4),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000008234),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000022374),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000088888),
    .INIT_57(256'h00000000000000000000000000000000000000000000000000000000000229C8),
    .INIT_58(256'h00000000000000000000000000000000000000000000000000000000000822D8),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000028B18),
    .INIT_5A(256'h000000000000000000000000000000000000000000000000000000000008286C),
    .INIT_5B(256'h00000000000000000000000000000000000000000000000000000000000281AC),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000080ABC),
    .INIT_5D(256'h00000000000000000000000000000000000000000000000000000000000AABFC),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h00000000000000000000000000000000000000000000000000000000000AA140),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000002A50),
    .INIT_61(256'h00000000000000000000000000000000000000000000000000000000000A0390),
    .INIT_62(256'h000000000000000000000000000000000000000000000000000000000000A0E4),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000020924),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000008234),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000022374),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000008888),
    .INIT_67(256'h00000000000000000000000000000000000000000000000000000000000221C8),
    .INIT_68(256'h000000000000000000000000000000000000000000000000000000000000A2D8),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000028B18),
    .INIT_6A(256'h000000000000000000000000000000000000000000000000000000000000286C),
    .INIT_6B(256'h00000000000000000000000000000000000000000000000000000000000281AC),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000ABC),
    .INIT_6D(256'h000000000000000000000000000000000000000000000000000000000002ABFC),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h000000000000000000000000000000000000000000000000000000000002A940),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000002A50),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000028390),
    .INIT_72(256'h000000000000000000000000000000000000000000000000000000000000A0E4),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000020924),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000008234),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000022374),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000008888),
    .INIT_77(256'h00000000000000000000000000000000000000000000000000000000000221C8),
    .INIT_78(256'h000000000000000000000000000000000000000000000000000000000000A2D8),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000020B18),
    .INIT_7A(256'h000000000000000000000000000000000000000000000000000000000000286C),
    .INIT_7B(256'h00000000000000000000000000000000000000000000000000000000000281AC),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000ABC),
    .INIT_7D(256'h000000000000000000000000000000000000000000000000000000000002ABFC),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h000000000000000000000000000000000000000000000000000000000000AA50),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(2),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(2),
    .WRITE_WIDTH_B(0)) 
    \coefficient_q_reg[3]_i_2 
       (.ADDRARDADDR({\coefficient_q[14]_i_4_n_0 ,\coefficient_q[14]_i_5_n_0 ,\coefficient_q[14]_i_6_n_0 ,\coefficient_q[14]_i_7_n_0 ,\coefficient_q[14]_i_8_n_0 ,\coefficient_q[14]_i_9_n_0 ,\coefficient_q[14]_i_10_n_0 ,\coefficient_q[14]_i_11_n_0 ,\coefficient_q[14]_i_12_n_0 ,\coefficient_q[14]_i_13_n_0 ,\coefficient_q[14]_i_14_n_0 ,\coefficient_q[14]_i_15_n_0 ,\coefficient_q[14]_i_16_n_0 ,\coefficient_q[14]_i_17_n_0 ,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_coefficient_q_reg[3]_i_2_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_coefficient_q_reg[3]_i_2_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_coefficient_q_reg[3]_i_2_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_coefficient_q_reg[3]_i_2_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_coefficient_q_reg[3]_i_2_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_coefficient_q_reg[3]_i_2_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_coefficient_q_reg[3]_i_2_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_coefficient_q_reg[3]_i_2_DOUTADOUT_UNCONNECTED [31:2],\coefficient_q_reg[3]_i_2_n_98 ,\coefficient_q_reg[3]_i_2_n_99 }),
        .DOUTBDOUT(\NLW_coefficient_q_reg[3]_i_2_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP(\NLW_coefficient_q_reg[3]_i_2_DOUTPADOUTP_UNCONNECTED [3:0]),
        .DOUTPBDOUTP(\NLW_coefficient_q_reg[3]_i_2_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_coefficient_q_reg[3]_i_2_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(\coefficient_q[14]_i_3_n_0 ),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_coefficient_q_reg[3]_i_2_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_coefficient_q_reg[3]_i_2_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  FDRE \coefficient_q_reg[4] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[4]_i_1_n_0 ),
        .Q(coefficient_q[4]),
        .R(1'b0));
  FDRE \coefficient_q_reg[5] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[5]_i_1_n_0 ),
        .Q(coefficient_q[5]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "245760" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "5" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000AAAAAAAAAAAA555555000000),
    .INIT_01(256'h000000000000000000000000000000000000AAAAAAAA000000FFFFAAA5554000),
    .INIT_02(256'h00000000000000000000000000000000002AAAAA00000AAAA555003FEAA55400),
    .INIT_03(256'h0000000000000000000000000000000000AAAA0000AAAA000FFAA5503FEA5500),
    .INIT_04(256'h0000000000000000000000000000000002AAA000AAA0002A9540FEA500FEA540),
    .INIT_05(256'h0000000000000000000000000000000002AA002AA800AA803FA540FA540FA940),
    .INIT_06(256'h0000000000000000000000000000000002A802AA00AA802A943FA50FA543E940),
    .INIT_07(256'h0000000000000000000000000000000002A00AA00AA00AA03E943E94FA50FA50),
    .INIT_08(256'h0000000000000000000000000000000000802A00A802A00AA0FA43E94F943A50),
    .INIT_09(256'h000000000000000000000000000000000080A80A802A02A02A43A53E53E53E50),
    .INIT_0A(256'h000000000000000000000000000000000002A02A02A0280A83E53E4394F90E90),
    .INIT_0B(256'h00000000000000000000000000000000000280A82A0A80A0290E53A4E93E4F90),
    .INIT_0C(256'h00000000000000000000000000000000000A8280A0280A028390E4393A4E5390),
    .INIT_0D(256'h00000000000000000000000000000000000A0A0282A0A0A829393E4E4E539390),
    .INIT_0E(256'h0000000000000000000000000000000000080A0A0A0A0A828293939393939390),
    .INIT_0F(256'h00000000000000000000000000000000000028282828282828E4E4E4E4E4E4E4),
    .INIT_10(256'h000000000000000000000000000000000000A0A0A0828282824E49393924E4E4),
    .INIT_11(256'h000000000000000000000000000000000000A282820A082820D3938E493924E4),
    .INIT_12(256'h000000000000000000000000000000000000828A0828A0828A3924E39E4D38E4),
    .INIT_13(256'h0000000000000000000000000000000000008A2820828A28209E4934E38E79E4),
    .INIT_14(256'h0000000000000000000000000000000000000820820820828A24924934924924),
    .INIT_15(256'h00000000000000000000000000000000000028A288208208A24D249278E34D24),
    .INIT_16(256'h000000000000000000000000000000000000208A288208A208E349278D278D24),
    .INIT_17(256'h00000000000000000000000000000000000002882288A208A238D278DE349E34),
    .INIT_18(256'h00000000000000000000000000000000000002288A228822089E378D2378DE34),
    .INIT_19(256'h0000000000000000000000000000000000000A2208822288A23789D27789D234),
    .INIT_1A(256'h00000000000000000000000000000000000000A222888A22088DD237889D2274),
    .INIT_1B(256'h0000000000000000000000000000000000000088A2220888822277889DD22374),
    .INIT_1C(256'h0000000000000000000000000000000000000288888A222220B889DDEE227774),
    .INIT_1D(256'h000000000000000000000000000000000000002228888888882DE22226777774),
    .INIT_1E(256'h0000000000000000000000000000000000000022222222222227777777777774),
    .INIT_1F(256'h0000000000000000000000000000000000000088888888888888888888888888),
    .INIT_20(256'h00000000000000000000000000000000000000088888A222222222DDDDD88888),
    .INIT_21(256'h000000000000000000000000000000000000000222222288888B777221DDC888),
    .INIT_22(256'h0000000000000000000000000000000000000022228888A2222DD8877621DC88),
    .INIT_23(256'h00000000000000000000000000000000000000008882222888A221DC87621D88),
    .INIT_24(256'h0000000000000000000000000000000000000008822288822288B721D8762DC8),
    .INIT_25(256'h000000000000000000000000000000000000000A2288A2288821D8762C8761C8),
    .INIT_26(256'h00000000000000000000000000000000000000022882288A208B61CB61CB61C8),
    .INIT_27(256'h00000000000000000000000000000000000000008A208A208A28B61CB6D872D8),
    .INIT_28(256'h0000000000000000000000000000000000000000A208208A2882D861CB2CB6D8),
    .INIT_29(256'h000000000000000000000000000000000000000220820820820B61861B61B6D8),
    .INIT_2A(256'h00000000000000000000000000000000000000000820A28A28A286DB6DB1C618),
    .INIT_2B(256'h0000000000000000000000000000000000000000820A28A0828A1B6CB1B6C718),
    .INIT_2C(256'h0000000000000000000000000000000000000000A082820A282861B1C6C61B18),
    .INIT_2D(256'h00000000000000000000000000000000000000002828A0A0A282C6C6DB1B1B18),
    .INIT_2E(256'h00000000000000000000000000000000000000000A0A0A0A0A081B1B181B2B58),
    .INIT_2F(256'h000000000000000000000000000000000000000002A0A0A0A0A0BC6C6C6C6C6C),
    .INIT_30(256'h00000000000000000000000000000000000000002828280A0A0AC6C1B1B06C6C),
    .INIT_31(256'h00000000000000000000000000000000000000000A0A8280A0A81B1AC6B1BC6C),
    .INIT_32(256'h000000000000000000000000000000000000000002A0A82A0A82BC6F1BC5B06C),
    .INIT_33(256'h000000000000000000000000000000000000000000280A80A82A06B06F16F16C),
    .INIT_34(256'h00000000000000000000000000000000000000000A02A02A02A01BC5BC1AC1AC),
    .INIT_35(256'h000000000000000000000000000000000000000002A02A00A80ABC5AC16B05AC),
    .INIT_36(256'h0000000000000000000000000000000000000000002A00AA02A805AF16AF15AC),
    .INIT_37(256'h00000000000000000000000000000000000000000002AA00AA00ABF05AFC16BC),
    .INIT_38(256'h000000000000000000000000000000000000000002A002AA002ABC15AFC05ABC),
    .INIT_39(256'h000000000000000000000000000000000000000000AAA000AAA0056AFC056AFC),
    .INIT_3A(256'h000000000000000000000000000000000000000000002AAA0002AAFF0155AAFC),
    .INIT_3B(256'h000000000000000000000000000000000000000000A80000AAAA8C0055AAAFFC),
    .INIT_3C(256'h000000000000000000000000000000000000000000AAAAAA00000555AAAAFFFC),
    .INIT_3D(256'h000000000000000000000000000000000000000000000000AAAAAAAAFFFFFFFC),
    .INIT_3E(256'h0000000000000000000000000000000000000000002AAAAA00000FFF003F0F3C),
    .INIT_3F(256'h0000000000000000000000000000000000000000002AAAAA0000055500000000),
    .INIT_40(256'h000000000000000000000000000000000000000000000000AAAAAAAA55550000),
    .INIT_41(256'h0000000000000000000000000000000000000000002AAAAA00000FFFAA955000),
    .INIT_42(256'h000000000000000000000000000000000000000000080000AAAA8000FFAA5500),
    .INIT_43(256'h000000000000000000000000000000000000000000002AAA0002AA5503FA9500),
    .INIT_44(256'h0000000000000000000000000000000000000000000AA000AAA003EA543FA540),
    .INIT_45(256'h0000000000000000000000000000000000000000000002AA002AA03FA54FE940),
    .INIT_46(256'h00000000000000000000000000000000000000000002AA00AA00A950FA40FA50),
    .INIT_47(256'h0000000000000000000000000000000000000000000200AA02A803A53E94FA50),
    .INIT_48(256'h000000000000000000000000000000000000000000002A00A80AA0FA43E53E50),
    .INIT_49(256'h00000000000000000000000000000000000000000002A02A02A0294F94E90E90),
    .INIT_4A(256'h000000000000000000000000000000000000000000000A80A82A0290E53A4F90),
    .INIT_4B(256'h00000000000000000000000000000000000000000000A82A0A82A0E5394E4390),
    .INIT_4C(256'h000000000000000000000000000000000000000000008280A0A82A3A4E5F9390),
    .INIT_4D(256'h00000000000000000000000000000000000000000000280A0A0A824393939390),
    .INIT_4E(256'h00000000000000000000000000000000000000000000A0A0A0A0A0E4E4E4E4E4),
    .INIT_4F(256'h000000000000000000000000000000000000000000000A0A0A08283938E4E4E4),
    .INIT_50(256'h00000000000000000000000000000000000000000000A0A0A282824E7939E4E4),
    .INIT_51(256'h00000000000000000000000000000000000000000000020A2828A0934E4938E4),
    .INIT_52(256'h0000000000000000000000000000000000000000000028A0828A08E4938E39E4),
    .INIT_53(256'h00000000000000000000000000000000000000000000228A28A28279E79E79E4),
    .INIT_54(256'h0000000000000000000000000000000000000000000008208208208E38E34D24),
    .INIT_55(256'h00000000000000000000000000000000000000000000208A288208E349278D24),
    .INIT_56(256'h000000000000000000000000000000000000000000000A208A2882349E349E34),
    .INIT_57(256'h00000000000000000000000000000000000000000000088A208A2289E378DE34),
    .INIT_58(256'h0000000000000000000000000000000000000000000002288822089E2789D234),
    .INIT_59(256'h00000000000000000000000000000000000000000000088222888223789DE274),
    .INIT_5A(256'h00000000000000000000000000000000000000000000022888A222348DDE2374),
    .INIT_5B(256'h0000000000000000000000000000000000000000000008A22220888DDE223774),
    .INIT_5C(256'h0000000000000000000000000000000000000000000002888888821222337774),
    .INIT_5D(256'h0000000000000000000000000000000000000000000002222222223777777774),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000888888888888888888),
    .INIT_5F(256'h0000000000000000000000000000000000000000000002222222289DDDC88888),
    .INIT_60(256'h000000000000000000000000000000000000000000000088882222222DDDC888),
    .INIT_61(256'h000000000000000000000000000000000000000000000222208888B7622DDC88),
    .INIT_62(256'h00000000000000000000000000000000000000000000008882222888B762DD88),
    .INIT_63(256'h0000000000000000000000000000000000000000000000220888222D88762DC8),
    .INIT_64(256'h000000000000000000000000000000000000000000000088A2208822DC8721C8),
    .INIT_65(256'h0000000000000000000000000000000000000000000000220882288721CB61C8),
    .INIT_66(256'h000000000000000000000000000000000000000000000008A208A20872D872D8),
    .INIT_67(256'h0000000000000000000000000000000000000000000000A20822882D872CB6D8),
    .INIT_68(256'h000000000000000000000000000000000000000000000008A28A2882DB61B6D8),
    .INIT_69(256'h0000000000000000000000000000000000000000000000028A28A28B1C718618),
    .INIT_6A(256'h00000000000000000000000000000000000000000000002820820A2C61B6C718),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000028A0828A1B2C6DB18),
    .INIT_6C(256'h00000000000000000000000000000000000000000000002820A08286C61B1B18),
    .INIT_6D(256'h000000000000000000000000000000000000000000000002820A0A0B1B1B1B18),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000282828282C6C6C6C6C),
    .INIT_6F(256'h000000000000000000000000000000000000000000000002828282A1B1BC6C6C),
    .INIT_70(256'h000000000000000000000000000000000000000000000008282A0A0AC5B1AC6C),
    .INIT_71(256'h00000000000000000000000000000000000000000000000282A0A82B16C5B06C),
    .INIT_72(256'h0000000000000000000000000000000000000000000000002A0A80A05B06B16C),
    .INIT_73(256'h00000000000000000000000000000000000000000000000A80A80A81AC1AC1AC),
    .INIT_74(256'h0000000000000000000000000000000000000000000000002A80A80AF06BC5AC),
    .INIT_75(256'h00000000000000000000000000000000000000000000000AA02A80ABC5AF05AC),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000AA00AA016BC16BC),
    .INIT_77(256'h000000000000000000000000000000000000000000000002A002A8016BC05ABC),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000AAA002ABF055ABC),
    .INIT_79(256'h000000000000000000000000000000000000000000000002A8002AABC055AAFC),
    .INIT_7A(256'h00000000000000000000000000000000000000000000000000AAAA00055AABFC),
    .INIT_7B(256'h000000000000000000000000000000000000000000000002AA8000015AAABFFC),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000AAAAAAFFFFFC),
    .INIT_7D(256'h000000000000000000000000000000000000000000000002AAAAAAABFFFFFFFC),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h000000000000000000000000000000000000000000000000AAAAAAAA55550000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(2),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(2),
    .WRITE_WIDTH_B(0)) 
    \coefficient_q_reg[5]_i_2 
       (.ADDRARDADDR({\coefficient_q[14]_i_4_n_0 ,\coefficient_q[14]_i_5_n_0 ,\coefficient_q[14]_i_6_n_0 ,\coefficient_q[14]_i_7_n_0 ,\coefficient_q[14]_i_8_n_0 ,\coefficient_q[14]_i_9_n_0 ,\coefficient_q[14]_i_10_n_0 ,\coefficient_q[14]_i_11_n_0 ,\coefficient_q[14]_i_12_n_0 ,\coefficient_q[14]_i_13_n_0 ,\coefficient_q[14]_i_14_n_0 ,\coefficient_q[14]_i_15_n_0 ,\coefficient_q[14]_i_16_n_0 ,\coefficient_q[14]_i_17_n_0 ,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_coefficient_q_reg[5]_i_2_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_coefficient_q_reg[5]_i_2_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_coefficient_q_reg[5]_i_2_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_coefficient_q_reg[5]_i_2_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_coefficient_q_reg[5]_i_2_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_coefficient_q_reg[5]_i_2_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_coefficient_q_reg[5]_i_2_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_coefficient_q_reg[5]_i_2_DOUTADOUT_UNCONNECTED [31:2],\coefficient_q_reg[5]_i_2_n_98 ,\coefficient_q_reg[5]_i_2_n_99 }),
        .DOUTBDOUT(\NLW_coefficient_q_reg[5]_i_2_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP(\NLW_coefficient_q_reg[5]_i_2_DOUTPADOUTP_UNCONNECTED [3:0]),
        .DOUTPBDOUTP(\NLW_coefficient_q_reg[5]_i_2_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_coefficient_q_reg[5]_i_2_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(\coefficient_q[14]_i_3_n_0 ),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_coefficient_q_reg[5]_i_2_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_coefficient_q_reg[5]_i_2_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  FDRE \coefficient_q_reg[6] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[6]_i_1_n_0 ),
        .Q(coefficient_q[6]),
        .R(1'b0));
  FDRE \coefficient_q_reg[7] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[7]_i_1_n_0 ),
        .Q(coefficient_q[7]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "245760" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "7" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h2222222222222222DDDDDDDDDDDDDDDDDDDDDDDD888888888888888888888888),
    .INIT_01(256'h888888887777777777777777222222222222DDDDDDDDDDDDDD88888888888888),
    .INIT_02(256'h222221DDDDDDDDDD8888888888B777777762222222222DDDDDDDDDC888888888),
    .INIT_03(256'h88887777777722222222DDDDDDDD888888777777772222222DDDDDDDC8888888),
    .INIT_04(256'h2221DDDDDD8888887777776222222DDDDC888888777777622222DDDDDD888888),
    .INIT_05(256'h88877777222221DDDDD888887777762221DDDDC888887777622222DDDDD88888),
    .INIT_06(256'h222DDDD8888B777722221DDDD8888B77762221DDDD8888B77762222DDDDC8888),
    .INIT_07(256'h888B772222DDDD888877772222DDDD888B7772222DDDD888B7776222DDDD8888),
    .INIT_08(256'h2222DC8887776222DDDC8887776222DDDD88B7772221DDD8887776222DDDC888),
    .INIT_09(256'h888A3222DDDC88B776222DDD8887776221DD8887776221DDC88B776221DDC888),
    .INIT_0A(256'h2228888B77622DDD888777222DDC88B77621DDC88B77622DDC88B77622DDD888),
    .INIT_0B(256'h8882222DDC88777221DD88B77622DDC88B7622DDC88777221DD88B77221DD888),
    .INIT_0C(256'h220888B7722DDC8877622DDC8877622DD8877622DDC8877621DD88B7622DDC88),
    .INIT_0D(256'h88A222DD88B7622DDC8B7722DDC8B7722DD8877621DD8877621DC8877221DC88),
    .INIT_0E(256'h220888B622DD887722DDC8B7621DD887722DD887722DD88B7621DC8B7621DC88),
    .INIT_0F(256'h8822228887722DD887722DD887722DD887721DC8B7621DC8B722DD887722DD88),
    .INIT_10(256'h228888221DC8B762DD887621DC8B722DD88722DD887621DC8B722DC8B762DD88),
    .INIT_11(256'h882220887721DC87722DC8B722DC8B722DC87621DC87721DC87621D887621D88),
    .INIT_12(256'h22888A22DC87721D88762DD8B722DC87721D8B722DC87721D8B762DC87721D88),
    .INIT_13(256'h88222888321D8B762DC87621D8B721D88762D8B762DC87621D87721D8B721D88),
    .INIT_14(256'h2288822288762DC8762DC8762DC8762DD8B72DC8762DC8762DC8762DC8762DC8),
    .INIT_15(256'h8A22088A21D8B721D8B62DC8762DC8761D8B62DC8762DC8721D8B721C8762DC8),
    .INIT_16(256'h2088A2288B62DCB721D8B62DC8721D8B62DCB72DC8762D8B72DC8761D8B62DC8),
    .INIT_17(256'h8A228882208B72DC8721D8761D8B62DCB721CB721C8721D8761D8B62D8B72DC8),
    .INIT_18(256'h20882208822DCB72DCB72DCB721C8721C8721CB72DCB721C872DCB721CB72DC8),
    .INIT_19(256'h8A2288A228B72DCB62D8B62D8B61D8761D876DCB72DCB62D8B61D8761C8721C8),
    .INIT_1A(256'h20882288A22CB72D8B61D8721CB72D8B62D876DCB62D8761D872DCB62D8761C8),
    .INIT_1B(256'h8A20882288A2DCB61D872DCB62D8721CB62D872D8B61D872DCB61C872D8B61C8),
    .INIT_1C(256'h208A2088228B72D8721CB61D872D8B61CB62DB72D8721CB61DB72D872DCB61C8),
    .INIT_1D(256'h8A208A208822CB61CB72D872D8721CB61CB62DB61D872D872DC721CB61CB61C8),
    .INIT_1E(256'h208A208A208A2D872D872DCB61CB61CB61CB61CB61CB61CB61CB61CB61CB61C8),
    .INIT_1F(256'h822882288228B61CB61CB61CB61CB61CB61CB6D872D872D872D872D872D872D8),
    .INIT_20(256'h2882288228822872D872D872DB61CB61CB61CB6D872DB61CB61CB6D872D872D8),
    .INIT_21(256'h82288228A208A2CB61CB61872D871CB61CB6D871CB61CB2D872CB61CB6D872D8),
    .INIT_22(256'h288228A208228B6D872DB61CB2D871CB61C72DB61C72D861CB6D872CB61C72D8),
    .INIT_23(256'h8228A208228A20861CB2D861CB6D871CB6D871CB2D861CB2D861CB2D861CB2D8),
    .INIT_24(256'h288208A28A20821C72CB61871CB6D861CB2DB61871CB2D861C72CB61871CB2D8),
    .INIT_25(256'h8228A288208228B1CB2DB61871CB2DB61C72CB6CB6D861C72DB6D861C72CB6D8),
    .INIT_26(256'h28A208208228A28B2DB6D861C71CB2DB6D861C71C72CB2DB61861C71CB2CB6D8),
    .INIT_27(256'h8208228A28A28A2CB6DB61861C71C72CB2DB6DB6DB61861C71C71CB2CB2DB6D8),
    .INIT_28(256'h28A28A2882082082DB6D861861861C71C71CB2CB1CB2CB2CB2DB2DB6DB6DB6D8),
    .INIT_29(256'h820820820820820B61861861861861861861861B61861861861B61861B61B6D8),
    .INIT_2A(256'h28A28A28A28A28A286186186DB6DB6DB6DB6DB6DB2CB1C71C71C718618618618),
    .INIT_2B(256'h820820A28A28A28A1861861B6DB6DB2CB2C71C71861B6DB6DB2CB1C71C618618),
    .INIT_2C(256'h28A2820820828A28B186186DB6CB2C71C71861B6CB2C71C6186DB6CB2C71C618),
    .INIT_2D(256'h820A28A2820820A2871861B6DB2C71C61B6DB2C7186DB6CB1C7186DB2CB1C618),
    .INIT_2E(256'h28A0820A28A082082C7186DB2CB1C61B6CB1C6186CB1C61B6CB2C61B6DB1C618),
    .INIT_2F(256'h828A2820828A282082C71B6CB1C61B6CB1C61B6CB1B6CB1C61B6C7186DB2C718),
    .INIT_30(256'h2820828A0820A2820B1C61B6C7186CB1C61B2C71B2C7186CB1C6DB2C61B6C718),
    .INIT_31(256'h828A0828A2820A2820B1C6DB1C6DB2C61B2C71B6C61B2C71B6C71B6C71B6C718),
    .INIT_32(256'h2820A2820A2820A282C71B6C71B6C71B6C71B6C71B1C6DB1C6DB186CB186CB18),
    .INIT_33(256'h828A0A2820A2820A082C61B2C6DB1C6CB1B6C71B2C6DB186C71B6C61B1C6CB18),
    .INIT_34(256'h2828A082820A2828A0B1C6CB1B6C61B1C6CB1B6C6CB1B6C61B1C6C71B2C6DB18),
    .INIT_35(256'h82820A082820A2828A0B1B6C6DB186C61B186C71B1B6C61B186C6DB186C61B18),
    .INIT_36(256'h2828A0A282820A08282C61B186C6DB1B6C6DB1B2C6C61B1B6C6DB1B1C6C61B18),
    .INIT_37(256'h82828A0A282820A0A282C6C71B1B6C6CB1B1C6C6DB1B1B6C6CB1B1B6C6C71B18),
    .INIT_38(256'h282820A0A082828A0A0B1B6C6C61B1B1C6C6CB1B1B1C6C6CB1B1B2C6C6DB1B18),
    .INIT_39(256'h8282820A0A0A282828A071B1B1C6C6C61B1B1B6C6C6C61B1B1B6C6C6C71B1B18),
    .INIT_3A(256'h28282828A0A0A0828282C6C6CB1B1B1B6C6C6C61B1B1B1B1C6C6C6C61B1B1B18),
    .INIT_3B(256'h82828282820A0A0A0A281B1C6C6C6C6CB1B1B1B1B6B2C6C6C6C6D71B1B1B1B18),
    .INIT_3C(256'h28282828282820A0A0A0B1B1B1B1B1B1C6C6C6C6C6C6C6C61B1B1B1B1B1B1B18),
    .INIT_3D(256'h8282828282828282828286C6C6C6C6C61B1B1B1B1B1B1B1B1B1B1B1B1B1B1B18),
    .INIT_3E(256'h282828282828282828282B1B1B1B1B1B6C6C6C6C6C5B1B1B6C6C6B1B6C5B6B58),
    .INIT_3F(256'hA0A0A0A0A0A0A0A0A0A0A1B1B1B1B1B16C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C),
    .INIT_40(256'h0A0A0A0A0A0A0A0A0A0A0AC6C6C6C6C6B1B1B1B1B1B1B1B16C6C6C6C6C6C6C6C),
    .INIT_41(256'hA0A0A0A0A0A0A82828282B1B1B1B1B1BC6C6C6C6C6F1B1B1B1B1BC6C6C6C6C6C),
    .INIT_42(256'h0A0A0A0A0A82828282A0A0BC6C6C6C6C1B1B1B1B16C6C6C6B1B1B1B16C6C6C6C),
    .INIT_43(256'hA0A0A0A02828280A0A0A0AC6C1B1B1B16C6C6C6B1B1B06C6C6C5B1B1B06C6C6C),
    .INIT_44(256'h0A0A0A828282A0A0A028281B1BC6C6C6B1B1B16C6C6B1B1BC6C6C5B1B1AC6C6C),
    .INIT_45(256'hA0A0A828280A0A028282A0AC6C6B1B1BC6C6C1B1B16C6F1B1B06C6F1B1BC6C6C),
    .INIT_46(256'h0A0A0282A0A0A8282A0A0A85B1B16C6C1B1BC6C6F1B06C6C1B1BC6C6B1B16C6C),
    .INIT_47(256'hA0A0282A0A0A8280A0A8280B06C6F1B16C6F1B1AC6C1B16C6F1B1AC6F1B16C6C),
    .INIT_48(256'h0A0A8280A0A82A0A0282A0AC6F1B06C6B1B06C5B1BC6F1B16C6B1BC6C5B1AC6C),
    .INIT_49(256'hA0A0280A0A82A0A0280A0A81B16C6B1BC6C1B16C6B1AC6F1B06C5B16C6B1BC6C),
    .INIT_4A(256'h0A0282A0A82A0A8280A0280AC6F1BC6C1B16C5B1AC6B16C6B1AC6F1BC6F1BC6C),
    .INIT_4B(256'hA0A82A0A82A0A82A0A82A0A85B16C5B16C5B16C5B16C1B06C1B06C1B06C1B06C),
    .INIT_4C(256'h0A0280A02A0A82A0A82A0A82BC6F1AC6B1AC5B16C5B16F1BC6B1AC5B16C1B06C),
    .INIT_4D(256'hA0A80A0280A82A0A82A0280AC5B06C1BC6B1AC5B16C1AC6B16C1B06F1AC5B06C),
    .INIT_4E(256'h0A02A0A80A02A0A80A02A0A81BC6B16C1BC6B16C1BC6B16C1BC6B16C1BC6B16C),
    .INIT_4F(256'hA0280A82A0280A80A02A0A80AC1BC6B16C1BC6B06F1AC1BC6B16F1AC5BC6B16C),
    .INIT_50(256'h0A82A02A0A80A82A02A0280AB1AC5BC6B16F1AC5BC6BC6B16F1AC5BC5B06B16C),
    .INIT_51(256'hA02A0A80A80A02A02A0280A806C1AC5BC5B06B16F1AC1AC1AC5BC6B06B16F16C),
    .INIT_52(256'h0A80A82A02A02A02A0280A80AF16F1AC1AC5BC5BC6B05BC6B06B16B16F16F16C),
    .INIT_53(256'hA02A02A02A02A02A0A80A80A816F16F16F16F16F1AC1AF16F16F1AF16F16F16C),
    .INIT_54(256'h0A80A80A80A80A80A80A80A80AB06B06B06B06B06B06BC5BC5BC5BC1AC1AC1AC),
    .INIT_55(256'hA02A02A00A80A80A80A80A802B06BC5BC5BC1AC1AC1AF16B06B06BC5BC5AC1AC),
    .INIT_56(256'h0A80AA02A02A02A80A80A802A05BC5AC1AF16F16B06BC1AC16F16F06BC5BC1AC),
    .INIT_57(256'hA02A80A80AA02A02A80A80AA02BC1AF16F06BC5BC1AF16BC5BC1AF16B05BC1AC),
    .INIT_58(256'h0AA02A00A80AA02A00A80AA02AC1AF16BC5AC16F06BC5AF16B05BC16F06BC5AC),
    .INIT_59(256'hA00A802A02A80AA02A80A802A016F06BC1AF16BC5AC16BC5AF16B05AF16BC5AC),
    .INIT_5A(256'h0AA02A80AA02A80AA00A802A00AF05BC16F05BC16B05AF06BC1AF05BC16B05AC),
    .INIT_5B(256'hA00AA02A80AA00A802A80AA02AB05BC16BC5AF06BC16FC1AF05BC16BC1AF05AC),
    .INIT_5C(256'h0AA00AA02A802A80AA00A802A805BC16BC16F05AF06BC06BC16BC5AF05AF05AC),
    .INIT_5D(256'hA00AA00AA00AA02A802A802A80ABC16BC16BC16F05AF05AF05AF05AF05AF05AC),
    .INIT_5E(256'h0AA00AA00AA00AA00AA00AA00AAC16BC16BC16BC16BC16BC16BC16BC16BC16BC),
    .INIT_5F(256'hA802A802A802A802A802AA00AA016BC16BC16BC16BF05AF05AF056BC16BC16BC),
    .INIT_60(256'h02A802A800AA00AA00AA802A802ABC16BC16AF05AF05AFC16BF05AF056BC16BC),
    .INIT_61(256'hA802A800AA002A802AA00AA002AB016BC16AF05AFC16BF05AFC16BF05AFC16BC),
    .INIT_62(256'h02A800AA002A800AA802AA00AA805ABC16AF05ABC15AF016BF05ABC15AF016BC),
    .INIT_63(256'hA800AA002AA00AA800AA002AA002AF016AF056BC05AFC15AFC16AF016BF056BC),
    .INIT_64(256'h02AA002AA00AA800AA800AA800AAF056BF056BC05ABC056BF05ABC056BC05ABC),
    .INIT_65(256'hA800AA800AA800AAA002AA002AA005ABC05ABC056BF056AF016AFC15AFC05ABC),
    .INIT_66(256'h02AA000AA800AAA002AA002AA800AAFC15ABC056BF056AFC05ABF056AFC15ABC),
    .INIT_67(256'hA8002AA000AA8002AA000AA8002ABF016AFC05ABF016AFF056AFC156BF015ABC),
    .INIT_68(256'h02AA8002AA800AAA000AAA000AA80056BF015ABF015ABC015ABF016ABF055ABC),
    .INIT_69(256'hAA000AAA000AAA000AAA000AAA0006AFF015ABF015ABF0156AFC056AFC056AFC),
    .INIT_6A(256'h00AAA000AAA8002AA8000AAA000AABF0056AFC056ABF0156AFC055ABF0056AFC),
    .INIT_6B(256'hAA0002AA8000AAA8002AAA0002AA8C055ABF0056AFF015AABF0156AFF0156AFC),
    .INIT_6C(256'h00AAA8000AAA8000AAA8000AAA80015AAFC015AAFC015AABF0056ABFC055AAFC),
    .INIT_6D(256'hAA0000AAA80002AAA0000AAA80002AAFF0056ABFC015AAFFC055AAFF0055AAFC),
    .INIT_6E(256'h00AAAA0000AAAA0000AAAA0000AAABF0055AAFF0055AAFFC0156ABFC0156ABFC),
    .INIT_6F(256'hAA80002AAAA0000AAAA80002AAAA00055AAFFC0156ABFF00156ABFF00556ABFC),
    .INIT_70(256'h002AAAA00002AAAA00002AAAA000025AAFFC0155AAFFC01156AAFF00155AABFC),
    .INIT_71(256'hAA800002AAAA800002AAAA00000AAAAFF00155AABFF001556AAFFC00556AAFFC),
    .INIT_72(256'h000AAAAA000002AAAAA00000AAAAA8C00155AABFFC00556AAAFFC00555AAAFFC),
    .INIT_73(256'hAAA000000AAAAA8000002AAAAA00001556AABFF000555AAABFFC001556AABFFC),
    .INIT_74(256'h0002AAAAAA000000AAAAAA8000000AAAABFFF000555AAABFFFC001555AAABFFC),
    .INIT_75(256'hAAAA0000000AAAAAAA0000000AAAAABFFF0001555AAABFFFF00015556AAAFFFC),
    .INIT_76(256'h0000AAAAAAAA00000000AAAAAAAA0000005555AAAAFFFF000005555AAAABFFFC),
    .INIT_77(256'hAAAAA000000000AAAAAAAAA000000005556AAAAFFFFC0000055556AAAABFFFFC),
    .INIT_78(256'h000002AAAAAAAAAA00000000002AAAAAAABFFFFF000005555555AAAAAAFFFFFC),
    .INIT_79(256'hAAAAAA80000000000002AAAAAAAAAAAFFFF000000155555556AAAAAABFFFFFFC),
    .INIT_7A(256'h00000000AAAAAAAAAAAAAAAA00000000000055555555AAAAAAAAAAFFFFFFFFFC),
    .INIT_7B(256'hAAAAAAAAAAA000000000000000000001555556AAAAAAAAAAAABFFFFFFFFFFFFC),
    .INIT_7C(256'h0000000000000000AAAAAAAAAAAAAAAAAAAAAAAAFFFFFFFFFFFFFFFFFFFFFFFC),
    .INIT_7D(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'hAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA55555555555555550000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(2),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(2),
    .WRITE_WIDTH_B(0)) 
    \coefficient_q_reg[7]_i_2 
       (.ADDRARDADDR({\coefficient_q[14]_i_4_n_0 ,\coefficient_q[14]_i_5_n_0 ,\coefficient_q[14]_i_6_n_0 ,\coefficient_q[14]_i_7_n_0 ,\coefficient_q[14]_i_8_n_0 ,\coefficient_q[14]_i_9_n_0 ,\coefficient_q[14]_i_10_n_0 ,\coefficient_q[14]_i_11_n_0 ,\coefficient_q[14]_i_12_n_0 ,\coefficient_q[14]_i_13_n_0 ,\coefficient_q[14]_i_14_n_0 ,\coefficient_q[14]_i_15_n_0 ,\coefficient_q[14]_i_16_n_0 ,\coefficient_q[14]_i_17_n_0 ,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_coefficient_q_reg[7]_i_2_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_coefficient_q_reg[7]_i_2_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_coefficient_q_reg[7]_i_2_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_coefficient_q_reg[7]_i_2_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_coefficient_q_reg[7]_i_2_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_coefficient_q_reg[7]_i_2_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_coefficient_q_reg[7]_i_2_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_coefficient_q_reg[7]_i_2_DOUTADOUT_UNCONNECTED [31:2],\coefficient_q_reg[7]_i_2_n_98 ,\coefficient_q_reg[7]_i_2_n_99 }),
        .DOUTBDOUT(\NLW_coefficient_q_reg[7]_i_2_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP(\NLW_coefficient_q_reg[7]_i_2_DOUTPADOUTP_UNCONNECTED [3:0]),
        .DOUTPBDOUTP(\NLW_coefficient_q_reg[7]_i_2_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_coefficient_q_reg[7]_i_2_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(\coefficient_q[14]_i_3_n_0 ),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_coefficient_q_reg[7]_i_2_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_coefficient_q_reg[7]_i_2_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  FDRE \coefficient_q_reg[8] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[8]_i_1_n_0 ),
        .Q(coefficient_q[8]),
        .R(1'b0));
  FDRE \coefficient_q_reg[9] 
       (.C(clk),
        .CE(rom_sign),
        .D(\coefficient_q[9]_i_1_n_0 ),
        .Q(coefficient_q[9]),
        .R(1'b0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d2" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "PERFORMANCE" *) 
  (* RTL_RAM_BITS = "245760" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "16383" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "9" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("INDEPENDENT"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h3E943E943E943E94FA50FA50FA50FA50FA50FA50FA50FA50FA50FA50FA50FA50),
    .INIT_01(256'h0FA50FA53E943E943E943E943E943E943E94FA50FA50FA50FA50FA50FA50FA50),
    .INIT_02(256'h43E943A50FA50FA50FA50FA50F943E943E943E943E943A50FA50FA50FA50FA50),
    .INIT_03(256'h50FA43E943E943E943E90FA50FA50FA50F943E943E943E943A50FA50FA50FA50),
    .INIT_04(256'h943E50FA50FA50FA43E943E943E94FA50FA50FA53E943E943E94FA50FA50FA50),
    .INIT_05(256'hA50E943E943E94FA50FA50FA43E943E943A50FA50FA53E943E943E50FA50FA50),
    .INIT_06(256'hE94FA50FA50E943E943E90FA50FA53E943E943A50FA50F943E943E90FA50FA50),
    .INIT_07(256'hFA53E943E90FA50FA53E943E94FA50FA53E943E94FA50FA53E943E94FA50FA50),
    .INIT_08(256'h3E94FA50F943E943A50FA50E943E94FA50FA43E943E90FA50F943E943A50FA50),
    .INIT_09(256'h0FA43E94FA50FA43E943E50FA50E943E94FA50F943E943A50FA43E943E50FA50),
    .INIT_0A(256'h43E50FA43E943A50FA53E943E50FA53E943E50FA53E943E50FA53E943E50FA50),
    .INIT_0B(256'h50F943E50FA53E943E50FA43E943A50FA43E94FA50F943E94FA50E943E90FA50),
    .INIT_0C(256'h943A50E943E50FA53E943A50FA43E94FA50E943E50FA53E943A50F943E90FA50),
    .INIT_0D(256'hA53E94FA50E943E50FA43E94FA50E943E50FA43E94FA50E943E50FA43E94FA50),
    .INIT_0E(256'hE94FA53E94FA50E943A50F943E90FA53E94FA50E943A50F943E90FA43E94FA50),
    .INIT_0F(256'hFA43E90FA43E90FA53E94FA50E943A50F943E50F943E90FA43E90FA53E94FA50),
    .INIT_10(256'h3E50FA43E50F943E50FA43E90FA43E90FA53E90FA53E94FA53E94FA53E94FA50),
    .INIT_11(256'h0F943E50E943A50E943A50E943A50E943A50E943A50E943A50E943A50E943A50),
    .INIT_12(256'h43A50E94FA53E94FA53E90FA43E90FA43E90F943E50F943E50E943A50E943A50),
    .INIT_13(256'h50E94FA53E90F943E50F943E50E943A50E94FA43E90FA43E90F943E50E943A50),
    .INIT_14(256'h94FA53E90F943A50E94FA53E90FA43E50F943A50E94FA53E90FA43E50F943A50),
    .INIT_15(256'hA43E90F943A53E94FA43E50F943A50E94FA43E50F943A50E94FA43E90F943A50),
    .INIT_16(256'hE90F943A53E90F943E50E94FA53E90F943A53E90FA43E50E94FA53E90F943A50),
    .INIT_17(256'hF943A50E94F943A50E94FA43E50E94FA43E90E943A53E90F943A53E90F943A50),
    .INIT_18(256'h3E50E94FA43A53E90F943A53E94FA43E50E94F943A53E94FA43A53E94F943A50),
    .INIT_19(256'h0E94FA43E53E90F943A53E90F943A53E90F94FA43E50E94FA43E50E94FA43E50),
    .INIT_1A(256'h43A53E50E94F943A53E90F943A43E50E94FA43A53E90F943A53E50E94FA43E50),
    .INIT_1B(256'h53E90F94FA43A53E90F94FA43E50E94F943A53E50E94FA43A53E90F94FA43E50),
    .INIT_1C(256'h94F943A53E53E90F943A43E50E90F943A43E53E90F943A43E53E90F94FA43E50),
    .INIT_1D(256'hA43E53E90F94F943A43E50E90F943A43E53E90E94FA43A53E50E94F943A43E50),
    .INIT_1E(256'hE90E94F943A43A53E50E90F943A43E53E90E94F943A43E53E90E94F943A43E50),
    .INIT_1F(256'hF94FA43A53E53E90E94F943A43E53E90E94F94FA43A53E50E90F94FA43A53E50),
    .INIT_20(256'h3A53E50E90F94F94FA43A53E53E90E94F943A43A53E53E90E94F94FA43A53E50),
    .INIT_21(256'h0E90F94F943A43A43E53E90E90F94F943A43A53E53E90E90F94F943A43A53E50),
    .INIT_22(256'h4FA43A43E53E53E50E90E94F94FA43A43E53E53E90E90F94F94FA43A43E53E50),
    .INIT_23(256'h53E53E90E90E94F94F94FA43A43A53E53E50E90E90F94F94FA43A43A53E53E50),
    .INIT_24(256'h90F94F94F943A43A43A43E53E53E50E90E90E94F94F94FA43A43A43E53E53E50),
    .INIT_25(256'hA43A43A53E53E53E53E53E90E90E90E94F94F94F94FA43A43A43A53E53E53E50),
    .INIT_26(256'hE53E90E90E90E90E90E90F94F94F94F94FA43A43A43A43A43E53E53E53E53E50),
    .INIT_27(256'hF94F94F94F94F94F94F943A43A43A43A43A43A43A43E53E53E53E53E53E53E50),
    .INIT_28(256'h3A43A43A53E53E53A43A53E53E53E53E53E53E53E53E53E53E53E53E53E53E50),
    .INIT_29(256'h0E90E90E90E90E93E90E90E90E90E90E90E90E93E90E90E90E93E90E93E93E50),
    .INIT_2A(256'h4F94F94F94F94F94F94F94F90E90E90E90E90E90E90E90E90E90E90E90E90E90),
    .INIT_2B(256'h53E53E43A43A43A43A43A4394F94F94F94F94F94F94E90E90E90E90E90E90E90),
    .INIT_2C(256'h90E90E90E90E53E53E53E53A43A43A43A43A4394F94F94F94F90E90E90E90E90),
    .INIT_2D(256'hA4394F94F94F94E90E90E93E53E53E53E43A43A43A4F94F94F94F90E90E90E90),
    .INIT_2E(256'hE53E53E43A43A43A4F94F90E90E90E93E53E53E53A43A4394F94F94E90E90E90),
    .INIT_2F(256'hF90E90E90E53E53E53A4394F94F94E90E90E93E53E43A43A4394F94F90E90E90),
    .INIT_30(256'h3A43A4F94F94E90E93E53E43A43A4F94F94E90E93E53E53A43A4F94F94E90E90),
    .INIT_31(256'h0E53E53A43A4394F94E90E53E53A43A4394F94E90E93E53E43A4394F94E90E90),
    .INIT_32(256'h4F94E90E93E53E43A4F94E90E93E53E43A4394F94E90E53E53A43A4F94F90E90),
    .INIT_33(256'h53A4394F94E90E93E53A4394F90E90E53E43A4394F90E90E53E43A4394F90E90),
    .INIT_34(256'h90E53E53A4394F90E93E53A4394F94E90E53E43A4F94E90E93E53A4394F90E90),
    .INIT_35(256'hA4F94E90E53E43A4F94E93E53A43A4F94E90E53E4394F94E90E53A43A4F94E90),
    .INIT_36(256'hE53A4394F90E93E53A4F94E90E53A4394F90E93E53A4394E90E53E43A4F94E90),
    .INIT_37(256'hF90E53E43A4F94E93E53A4F94E93E53A4394F90E53E4394F90E93E43A4F94E90),
    .INIT_38(256'h3A4F94E93E53A4F94E93E43A4F94E93E53A4F94E93E53A4F94E93E53A4F94E90),
    .INIT_39(256'h0E53A4394E93E53A4F94E93E43A4F90E93E4394F90E53E4394E90E53A4394E90),
    .INIT_3A(256'h4F90E53A4394E90E53A4F90E53E4394E90E53A4394E93E43A4F90E53E4394E90),
    .INIT_3B(256'h53A4F90E53E4394E93E5394F90E53A4F94E93E4394E90E53A4F90E93E4394E90),
    .INIT_3C(256'h90E53A4F90E53E4394E93E4394E93E43A4F90E53A4F90E53E4394E93E4394E90),
    .INIT_3D(256'hA4F90E53A4F90E53A4F90E53A4F90E53E4394E93E4394E93E4394E93E4394E90),
    .INIT_3E(256'hE53A4F90E53A4F90E53A4E93E4394E93E53A4F90E5394E93E53A4E93E5394E90),
    .INIT_3F(256'hE93E4394E93E4394E93E4394E93E4394E53A4F90E53A4F90E53A4F90E53A4F90),
    .INIT_40(256'h394E93E4394E93E4394E93A4F90E53A4E93E4394E93E4394E53A4F90E53A4F90),
    .INIT_41(256'h3E4394E93E4390E53A4F93E4394E93E4F90E53A4F93E4394E93E4F90E53A4F90),
    .INIT_42(256'h4E93E4394E53A4F90E4394E53A4F90E5394E93E4390E53A4E93E4394E53A4F90),
    .INIT_43(256'h4394E93E4F90E5394E93E4F90E4394E93A4F90E4394E93A4F90E4394E93A4F90),
    .INIT_44(256'h93E4390E53A4E93E4390E5394E53A4F93E4394E53A4E93E4F90E5394E93A4F90),
    .INIT_45(256'h94E93A4F90E4394E53A4E93A4F93E4390E53A4E93E4F93E4394E5394E93A4F90),
    .INIT_46(256'hE4394E5394E93A4F93E4390E4394E53A4E93A4F93E4390E5394E53A4E93E4F90),
    .INIT_47(256'hE93E4F93E4390E5394E53A4E93A4E93E4F93E4390E5394E5394E93A4E93E4F90),
    .INIT_48(256'h394E53A4E93A4E93E4F93E4F93E4390E4394E5394E5394E93A4E93A4F93E4F90),
    .INIT_49(256'h3E4390E4390E4394E5394E5394E5394E53A4E93A4E93A4E93E4F93E4F93E4F90),
    .INIT_4A(256'h4E93A4E93A4E93A4F93E4F93A4E93A4F93E4F93E4F93E4F93E4F93E4F93E4F90),
    .INIT_4B(256'h4390E4390E4390E4390E4390E4390E4390E4390E4390E4390E4390E4390E4390),
    .INIT_4C(256'h93E4F93E4E93A4E93A4E93A4E5394E5394E5394E5394E4390E4390E4390E4390),
    .INIT_4D(256'h94E5394E5390E4390E4390E4F93E4F93A4E93A4E93A4E5394E5394E4390E4390),
    .INIT_4E(256'hE4393E4F93E4E93A4E9394E5390E4390E4F93E4F93A4E93A4E5394E5390E4390),
    .INIT_4F(256'hE93A4E5394E5390E4393E4F93A4E5394E5390E4393E4F93A4E9394E5390E4390),
    .INIT_50(256'h390E4393E4F93A4E9394E5393E4F93A4E9394E5390E4F93E4E93A4E5394E4390),
    .INIT_51(256'h3E4E93A4E5394E4393E4F93A4E5390E4F93E4E9394E5390E4F93A4E9394E4390),
    .INIT_52(256'h4E5390E4393E4E9394E5390E4E9394E5390E4F93A4E9390E4393E4E9394E4390),
    .INIT_53(256'h4393E4E9394E4393E4F93A4E5393E4E9394E4393E4F9394E4393E4E9394E4390),
    .INIT_54(256'h93A4E5390E4F93A4E5390E4F9394E4393E4E9394E4393A4E5390E4F93A4E5390),
    .INIT_55(256'h94E4393E4E5390E4F93A4E5393E4E5390E4F93A4E5393E4E9394E4F93A4E5390),
    .INIT_56(256'hE4F9394E4393E4E5390E4F9394E4F93A4E4393E4E9390E4F9394E4393A4E5390),
    .INIT_57(256'hE9390E4F9394E4393A4E5393E4E5393E4E9390E4F9394E4F93A4E4393E4E5390),
    .INIT_58(256'h393E4E9390E4E9394E4F9394E4F9394E4F93A4E4393A4E4393E4E5393E4E5390),
    .INIT_59(256'h3E4E5393E4E5393E4E5390E4E9393E4E5393E4E5390E4E5393E4E9393E4E5390),
    .INIT_5A(256'h4E4393A4E4393A4E4393A4E439394E4F9394E4F9394E4E9390E4E9390E4E9390),
    .INIT_5B(256'h439394E4F9394E4F9390E4E9393E4E5393A4E4393A4E4F9394E4F9390E4E9390),
    .INIT_5C(256'h9394E4E9390E4E5393E4E5393A4E4F9390E4E9393E4E5393A4E4F9394E4E9390),
    .INIT_5D(256'h94E4E9393E4E4393A4E4F9390E4E5393A4E4F9394E4E9393E4E439394E4E9390),
    .INIT_5E(256'hE4E9393E4E439394E4E9393E4E4F9390E4E5393A4E4F9390E4E5393A4E4F9390),
    .INIT_5F(256'hE5393A4E4F9390E4E539394E4E9393A4E4F9390E4E439394E4E9393A4E4F9390),
    .INIT_60(256'h393A4E4F9393E4E439390E4E539390E4E539394E4E9393A4E4E9393E4E4F9390),
    .INIT_61(256'h3A4E4F9393E4E4F9393E4E439393E4E4F9393E4E4F9393E4E4F9393E4E4F9390),
    .INIT_62(256'h4E4F9393E4E4F9393A4E4E9393A4E4E539394E4E539394E4E439390E4E439390),
    .INIT_63(256'h4F9393E4E4E9393A4E4E939394E4E439393E4E4F9393A4E4E539394E4E439390),
    .INIT_64(256'h9393E4E4E9393A4E4E539390E4E4E939394E4E539390E4E4E9393A4E4E539390),
    .INIT_65(256'h90E4E4F9393A4E4E439393E4E4E939390E4E4F939394E4E439393A4E4E539390),
    .INIT_66(256'hE4E439393A4E4E439393E4E4E539393A4E4E539393E4E4E539393E4E4E539390),
    .INIT_67(256'hE539393E4E4E539393E4E4E53939394E4E4F939394E4E4E939390E4E4E939390),
    .INIT_68(256'h39390E4E4E539393E4E4E439393A4E4E4E939393E4E4E53939394E4E4E939390),
    .INIT_69(256'h394E4E4E939393E4E4E43939394E4E4E43939394E4E4E939393A4E4E4F939390),
    .INIT_6A(256'h4E4E43939390E4E4E53939394E4E4E43939390E4E4E43939390E4E4E43939390),
    .INIT_6B(256'h4E939393A4E4E4E53939394E4E4E5F939393E4E4E4E93939394E4E4E43939390),
    .INIT_6C(256'h939390E4E4E4F939393A4E4E4E53939393A4E4E4E53939393E4E4E4E53939390),
    .INIT_6D(256'h93E4E4E4E53939393E4E4E4E5393939394E4E4E4F93939390E4E4E4E93939390),
    .INIT_6E(256'hE4E4E4393939394E4E4E4E9393939394E4E4E4E93939393A4E4E4E4F93939390),
    .INIT_6F(256'hE4F93939393E4E4E4E4F93939393E4E4E4E4E5393939394E4E4E4E4393939390),
    .INIT_70(256'h3939393E4E4E4E4E9393939394E4E4E4E4E5393939390E4E4E4E4E9393939390),
    .INIT_71(256'h390E4E4E4E4E5393939393E4E4E4E4E4E9393939393E4E4E4E4E4F9393939390),
    .INIT_72(256'h4E4E4E4E939393939394E4E4E4E4E5F9393939393A4E4E4E4E4E539393939390),
    .INIT_73(256'h4E439393939393A4E4E4E4E4E43939393939393E4E4E4E4E4E4F939393939390),
    .INIT_74(256'h9393939393E4E4E4E4E4E4F93939393939393E4E4E4E4E4E4E53939393939390),
    .INIT_75(256'h9393E4E4E4E4E4E4E439393939393939394E4E4E4E4E4E4E4393939393939390),
    .INIT_76(256'hE4E4E4E4E4E439393939393939394E4E4E4E4E4E4E4E4E939393939393939390),
    .INIT_77(256'hE4E4E939393939393939393E4E4E4E4E4E4E4E4E4E4F93939393939393939390),
    .INIT_78(256'h39393939393939394E4E4E4E4E4E4E4E4E4E4E4E939393939393939393939390),
    .INIT_79(256'h3939390E4E4E4E4E4E4E4E4E4E4E4E4E4E439393939393939393939393939390),
    .INIT_7A(256'h4E4E4E4E4E4E4E4E4E4E4E4E9393939393939393939393939393939393939390),
    .INIT_7B(256'h4E4E4E4E4E439393939393939393939393939393939393939393939393939390),
    .INIT_7C(256'h9393939393939393939393939393939393939393939393939393939393939390),
    .INIT_7D(256'h9393939393939393939393939393939393939393939393939393939393939390),
    .INIT_7E(256'hE4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4),
    .INIT_7F(256'hE4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4E4),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(2),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("WRITE_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(2),
    .WRITE_WIDTH_B(0)) 
    \coefficient_q_reg[9]_i_2 
       (.ADDRARDADDR({\coefficient_q[14]_i_4_n_0 ,\coefficient_q[14]_i_5_n_0 ,\coefficient_q[14]_i_6_n_0 ,\coefficient_q[14]_i_7_n_0 ,\coefficient_q[14]_i_8_n_0 ,\coefficient_q[14]_i_9_n_0 ,\coefficient_q[14]_i_10_n_0 ,\coefficient_q[14]_i_11_n_0 ,\coefficient_q[14]_i_12_n_0 ,\coefficient_q[14]_i_13_n_0 ,\coefficient_q[14]_i_14_n_0 ,\coefficient_q[14]_i_15_n_0 ,\coefficient_q[14]_i_16_n_0 ,\coefficient_q[14]_i_17_n_0 ,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(\NLW_coefficient_q_reg[9]_i_2_CASDOUTA_UNCONNECTED [31:0]),
        .CASDOUTB(\NLW_coefficient_q_reg[9]_i_2_CASDOUTB_UNCONNECTED [31:0]),
        .CASDOUTPA(\NLW_coefficient_q_reg[9]_i_2_CASDOUTPA_UNCONNECTED [3:0]),
        .CASDOUTPB(\NLW_coefficient_q_reg[9]_i_2_CASDOUTPB_UNCONNECTED [3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(\NLW_coefficient_q_reg[9]_i_2_CASOUTDBITERR_UNCONNECTED ),
        .CASOUTSBITERR(\NLW_coefficient_q_reg[9]_i_2_CASOUTSBITERR_UNCONNECTED ),
        .CLKARDCLK(clk),
        .CLKBWRCLK(1'b0),
        .DBITERR(\NLW_coefficient_q_reg[9]_i_2_DBITERR_UNCONNECTED ),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b1,1'b1,1'b1,1'b1}),
        .DOUTADOUT({\NLW_coefficient_q_reg[9]_i_2_DOUTADOUT_UNCONNECTED [31:2],\coefficient_q_reg[9]_i_2_n_98 ,\coefficient_q_reg[9]_i_2_n_99 }),
        .DOUTBDOUT(\NLW_coefficient_q_reg[9]_i_2_DOUTBDOUT_UNCONNECTED [31:0]),
        .DOUTPADOUTP(\NLW_coefficient_q_reg[9]_i_2_DOUTPADOUTP_UNCONNECTED [3:0]),
        .DOUTPBDOUTP(\NLW_coefficient_q_reg[9]_i_2_DOUTPBDOUTP_UNCONNECTED [3:0]),
        .ECCPARITY(\NLW_coefficient_q_reg[9]_i_2_ECCPARITY_UNCONNECTED [7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(\coefficient_q[14]_i_3_n_0 ),
        .ENBWREN(1'b0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(\NLW_coefficient_q_reg[9]_i_2_RDADDRECC_UNCONNECTED [8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(\NLW_coefficient_q_reg[9]_i_2_SBITERR_UNCONNECTED ),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0,1'b0,1'b0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  FDRE \detect_bank_reg[0] 
       (.C(clk),
        .CE(detect_overflow),
        .D(bank_q[0]),
        .Q(detect_bank[0]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_bank_reg[1] 
       (.C(clk),
        .CE(detect_overflow),
        .D(bank_q[1]),
        .Q(detect_bank[1]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_bank_reg[2] 
       (.C(clk),
        .CE(detect_overflow),
        .D(bank_q[2]),
        .Q(detect_bank[2]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_bank_reg[3] 
       (.C(clk),
        .CE(detect_overflow),
        .D(bank_q[3]),
        .Q(detect_bank[3]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_bank_reg[4] 
       (.C(clk),
        .CE(detect_overflow),
        .D(bank_q[4]),
        .Q(detect_bank[4]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_bank_reg[5] 
       (.C(clk),
        .CE(detect_overflow),
        .D(bank_q[5]),
        .Q(detect_bank[5]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_bank_reg[6] 
       (.C(clk),
        .CE(detect_overflow),
        .D(bank_q[6]),
        .Q(detect_bank[6]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_bank_reg[7] 
       (.C(clk),
        .CE(detect_overflow),
        .D(bank_q[7]),
        .Q(detect_bank[7]),
        .R(out_valid_i_1_n_0));
  FDRE detect_error_reg
       (.C(clk),
        .CE(detect_overflow),
        .D(error_q),
        .Q(detect_error),
        .R(out_valid_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    \detect_integer_shift_q[10]_i_2 
       (.I0(\power_q_reg_n_0_[8] ),
        .I1(\power_q_reg_n_0_[9] ),
        .O(\detect_integer_shift_q[10]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \detect_integer_shift_q[10]_i_3 
       (.I0(\power_q_reg_n_0_[7] ),
        .I1(\power_q_reg_n_0_[8] ),
        .O(\detect_integer_shift_q[10]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \detect_integer_shift_q[7]_i_10 
       (.I0(\product_shift_q[2]_i_4_n_0 ),
        .I1(\power_q_reg_n_0_[2] ),
        .O(\detect_integer_shift_q[7]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \detect_integer_shift_q[7]_i_11 
       (.I0(\detect_integer_shift_q[7]_i_3_n_0 ),
        .I1(\power_q_reg_n_0_[1] ),
        .O(\detect_integer_shift_q[7]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \detect_integer_shift_q[7]_i_12 
       (.I0(\product_shift_q[0]_i_2_n_0 ),
        .I1(\power_q_reg_n_0_[0] ),
        .O(\detect_integer_shift_q[7]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h00FF00FF00FF00EF)) 
    \detect_integer_shift_q[7]_i_13 
       (.I0(\product_shift_q[2]_i_3_n_0 ),
        .I1(\product_shift_q[5]_i_4_n_0 ),
        .I2(\product_shift_q[2]_i_12_n_0 ),
        .I3(\product_shift_q[2]_i_2_n_0 ),
        .I4(\product_shift_q[1]_i_5_n_0 ),
        .I5(\product_shift_q[5]_i_7_n_0 ),
        .O(\detect_integer_shift_q[7]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00000010)) 
    \detect_integer_shift_q[7]_i_14 
       (.I0(\product_shift_q[2]_i_10_n_0 ),
        .I1(\product_shift_q[5]_i_4_n_0 ),
        .I2(\product_shift_q[2]_i_12_n_0 ),
        .I3(\product_shift_q[5]_i_6_n_0 ),
        .I4(\product_shift_q[2]_i_13_n_0 ),
        .I5(\product_shift_q[2]_i_9_n_0 ),
        .O(\detect_integer_shift_q[7]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFFFFFB)) 
    \detect_integer_shift_q[7]_i_15 
       (.I0(\product_shift_q[5]_i_4_n_0 ),
        .I1(\product_shift_q[2]_i_12_n_0 ),
        .I2(\product_shift_q[5]_i_6_n_0 ),
        .I3(\product_shift_q[5]_i_7_n_0 ),
        .I4(\detect_integer_shift_q[7]_i_16_n_0 ),
        .I5(\product_shift_q[1]_i_8_n_0 ),
        .O(\detect_integer_shift_q[7]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    \detect_integer_shift_q[7]_i_16 
       (.I0(product_q_reg_n_103),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(p_0_in2_in[2]),
        .O(\detect_integer_shift_q[7]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \detect_integer_shift_q[7]_i_2 
       (.I0(\power_q_reg_n_0_[3] ),
        .O(\detect_integer_shift_q[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h3300320033003000)) 
    \detect_integer_shift_q[7]_i_3 
       (.I0(\detect_integer_shift_q[7]_i_13_n_0 ),
        .I1(\product_shift_q[1]_i_2_n_0 ),
        .I2(\detect_integer_shift_q[7]_i_14_n_0 ),
        .I3(\product_shift_q[2]_i_8_n_0 ),
        .I4(\product_shift_q[2]_i_7_n_0 ),
        .I5(\detect_integer_shift_q[7]_i_15_n_0 ),
        .O(\detect_integer_shift_q[7]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \detect_integer_shift_q[7]_i_4 
       (.I0(\product_shift_q[0]_i_2_n_0 ),
        .O(\detect_integer_shift_q[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \detect_integer_shift_q[7]_i_5 
       (.I0(\power_q_reg_n_0_[6] ),
        .I1(\power_q_reg_n_0_[7] ),
        .O(\detect_integer_shift_q[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \detect_integer_shift_q[7]_i_6 
       (.I0(\power_q_reg_n_0_[5] ),
        .I1(\power_q_reg_n_0_[6] ),
        .O(\detect_integer_shift_q[7]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h87)) 
    \detect_integer_shift_q[7]_i_7 
       (.I0(\power_q_reg_n_0_[4] ),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(\power_q_reg_n_0_[5] ),
        .O(\detect_integer_shift_q[7]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \detect_integer_shift_q[7]_i_8 
       (.I0(\product_shift_q[5]_i_3_n_0 ),
        .I1(\power_q_reg_n_0_[4] ),
        .I2(\power_q_reg_n_0_[3] ),
        .O(\detect_integer_shift_q[7]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \detect_integer_shift_q[7]_i_9 
       (.I0(\power_q_reg_n_0_[3] ),
        .I1(\product_shift_q[5]_i_2_n_0 ),
        .O(\detect_integer_shift_q[7]_i_9_n_0 ));
  FDRE \detect_integer_shift_q_reg[0] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[0]),
        .Q(detect_integer_shift_q[0]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_integer_shift_q_reg[10] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[10]),
        .Q(detect_integer_shift_q[10]),
        .R(out_valid_i_1_n_0));
  CARRY8 \detect_integer_shift_q_reg[10]_i_1 
       (.CI(\detect_integer_shift_q_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_detect_integer_shift_q_reg[10]_i_1_CO_UNCONNECTED [7:2],\detect_integer_shift_q_reg[10]_i_1_n_6 ,\detect_integer_shift_q_reg[10]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\power_q_reg_n_0_[9] ,\power_q_reg_n_0_[8] }),
        .O({\NLW_detect_integer_shift_q_reg[10]_i_1_O_UNCONNECTED [7:3],detect_integer_shift_q0[10:8]}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\detect_integer_shift_q[10]_i_2_n_0 ,\detect_integer_shift_q[10]_i_3_n_0 }));
  FDRE \detect_integer_shift_q_reg[1] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[1]),
        .Q(detect_integer_shift_q[1]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_integer_shift_q_reg[2] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[2]),
        .Q(detect_integer_shift_q[2]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_integer_shift_q_reg[3] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[3]),
        .Q(detect_integer_shift_q[3]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_integer_shift_q_reg[4] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[4]),
        .Q(detect_integer_shift_q[4]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_integer_shift_q_reg[5] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[5]),
        .Q(detect_integer_shift_q[5]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_integer_shift_q_reg[6] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[6]),
        .Q(detect_integer_shift_q[6]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_integer_shift_q_reg[7] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[7]),
        .Q(detect_integer_shift_q[7]),
        .R(out_valid_i_1_n_0));
  CARRY8 \detect_integer_shift_q_reg[7]_i_1 
       (.CI(1'b1),
        .CI_TOP(1'b0),
        .CO({\detect_integer_shift_q_reg[7]_i_1_n_0 ,\detect_integer_shift_q_reg[7]_i_1_n_1 ,\detect_integer_shift_q_reg[7]_i_1_n_2 ,\detect_integer_shift_q_reg[7]_i_1_n_3 ,\detect_integer_shift_q_reg[7]_i_1_n_4 ,\detect_integer_shift_q_reg[7]_i_1_n_5 ,\detect_integer_shift_q_reg[7]_i_1_n_6 ,\detect_integer_shift_q_reg[7]_i_1_n_7 }),
        .DI({\power_q_reg_n_0_[7] ,\power_q_reg_n_0_[6] ,\power_q_reg_n_0_[5] ,\detect_integer_shift_q[7]_i_2_n_0 ,\power_q_reg_n_0_[3] ,\product_shift_q[2]_i_4_n_0 ,\detect_integer_shift_q[7]_i_3_n_0 ,\detect_integer_shift_q[7]_i_4_n_0 }),
        .O(detect_integer_shift_q0[7:0]),
        .S({\detect_integer_shift_q[7]_i_5_n_0 ,\detect_integer_shift_q[7]_i_6_n_0 ,\detect_integer_shift_q[7]_i_7_n_0 ,\detect_integer_shift_q[7]_i_8_n_0 ,\detect_integer_shift_q[7]_i_9_n_0 ,\detect_integer_shift_q[7]_i_10_n_0 ,\detect_integer_shift_q[7]_i_11_n_0 ,\detect_integer_shift_q[7]_i_12_n_0 }));
  FDRE \detect_integer_shift_q_reg[8] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[8]),
        .Q(detect_integer_shift_q[8]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_integer_shift_q_reg[9] 
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_integer_shift_q0[9]),
        .Q(detect_integer_shift_q[9]),
        .R(out_valid_i_1_n_0));
  FDRE detect_last_reg
       (.C(clk),
        .CE(detect_overflow),
        .D(last_q),
        .Q(detect_last),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'h00000000AAAAFFFE)) 
    detect_overflow_i_1
       (.I0(detect_overflow_i_2_n_0),
        .I1(\power_q_reg_n_0_[0] ),
        .I2(\product_shift_q[0]_i_2_n_0 ),
        .I3(detect_overflow_i_3_n_0),
        .I4(detect_overflow_i_4_n_0),
        .I5(detect_overflow_i_5_n_0),
        .O(detect_overflow_i_1_n_0));
  LUT3 #(
    .INIT(8'hF4)) 
    detect_overflow_i_2
       (.I0(\product_shift_q[2]_i_4_n_0 ),
        .I1(\power_q_reg_n_0_[2] ),
        .I2(detect_overflow_i_6_n_0),
        .O(detect_overflow_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h2)) 
    detect_overflow_i_3
       (.I0(\power_q_reg_n_0_[1] ),
        .I1(\detect_integer_shift_q[7]_i_3_n_0 ),
        .O(detect_overflow_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h4F44)) 
    detect_overflow_i_4
       (.I0(\power_q_reg_n_0_[1] ),
        .I1(\detect_integer_shift_q[7]_i_3_n_0 ),
        .I2(\power_q_reg_n_0_[2] ),
        .I3(\product_shift_q[2]_i_4_n_0 ),
        .O(detect_overflow_i_4_n_0));
  LUT6 #(
    .INIT(64'hAAEFEFFFAAAAAAAA)) 
    detect_overflow_i_5
       (.I0(detect_overflow_i_7_n_0),
        .I1(\product_shift_q[5]_i_2_n_0 ),
        .I2(\power_q_reg_n_0_[3] ),
        .I3(\power_q_reg_n_0_[4] ),
        .I4(\product_shift_q[5]_i_3_n_0 ),
        .I5(\power_q_reg_n_0_[9] ),
        .O(detect_overflow_i_5_n_0));
  LUT6 #(
    .INIT(64'hF3333332F333F333)) 
    detect_overflow_i_6
       (.I0(detect_overflow_i_8_n_0),
        .I1(\power_q_reg_n_0_[9] ),
        .I2(\power_q_reg_n_0_[4] ),
        .I3(\product_shift_q[5]_i_3_n_0 ),
        .I4(\power_q_reg_n_0_[3] ),
        .I5(\product_shift_q[5]_i_2_n_0 ),
        .O(detect_overflow_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h2AAAAAAA)) 
    detect_overflow_i_7
       (.I0(\power_q_reg_n_0_[9] ),
        .I1(\power_q_reg_n_0_[7] ),
        .I2(\power_q_reg_n_0_[8] ),
        .I3(\power_q_reg_n_0_[5] ),
        .I4(\power_q_reg_n_0_[6] ),
        .O(detect_overflow_i_7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    detect_overflow_i_8
       (.I0(\power_q_reg_n_0_[8] ),
        .I1(\power_q_reg_n_0_[7] ),
        .I2(\power_q_reg_n_0_[6] ),
        .I3(\power_q_reg_n_0_[5] ),
        .O(detect_overflow_i_8_n_0));
  FDRE detect_overflow_reg
       (.C(clk),
        .CE(detect_overflow),
        .D(detect_overflow_i_1_n_0),
        .Q(detect_overflow_reg_n_0),
        .R(out_valid_i_1_n_0));
  LUT5 #(
    .INIT(32'hF7FF0000)) 
    \detect_product_q[31]_i_1 
       (.I0(detect_valid),
        .I1(level_valid),
        .I2(p_4_in),
        .I3(round_valid),
        .I4(product_valid),
        .O(detect_overflow));
  FDRE \detect_product_q_reg[0] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_105),
        .Q(p_0_in[2]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[10] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_95),
        .Q(p_0_in[12]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[11] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_94),
        .Q(p_0_in[13]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[12] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_93),
        .Q(p_0_in[14]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[13] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_92),
        .Q(p_0_in[15]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[14] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_91),
        .Q(p_0_in[16]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[15] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_90),
        .Q(p_0_in[17]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[16] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[0]),
        .Q(p_0_in[18]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[17] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[1]),
        .Q(p_0_in[19]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[18] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[2]),
        .Q(p_0_in[20]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[19] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[3]),
        .Q(p_0_in[21]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[1] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_104),
        .Q(p_0_in[3]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[20] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[4]),
        .Q(p_0_in[22]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[21] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[5]),
        .Q(p_0_in[23]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[22] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[6]),
        .Q(p_0_in[24]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[23] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[7]),
        .Q(p_0_in[25]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[24] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[8]),
        .Q(p_0_in[26]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[25] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[9]),
        .Q(p_0_in[27]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[26] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[10]),
        .Q(p_0_in[28]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[27] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[11]),
        .Q(p_0_in[29]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[28] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[12]),
        .Q(p_0_in[30]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[29] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[13]),
        .Q(p_0_in[31]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[2] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_103),
        .Q(p_0_in[4]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[30] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[14]),
        .Q(p_0_in[32]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[31] 
       (.C(clk),
        .CE(detect_overflow),
        .D(p_0_in2_in[15]),
        .Q(p_0_in[33]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[3] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_102),
        .Q(p_0_in[5]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[4] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_101),
        .Q(p_0_in[6]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[5] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_100),
        .Q(p_0_in[7]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[6] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_99),
        .Q(p_0_in[8]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[7] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_98),
        .Q(p_0_in[9]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[8] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_97),
        .Q(p_0_in[10]),
        .R(out_valid_i_1_n_0));
  FDRE \detect_product_q_reg[9] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_q_reg_n_96),
        .Q(p_0_in[11]),
        .R(out_valid_i_1_n_0));
  FDRE detect_sign_reg
       (.C(clk),
        .CE(detect_overflow),
        .D(sign_q_reg_n_0),
        .Q(detect_sign),
        .R(out_valid_i_1_n_0));
  LUT5 #(
    .INIT(32'hAEAAAAAA)) 
    detect_valid_i_1
       (.I0(product_valid),
        .I1(round_valid),
        .I2(p_4_in),
        .I3(level_valid),
        .I4(detect_valid),
        .O(detect_valid_i_1_n_0));
  FDRE detect_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(detect_valid_i_1_n_0),
        .Q(detect_valid),
        .R(out_valid_i_1_n_0));
  FDRE error_q_reg
       (.C(clk),
        .CE(power_q),
        .D(operand_error),
        .Q(error_q),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    g0_b0
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b0_n_0));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    g0_b1
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b1_n_0));
  LUT6 #(
    .INIT(64'h1F81F81F81F81F80)) 
    g0_b10
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b10_n_0));
  LUT6 #(
    .INIT(64'hE001FFE001FFE000)) 
    g0_b11
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b11_n_0));
  LUT6 #(
    .INIT(64'h0001FFFFFE000000)) 
    g0_b12
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b12_n_0));
  LUT6 #(
    .INIT(64'hFFFE000000000000)) 
    g0_b13
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b13_n_0));
  LUT6 #(
    .INIT(64'h0000000000000038)) 
    g0_b2
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b2_n_0));
  LUT6 #(
    .INIT(64'h0000000000000D6A)) 
    g0_b3
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b3_n_0));
  LUT6 #(
    .INIT(64'h0000000000D9B64C)) 
    g0_b4
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b4_n_0));
  LUT6 #(
    .INIT(64'h00005B496DB492DA)) 
    g0_b5
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b5_n_0));
  LUT6 #(
    .INIT(64'h36DB6D924926DB6C)) 
    g0_b6
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b6_n_0));
  LUT6 #(
    .INIT(64'h924924B6DB6DB6DA)) 
    g0_b7
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b7_n_0));
  LUT6 #(
    .INIT(64'hDB6DB6DB6DB6DB6C)) 
    g0_b8
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b8_n_0));
  LUT6 #(
    .INIT(64'h1C71C71C71C71C70)) 
    g0_b9
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g0_b9_n_0));
  LUT6 #(
    .INIT(64'h81F81F81F81F81F8)) 
    g1_b10
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b10_n_0));
  LUT6 #(
    .INIT(64'h01FFE001FFE001FF)) 
    g1_b11
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b11_n_0));
  LUT6 #(
    .INIT(64'hFE000001FFFFFE00)) 
    g1_b12
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b12_n_0));
  LUT6 #(
    .INIT(64'h00000001FFFFFFFF)) 
    g1_b13
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b13_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000000)) 
    g1_b14
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b14_n_0));
  LUT6 #(
    .INIT(64'h00000000936DB249)) 
    g1_b6
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b6_n_0));
  LUT6 #(
    .INIT(64'h25B6DB6DB6DB6924)) 
    g1_b7
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b7_n_0));
  LUT6 #(
    .INIT(64'h4924924924924DB6)) 
    g1_b8
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b8_n_0));
  LUT6 #(
    .INIT(64'h71C71C71C71C71C7)) 
    g1_b9
       (.I0(p_1_out[0]),
        .I1(p_1_out[1]),
        .I2(p_1_out[2]),
        .I3(p_1_out[3]),
        .I4(p_1_out[4]),
        .I5(p_1_out[5]),
        .O(g1_b9_n_0));
  LUT4 #(
    .INIT(16'hA2AA)) 
    in_ready_INST_0
       (.I0(resetn),
        .I1(operand_valid),
        .I2(p_7_in),
        .I3(product_valid),
        .O(in_ready));
  LUT6 #(
    .INIT(64'hF7FFFFFFFFFFFFFF)) 
    in_ready_INST_0_i_1
       (.I0(round_valid),
        .I1(rom_valid),
        .I2(out_ready),
        .I3(out_valid),
        .I4(level_valid),
        .I5(detect_valid),
        .O(p_7_in));
  FDRE \integer_shift_q_reg[0] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[0]),
        .Q(shift[0]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[10] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[10]),
        .Q(shift[10]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[1] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[1]),
        .Q(shift[1]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[2] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[2]),
        .Q(shift[2]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[3] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[3]),
        .Q(shift[3]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[4] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[4]),
        .Q(shift[4]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[5] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[5]),
        .Q(shift[5]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[6] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[6]),
        .Q(shift[6]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[7] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[7]),
        .Q(shift[7]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[8] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[8]),
        .Q(shift[8]),
        .R(out_valid_i_1_n_0));
  FDRE \integer_shift_q_reg[9] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_integer_shift_q[9]),
        .Q(shift[9]),
        .R(out_valid_i_1_n_0));
  FDRE last_q_reg
       (.C(clk),
        .CE(power_q),
        .D(operand_last),
        .Q(last_q),
        .R(out_valid_i_1_n_0));
  FDRE \level_bank_reg[7] 
       (.C(clk),
        .CE(level_sign),
        .D(round_bank__0),
        .Q(level_bank),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'hABFBFFFFAAAAAAAA)) 
    level_error_i_1
       (.I0(level_error_i_2_n_0),
        .I1(level_error_i_3_n_0),
        .I2(shift[0]),
        .I3(level_error_i_4_n_0),
        .I4(level_error_i_5_n_0),
        .I5(level_error_i_6_n_0),
        .O(level_error0));
  LUT5 #(
    .INIT(32'hFFFFF4F7)) 
    level_error_i_10
       (.I0(rounded_q[3]),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[7]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_10_n_0));
  LUT5 #(
    .INIT(32'h00000B08)) 
    level_error_i_100
       (.I0(rounded_q[29]),
        .I1(shift[2]),
        .I2(shift[4]),
        .I3(rounded_q[25]),
        .I4(shift[3]),
        .O(level_error_i_100_n_0));
  LUT5 #(
    .INIT(32'h00000B08)) 
    level_error_i_101
       (.I0(rounded_q[30]),
        .I1(shift[2]),
        .I2(shift[4]),
        .I3(rounded_q[26]),
        .I4(shift[3]),
        .O(level_error_i_101_n_0));
  LUT5 #(
    .INIT(32'h00000B08)) 
    level_error_i_102
       (.I0(rounded_q[28]),
        .I1(shift[2]),
        .I2(shift[4]),
        .I3(rounded_q[24]),
        .I4(shift[3]),
        .O(level_error_i_102_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_103
       (.I0(rounded_q[29]),
        .I1(shift[3]),
        .I2(rounded_q[21]),
        .I3(shift[4]),
        .I4(shift[2]),
        .I5(level_error_i_122_n_0),
        .O(level_error_i_103_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_104
       (.I0(rounded_q[27]),
        .I1(shift[3]),
        .I2(rounded_q[19]),
        .I3(shift[4]),
        .I4(shift[2]),
        .I5(level_error_i_123_n_0),
        .O(level_error_i_104_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_105
       (.I0(rounded_q[30]),
        .I1(shift[3]),
        .I2(rounded_q[22]),
        .I3(shift[4]),
        .I4(shift[2]),
        .I5(level_error_i_124_n_0),
        .O(level_error_i_105_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_106
       (.I0(rounded_q[28]),
        .I1(shift[3]),
        .I2(rounded_q[20]),
        .I3(shift[4]),
        .I4(shift[2]),
        .I5(level_error_i_125_n_0),
        .O(level_error_i_106_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_107
       (.I0(rounded_q[26]),
        .I1(shift[3]),
        .I2(rounded_q[18]),
        .I3(shift[4]),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_32_n_0 ),
        .O(level_error_i_107_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_108
       (.I0(rounded_q[25]),
        .I1(shift[3]),
        .I2(rounded_q[17]),
        .I3(shift[4]),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_36_n_0 ),
        .O(level_error_i_108_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_109
       (.I0(rounded_q[24]),
        .I1(shift[3]),
        .I2(rounded_q[16]),
        .I3(shift[4]),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_34_n_0 ),
        .O(level_error_i_109_n_0));
  LUT5 #(
    .INIT(32'h00000B08)) 
    level_error_i_11
       (.I0(rounded_q[2]),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(\p_1_out[6]_i_5_n_0 ),
        .I3(rounded_q[6]),
        .I4(\p_1_out[6]_i_6_n_0 ),
        .O(level_error_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    level_error_i_110
       (.I0(level_error_i_123_n_0),
        .I1(shift[2]),
        .I2(\p_1_out[1]_i_38_n_0 ),
        .O(level_error_i_110_n_0));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    level_error_i_111
       (.I0(\p_1_out[1]_i_32_n_0 ),
        .I1(shift[2]),
        .I2(\p_1_out[1]_i_33_n_0 ),
        .O(level_error_i_111_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_112
       (.I0(level_error_i_123_n_0),
        .I1(\p_1_out[1]_i_38_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_36_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_37_n_0 ),
        .O(level_error_i_112_n_0));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    level_error_i_113
       (.I0(rounded_q[27]),
        .I1(shift[2]),
        .I2(rounded_q[31]),
        .I3(shift[3]),
        .I4(rounded_q[23]),
        .I5(shift[4]),
        .O(level_error_i_113_n_0));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    level_error_i_114
       (.I0(rounded_q[26]),
        .I1(shift[2]),
        .I2(rounded_q[30]),
        .I3(shift[3]),
        .I4(rounded_q[22]),
        .I5(shift[4]),
        .O(level_error_i_114_n_0));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    level_error_i_115
       (.I0(rounded_q[25]),
        .I1(shift[2]),
        .I2(rounded_q[29]),
        .I3(shift[3]),
        .I4(rounded_q[21]),
        .I5(shift[4]),
        .O(level_error_i_115_n_0));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    level_error_i_116
       (.I0(rounded_q[24]),
        .I1(shift[2]),
        .I2(rounded_q[28]),
        .I3(shift[3]),
        .I4(rounded_q[20]),
        .I5(shift[4]),
        .O(level_error_i_116_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_117
       (.I0(rounded_q[31]),
        .I1(shift[3]),
        .I2(rounded_q[23]),
        .I3(shift[4]),
        .I4(shift[2]),
        .I5(level_error_i_126_n_0),
        .O(level_error_i_117_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_118
       (.I0(rounded_q[25]),
        .I1(rounded_q[9]),
        .I2(shift[3]),
        .I3(rounded_q[17]),
        .I4(shift[4]),
        .I5(rounded_q[1]),
        .O(level_error_i_118_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_119
       (.I0(rounded_q[1]),
        .I1(rounded_q[17]),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[9]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .I5(rounded_q[25]),
        .O(level_error_i_119_n_0));
  LUT5 #(
    .INIT(32'hFFFFF4F7)) 
    level_error_i_12
       (.I0(rounded_q[0]),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[4]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_120
       (.I0(rounded_q[5]),
        .I1(rounded_q[21]),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[13]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .I5(rounded_q[29]),
        .O(level_error_i_120_n_0));
  LUT4 #(
    .INIT(16'h00B8)) 
    level_error_i_121
       (.I0(rounded_q[0]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[8]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_121_n_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    level_error_i_122
       (.I0(rounded_q[25]),
        .I1(shift[3]),
        .I2(rounded_q[17]),
        .I3(shift[4]),
        .O(level_error_i_122_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    level_error_i_123
       (.I0(rounded_q[23]),
        .I1(shift[3]),
        .I2(rounded_q[31]),
        .I3(shift[4]),
        .I4(rounded_q[15]),
        .O(level_error_i_123_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    level_error_i_124
       (.I0(rounded_q[26]),
        .I1(shift[3]),
        .I2(rounded_q[18]),
        .I3(shift[4]),
        .O(level_error_i_124_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    level_error_i_125
       (.I0(rounded_q[24]),
        .I1(shift[3]),
        .I2(rounded_q[16]),
        .I3(shift[4]),
        .O(level_error_i_125_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    level_error_i_126
       (.I0(rounded_q[27]),
        .I1(shift[3]),
        .I2(rounded_q[19]),
        .I3(shift[4]),
        .O(level_error_i_126_n_0));
  LUT6 #(
    .INIT(64'h22222222222222A2)) 
    level_error_i_13
       (.I0(level_error_i_28_n_0),
        .I1(\p_1_out[6]_i_7_n_0 ),
        .I2(level_error_i_29_n_0),
        .I3(level_error_i_30_n_0),
        .I4(level_error_i_31_n_0),
        .I5(level_error_i_32_n_0),
        .O(level_error_i_13_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFD00D)) 
    level_error_i_14
       (.I0(level_error_i_33_n_0),
        .I1(level_error_i_34_n_0),
        .I2(shift[1]),
        .I3(shift[0]),
        .I4(level_error_i_35_n_0),
        .I5(level_error_i_36_n_0),
        .O(level_error_i_14_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFBFBFBC8)) 
    level_error_i_15
       (.I0(level_error_i_37_n_0),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(level_error_i_38_n_0),
        .I3(level_error_i_39_n_0),
        .I4(level_error_i_40_n_0),
        .I5(level_error_i_41_n_0),
        .O(level_error_i_15_n_0));
  LUT6 #(
    .INIT(64'h4F4F4F4F4F4F4F44)) 
    level_error_i_16
       (.I0(level_error_i_3_n_0),
        .I1(shift[0]),
        .I2(level_error_i_42_n_0),
        .I3(level_error_i_43_n_0),
        .I4(level_error_i_38_n_0),
        .I5(\p_1_out[6]_i_4_n_0 ),
        .O(level_error_i_16_n_0));
  LUT6 #(
    .INIT(64'hFFFCFCFFDDFCFCDD)) 
    level_error_i_17
       (.I0(level_error_i_44_n_0),
        .I1(level_error_i_45_n_0),
        .I2(level_error_i_46_n_0),
        .I3(shift[1]),
        .I4(shift[0]),
        .I5(level_error_i_47_n_0),
        .O(level_error_i_17_n_0));
  LUT6 #(
    .INIT(64'h9999990999999999)) 
    level_error_i_18
       (.I0(shift[0]),
        .I1(shift[1]),
        .I2(level_error_i_48_n_0),
        .I3(level_error_i_31_n_0),
        .I4(level_error_i_30_n_0),
        .I5(level_error_i_49_n_0),
        .O(level_error_i_18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    level_error_i_19
       (.I0(shift[8]),
        .I1(shift[10]),
        .I2(shift[7]),
        .I3(shift[9]),
        .I4(shift[6]),
        .O(level_error_i_19_n_0));
  LUT5 #(
    .INIT(32'hFFFFFF0D)) 
    level_error_i_2
       (.I0(level_error_i_7_n_0),
        .I1(level_error_i_8_n_0),
        .I2(\p_1_out[1]_i_3_n_0 ),
        .I3(round_overflow_reg_n_0),
        .I4(round_error),
        .O(level_error_i_2_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    level_error_i_20
       (.I0(shift[8]),
        .I1(shift[9]),
        .I2(shift[6]),
        .I3(shift[7]),
        .O(level_error_i_20_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    level_error_i_23
       (.I0(data1[20]),
        .I1(data1[17]),
        .I2(data1[31]),
        .I3(data1[9]),
        .O(level_error_i_23_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    level_error_i_24
       (.I0(data1[30]),
        .I1(data1[24]),
        .I2(data1[29]),
        .I3(data1[26]),
        .O(level_error_i_24_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    level_error_i_25
       (.I0(data1[22]),
        .I1(data1[21]),
        .I2(data1[14]),
        .I3(data1[16]),
        .I4(data1[12]),
        .I5(data1[13]),
        .O(level_error_i_25_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    level_error_i_26
       (.I0(data1[15]),
        .I1(data1[10]),
        .I2(data1[19]),
        .I3(data1[11]),
        .O(level_error_i_26_n_0));
  LUT6 #(
    .INIT(64'hF3F2F0F2FFFEFCFE)) 
    level_error_i_28
       (.I0(level_error_i_74_n_0),
        .I1(shift[1]),
        .I2(shift[0]),
        .I3(shift[2]),
        .I4(level_error_i_75_n_0),
        .I5(level_error_i_76_n_0),
        .O(level_error_i_28_n_0));
  LUT6 #(
    .INIT(64'h0001000000000000)) 
    level_error_i_29
       (.I0(level_error_i_47_n_0),
        .I1(level_error_i_77_n_0),
        .I2(level_error_i_78_n_0),
        .I3(level_error_i_34_n_0),
        .I4(level_error_i_44_n_0),
        .I5(level_error_i_33_n_0),
        .O(level_error_i_29_n_0));
  LUT4 #(
    .INIT(16'hEB28)) 
    level_error_i_3
       (.I0(level_error_i_9_n_0),
        .I1(shift[1]),
        .I2(shift[0]),
        .I3(level_error_i_10_n_0),
        .O(level_error_i_3_n_0));
  LUT5 #(
    .INIT(32'hEEEB2228)) 
    level_error_i_30
       (.I0(level_error_i_40_n_0),
        .I1(shift[2]),
        .I2(shift[0]),
        .I3(shift[1]),
        .I4(level_error_i_79_n_0),
        .O(level_error_i_30_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'hEEEB2228)) 
    level_error_i_31
       (.I0(level_error_i_39_n_0),
        .I1(shift[2]),
        .I2(shift[0]),
        .I3(shift[1]),
        .I4(level_error_i_80_n_0),
        .O(level_error_i_31_n_0));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    level_error_i_32
       (.I0(rounded_q[5]),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(rounded_q[1]),
        .I3(\p_1_out[6]_i_6_n_0 ),
        .I4(rounded_q[9]),
        .I5(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_32_n_0));
  LUT5 #(
    .INIT(32'hEEEB2228)) 
    level_error_i_33
       (.I0(level_error_i_81_n_0),
        .I1(shift[2]),
        .I2(shift[0]),
        .I3(shift[1]),
        .I4(level_error_i_82_n_0),
        .O(level_error_i_33_n_0));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    level_error_i_34
       (.I0(rounded_q[7]),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(rounded_q[3]),
        .I3(\p_1_out[6]_i_6_n_0 ),
        .I4(rounded_q[11]),
        .I5(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_34_n_0));
  LUT6 #(
    .INIT(64'hFF00FEFEFFFFFEFE)) 
    level_error_i_35
       (.I0(level_error_i_32_n_0),
        .I1(level_error_i_78_n_0),
        .I2(level_error_i_46_n_0),
        .I3(level_error_i_11_n_0),
        .I4(\p_1_out[6]_i_7_n_0 ),
        .I5(level_error_i_10_n_0),
        .O(level_error_i_35_n_0));
  LUT6 #(
    .INIT(64'hEEF0F0EEEEFFFFEE)) 
    level_error_i_36
       (.I0(level_error_i_77_n_0),
        .I1(level_error_i_83_n_0),
        .I2(level_error_i_84_n_0),
        .I3(shift[0]),
        .I4(shift[1]),
        .I5(level_error_i_48_n_0),
        .O(level_error_i_36_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    level_error_i_37
       (.I0(rounded_q[5]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[13]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_37_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    level_error_i_38
       (.I0(rounded_q[10]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[2]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[18]),
        .O(level_error_i_38_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    level_error_i_39
       (.I0(rounded_q[14]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[6]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[22]),
        .O(level_error_i_39_n_0));
  LUT4 #(
    .INIT(16'h5CC5)) 
    level_error_i_4
       (.I0(level_error_i_11_n_0),
        .I1(level_error_i_12_n_0),
        .I2(shift[1]),
        .I3(shift[0]),
        .O(level_error_i_4_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    level_error_i_40
       (.I0(rounded_q[9]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[1]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[17]),
        .O(level_error_i_40_n_0));
  LUT6 #(
    .INIT(64'hAFAFFEAEAAAAFEAE)) 
    level_error_i_41
       (.I0(level_error_i_85_n_0),
        .I1(rounded_q[16]),
        .I2(\p_1_out[6]_i_5_n_0 ),
        .I3(rounded_q[0]),
        .I4(\p_1_out[6]_i_6_n_0 ),
        .I5(rounded_q[8]),
        .O(level_error_i_41_n_0));
  LUT6 #(
    .INIT(64'h00000000CDFD0000)) 
    level_error_i_42
       (.I0(rounded_q[12]),
        .I1(\p_1_out[6]_i_5_n_0 ),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[4]),
        .I4(\p_1_out[6]_i_4_n_0 ),
        .I5(level_error_i_86_n_0),
        .O(level_error_i_42_n_0));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    level_error_i_43
       (.I0(rounded_q[12]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[4]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[20]),
        .O(level_error_i_43_n_0));
  LUT5 #(
    .INIT(32'h1114DDD7)) 
    level_error_i_44
       (.I0(level_error_i_87_n_0),
        .I1(shift[2]),
        .I2(shift[0]),
        .I3(shift[1]),
        .I4(level_error_i_88_n_0),
        .O(level_error_i_44_n_0));
  LUT6 #(
    .INIT(64'hFFFB0000FFFBFFFB)) 
    level_error_i_45
       (.I0(level_error_i_79_n_0),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(level_error_i_89_n_0),
        .I3(level_error_i_43_n_0),
        .I4(level_error_i_90_n_0),
        .I5(level_error_i_81_n_0),
        .O(level_error_i_45_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_46
       (.I0(rounded_q[1]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[9]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(\p_1_out[6]_i_4_n_0 ),
        .I5(level_error_i_37_n_0),
        .O(level_error_i_46_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_47
       (.I0(rounded_q[3]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[11]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(\p_1_out[6]_i_4_n_0 ),
        .I5(level_error_i_91_n_0),
        .O(level_error_i_47_n_0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h8882BBBE)) 
    level_error_i_48
       (.I0(level_error_i_75_n_0),
        .I1(shift[2]),
        .I2(shift[0]),
        .I3(shift[1]),
        .I4(level_error_i_88_n_0),
        .O(level_error_i_48_n_0));
  LUT6 #(
    .INIT(64'h00000000540157FD)) 
    level_error_i_49
       (.I0(level_error_i_92_n_0),
        .I1(shift[1]),
        .I2(shift[0]),
        .I3(shift[2]),
        .I4(level_error_i_80_n_0),
        .I5(level_error_i_84_n_0),
        .O(level_error_i_49_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    level_error_i_5
       (.I0(level_error_i_13_n_0),
        .I1(level_error_i_14_n_0),
        .I2(level_error_i_15_n_0),
        .I3(level_error_i_16_n_0),
        .I4(level_error_i_17_n_0),
        .I5(level_error_i_18_n_0),
        .O(level_error_i_5_n_0));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    level_error_i_50
       (.I0(shift[3]),
        .I1(rounded_q[31]),
        .I2(shift[4]),
        .I3(shift[1]),
        .I4(shift[0]),
        .I5(shift[2]),
        .O(p_1_in__1[31]));
  LUT5 #(
    .INIT(32'h04FF0400)) 
    level_error_i_51
       (.I0(shift[2]),
        .I1(level_error_i_93_n_0),
        .I2(shift[1]),
        .I3(shift[0]),
        .I4(level_error_i_94_n_0),
        .O(p_1_in__1[30]));
  LUT3 #(
    .INIT(8'hB8)) 
    level_error_i_52
       (.I0(level_error_i_94_n_0),
        .I1(shift[0]),
        .I2(level_error_i_95_n_0),
        .O(p_1_in__1[29]));
  LUT3 #(
    .INIT(8'hB8)) 
    level_error_i_53
       (.I0(level_error_i_95_n_0),
        .I1(shift[0]),
        .I2(level_error_i_96_n_0),
        .O(p_1_in__1[28]));
  LUT3 #(
    .INIT(8'hB8)) 
    level_error_i_54
       (.I0(level_error_i_96_n_0),
        .I1(shift[0]),
        .I2(level_error_i_97_n_0),
        .O(p_1_in__1[27]));
  LUT3 #(
    .INIT(8'hB8)) 
    level_error_i_55
       (.I0(level_error_i_97_n_0),
        .I1(shift[0]),
        .I2(level_error_i_98_n_0),
        .O(p_1_in__1[26]));
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    level_error_i_56
       (.I0(level_error_i_99_n_0),
        .I1(shift[1]),
        .I2(level_error_i_100_n_0),
        .I3(level_error_i_98_n_0),
        .I4(shift[0]),
        .O(p_1_in__1[25]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_57
       (.I0(level_error_i_99_n_0),
        .I1(level_error_i_100_n_0),
        .I2(shift[0]),
        .I3(level_error_i_101_n_0),
        .I4(shift[1]),
        .I5(level_error_i_102_n_0),
        .O(p_1_in__1[24]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    level_error_i_58
       (.I0(level_error_i_103_n_0),
        .I1(shift[1]),
        .I2(level_error_i_104_n_0),
        .I3(level_error_i_105_n_0),
        .I4(level_error_i_106_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[15]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    level_error_i_59
       (.I0(level_error_i_106_n_0),
        .I1(shift[1]),
        .I2(level_error_i_107_n_0),
        .I3(level_error_i_103_n_0),
        .I4(level_error_i_104_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[14]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h44000003)) 
    level_error_i_6
       (.I0(level_error_i_19_n_0),
        .I1(shift[10]),
        .I2(level_error_i_20_n_0),
        .I3(shift[5]),
        .I4(\p_1_out[0]_i_2_n_0 ),
        .O(level_error_i_6_n_0));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    level_error_i_60
       (.I0(level_error_i_104_n_0),
        .I1(shift[1]),
        .I2(level_error_i_108_n_0),
        .I3(level_error_i_106_n_0),
        .I4(level_error_i_107_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[13]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    level_error_i_61
       (.I0(level_error_i_107_n_0),
        .I1(shift[1]),
        .I2(level_error_i_109_n_0),
        .I3(level_error_i_104_n_0),
        .I4(level_error_i_108_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[12]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    level_error_i_62
       (.I0(level_error_i_108_n_0),
        .I1(shift[1]),
        .I2(level_error_i_110_n_0),
        .I3(level_error_i_107_n_0),
        .I4(level_error_i_109_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[11]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    level_error_i_63
       (.I0(level_error_i_109_n_0),
        .I1(shift[1]),
        .I2(level_error_i_111_n_0),
        .I3(level_error_i_108_n_0),
        .I4(level_error_i_110_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[10]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    level_error_i_64
       (.I0(level_error_i_109_n_0),
        .I1(shift[1]),
        .I2(level_error_i_111_n_0),
        .I3(shift[0]),
        .I4(level_error_i_112_n_0),
        .O(p_1_in__1[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    level_error_i_65
       (.I0(level_error_i_112_n_0),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_17_n_0 ),
        .O(p_1_in__1[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_66
       (.I0(level_error_i_101_n_0),
        .I1(level_error_i_102_n_0),
        .I2(shift[0]),
        .I3(level_error_i_100_n_0),
        .I4(shift[1]),
        .I5(level_error_i_113_n_0),
        .O(p_1_in__1[23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_67
       (.I0(level_error_i_100_n_0),
        .I1(level_error_i_113_n_0),
        .I2(shift[0]),
        .I3(level_error_i_102_n_0),
        .I4(shift[1]),
        .I5(level_error_i_114_n_0),
        .O(p_1_in__1[22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_68
       (.I0(level_error_i_102_n_0),
        .I1(level_error_i_114_n_0),
        .I2(shift[0]),
        .I3(level_error_i_113_n_0),
        .I4(shift[1]),
        .I5(level_error_i_115_n_0),
        .O(p_1_in__1[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    level_error_i_69
       (.I0(level_error_i_113_n_0),
        .I1(level_error_i_115_n_0),
        .I2(shift[0]),
        .I3(level_error_i_114_n_0),
        .I4(shift[1]),
        .I5(level_error_i_116_n_0),
        .O(p_1_in__1[20]));
  LUT5 #(
    .INIT(32'h00000001)) 
    level_error_i_7
       (.I0(data1[25]),
        .I1(data1[8]),
        .I2(data1[27]),
        .I3(level_error_i_23_n_0),
        .I4(level_error_i_24_n_0),
        .O(level_error_i_7_n_0));
  LUT6 #(
    .INIT(64'hB8B8B8B8FF33CC00)) 
    level_error_i_70
       (.I0(level_error_i_114_n_0),
        .I1(shift[1]),
        .I2(level_error_i_116_n_0),
        .I3(level_error_i_115_n_0),
        .I4(level_error_i_117_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[19]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    level_error_i_71
       (.I0(level_error_i_116_n_0),
        .I1(shift[1]),
        .I2(level_error_i_105_n_0),
        .I3(level_error_i_115_n_0),
        .I4(level_error_i_117_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[18]));
  LUT6 #(
    .INIT(64'hB8B8B8B8FF33CC00)) 
    level_error_i_72
       (.I0(level_error_i_116_n_0),
        .I1(shift[1]),
        .I2(level_error_i_105_n_0),
        .I3(level_error_i_117_n_0),
        .I4(level_error_i_103_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[17]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    level_error_i_73
       (.I0(level_error_i_105_n_0),
        .I1(shift[1]),
        .I2(level_error_i_106_n_0),
        .I3(level_error_i_117_n_0),
        .I4(level_error_i_103_n_0),
        .I5(shift[0]),
        .O(p_1_in__1[16]));
  LUT6 #(
    .INIT(64'h50505F5F303F303F)) 
    level_error_i_74
       (.I0(rounded_q[7]),
        .I1(rounded_q[23]),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[31]),
        .I4(rounded_q[15]),
        .I5(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_74_n_0));
  LUT6 #(
    .INIT(64'h5050303F5F5F303F)) 
    level_error_i_75
       (.I0(rounded_q[3]),
        .I1(rounded_q[19]),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[27]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .I5(rounded_q[11]),
        .O(level_error_i_75_n_0));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    level_error_i_76
       (.I0(\p_1_out[1]_i_39_n_0 ),
        .I1(shift[2]),
        .I2(level_error_i_118_n_0),
        .O(level_error_i_76_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_77
       (.I0(rounded_q[2]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[10]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(\p_1_out[6]_i_4_n_0 ),
        .I5(level_error_i_86_n_0),
        .O(level_error_i_77_n_0));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    level_error_i_78
       (.I0(rounded_q[4]),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(rounded_q[0]),
        .I3(\p_1_out[6]_i_6_n_0 ),
        .I4(rounded_q[8]),
        .I5(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_78_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    level_error_i_79
       (.I0(rounded_q[13]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[5]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[21]),
        .O(level_error_i_79_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    level_error_i_8
       (.I0(level_error_i_25_n_0),
        .I1(level_error_i_26_n_0),
        .I2(data1[28]),
        .I3(data1[18]),
        .I4(data1[23]),
        .I5(data1[7]),
        .O(level_error_i_8_n_0));
  LUT6 #(
    .INIT(64'hF0FFF000AACCAACC)) 
    level_error_i_80
       (.I0(rounded_q[10]),
        .I1(rounded_q[26]),
        .I2(rounded_q[2]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[18]),
        .I5(\p_1_out[6]_i_6_n_0 ),
        .O(level_error_i_80_n_0));
  LUT6 #(
    .INIT(64'h55335533000FFF0F)) 
    level_error_i_81
       (.I0(rounded_q[0]),
        .I1(rounded_q[16]),
        .I2(rounded_q[24]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[8]),
        .I5(\p_1_out[6]_i_6_n_0 ),
        .O(level_error_i_81_n_0));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    level_error_i_82
       (.I0(rounded_q[4]),
        .I1(rounded_q[20]),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[12]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .I5(rounded_q[28]),
        .O(level_error_i_82_n_0));
  LUT5 #(
    .INIT(32'hEEEB2228)) 
    level_error_i_83
       (.I0(level_error_i_119_n_0),
        .I1(shift[2]),
        .I2(shift[0]),
        .I3(shift[1]),
        .I4(level_error_i_120_n_0),
        .O(level_error_i_83_n_0));
  LUT6 #(
    .INIT(64'hFFFF0B0800000B08)) 
    level_error_i_84
       (.I0(rounded_q[4]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(\p_1_out[6]_i_5_n_0 ),
        .I3(rounded_q[12]),
        .I4(\p_1_out[6]_i_4_n_0 ),
        .I5(level_error_i_121_n_0),
        .O(level_error_i_84_n_0));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    level_error_i_85
       (.I0(rounded_q[7]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[15]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(\p_1_out[6]_i_4_n_0 ),
        .I5(level_error_i_87_n_0),
        .O(level_error_i_85_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    level_error_i_86
       (.I0(rounded_q[6]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[14]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_86_n_0));
  LUT5 #(
    .INIT(32'h33B800B8)) 
    level_error_i_87
       (.I0(rounded_q[11]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[19]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[3]),
        .O(level_error_i_87_n_0));
  LUT6 #(
    .INIT(64'h8F808F8F8F808080)) 
    level_error_i_88
       (.I0(shift[4]),
        .I1(rounded_q[15]),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[7]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .I5(rounded_q[23]),
        .O(level_error_i_88_n_0));
  LUT6 #(
    .INIT(64'h8888888000000004)) 
    level_error_i_89
       (.I0(shift[4]),
        .I1(rounded_q[6]),
        .I2(shift[2]),
        .I3(shift[0]),
        .I4(shift[1]),
        .I5(shift[3]),
        .O(level_error_i_89_n_0));
  LUT5 #(
    .INIT(32'hFFFFF4F7)) 
    level_error_i_9
       (.I0(rounded_q[1]),
        .I1(\p_1_out[6]_i_4_n_0 ),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[5]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_9_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFAAAAEFEA)) 
    level_error_i_90
       (.I0(level_error_i_119_n_0),
        .I1(rounded_q[2]),
        .I2(\p_1_out[6]_i_6_n_0 ),
        .I3(rounded_q[10]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .I5(\p_1_out[6]_i_4_n_0 ),
        .O(level_error_i_90_n_0));
  LUT4 #(
    .INIT(16'h00B8)) 
    level_error_i_91
       (.I0(rounded_q[7]),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[15]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .O(level_error_i_91_n_0));
  LUT6 #(
    .INIT(64'hF0FFF000AACCAACC)) 
    level_error_i_92
       (.I0(rounded_q[14]),
        .I1(rounded_q[30]),
        .I2(rounded_q[6]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(rounded_q[22]),
        .I5(\p_1_out[6]_i_6_n_0 ),
        .O(level_error_i_92_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h04)) 
    level_error_i_93
       (.I0(shift[4]),
        .I1(rounded_q[31]),
        .I2(shift[3]),
        .O(level_error_i_93_n_0));
  LUT5 #(
    .INIT(32'h00000010)) 
    level_error_i_94
       (.I0(shift[2]),
        .I1(shift[4]),
        .I2(rounded_q[30]),
        .I3(shift[3]),
        .I4(shift[1]),
        .O(level_error_i_94_n_0));
  LUT6 #(
    .INIT(64'h0000000000000B08)) 
    level_error_i_95
       (.I0(rounded_q[31]),
        .I1(shift[1]),
        .I2(shift[3]),
        .I3(rounded_q[29]),
        .I4(shift[4]),
        .I5(shift[2]),
        .O(level_error_i_95_n_0));
  LUT6 #(
    .INIT(64'h0000000000000B08)) 
    level_error_i_96
       (.I0(rounded_q[30]),
        .I1(shift[1]),
        .I2(shift[3]),
        .I3(rounded_q[28]),
        .I4(shift[4]),
        .I5(shift[2]),
        .O(level_error_i_96_n_0));
  LUT6 #(
    .INIT(64'h0004FFFF00040000)) 
    level_error_i_97
       (.I0(shift[3]),
        .I1(rounded_q[29]),
        .I2(shift[4]),
        .I3(shift[2]),
        .I4(shift[1]),
        .I5(level_error_i_99_n_0),
        .O(level_error_i_97_n_0));
  LUT6 #(
    .INIT(64'h0004FFFF00040000)) 
    level_error_i_98
       (.I0(shift[3]),
        .I1(rounded_q[28]),
        .I2(shift[4]),
        .I3(shift[2]),
        .I4(shift[1]),
        .I5(level_error_i_101_n_0),
        .O(level_error_i_98_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'h00000B08)) 
    level_error_i_99
       (.I0(rounded_q[31]),
        .I1(shift[2]),
        .I2(shift[4]),
        .I3(rounded_q[27]),
        .I4(shift[3]),
        .O(level_error_i_99_n_0));
  FDRE level_error_reg
       (.C(clk),
        .CE(level_sign),
        .D(level_error0),
        .Q(level_error),
        .R(out_valid_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 level_error_reg_i_21
       (.CI(level_error_reg_i_27_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_level_error_reg_i_21_CO_UNCONNECTED[7],level_error_reg_i_21_n_1,level_error_reg_i_21_n_2,level_error_reg_i_21_n_3,level_error_reg_i_21_n_4,level_error_reg_i_21_n_5,level_error_reg_i_21_n_6,level_error_reg_i_21_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(data1[31:24]),
        .S(p_1_in__1[31:24]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 level_error_reg_i_22
       (.CI(\p_1_out[1]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({level_error_reg_i_22_n_0,level_error_reg_i_22_n_1,level_error_reg_i_22_n_2,level_error_reg_i_22_n_3,level_error_reg_i_22_n_4,level_error_reg_i_22_n_5,level_error_reg_i_22_n_6,level_error_reg_i_22_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(data1[15:8]),
        .S(p_1_in__1[15:8]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 level_error_reg_i_27
       (.CI(level_error_reg_i_22_n_0),
        .CI_TOP(1'b0),
        .CO({level_error_reg_i_27_n_0,level_error_reg_i_27_n_1,level_error_reg_i_27_n_2,level_error_reg_i_27_n_3,level_error_reg_i_27_n_4,level_error_reg_i_27_n_5,level_error_reg_i_27_n_6,level_error_reg_i_27_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(data1[23:16]),
        .S(p_1_in__1[23:16]));
  FDRE level_last_reg
       (.C(clk),
        .CE(level_sign),
        .D(round_last),
        .Q(level_last),
        .R(out_valid_i_1_n_0));
  LUT5 #(
    .INIT(32'hF7FF0000)) 
    level_sign_i_1
       (.I0(level_valid),
        .I1(out_valid),
        .I2(out_ready),
        .I3(rom_valid),
        .I4(round_valid),
        .O(level_sign));
  FDRE level_sign_reg
       (.C(clk),
        .CE(level_sign),
        .D(round_sign),
        .Q(level_sign_reg_n_0),
        .R(out_valid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT5 #(
    .INIT(32'hAEAAAAAA)) 
    level_valid_i_1
       (.I0(round_valid),
        .I1(rom_valid),
        .I2(out_ready),
        .I3(out_valid),
        .I4(level_valid),
        .O(level_valid_i_1_n_0));
  FDRE level_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(level_valid_i_1_n_0),
        .Q(level_valid),
        .R(out_valid_i_1_n_0));
  FDRE \operand_bank_reg[0] 
       (.C(clk),
        .CE(operand_power),
        .D(in_bank[0]),
        .Q(operand_bank[0]),
        .R(out_valid_i_1_n_0));
  FDRE \operand_bank_reg[1] 
       (.C(clk),
        .CE(operand_power),
        .D(in_bank[1]),
        .Q(operand_bank[1]),
        .R(out_valid_i_1_n_0));
  FDRE \operand_bank_reg[2] 
       (.C(clk),
        .CE(operand_power),
        .D(in_bank[2]),
        .Q(operand_bank[2]),
        .R(out_valid_i_1_n_0));
  FDRE \operand_bank_reg[3] 
       (.C(clk),
        .CE(operand_power),
        .D(in_bank[3]),
        .Q(operand_bank[3]),
        .R(out_valid_i_1_n_0));
  FDRE \operand_bank_reg[4] 
       (.C(clk),
        .CE(operand_power),
        .D(in_bank[4]),
        .Q(operand_bank[4]),
        .R(out_valid_i_1_n_0));
  FDRE \operand_bank_reg[5] 
       (.C(clk),
        .CE(operand_power),
        .D(in_bank[5]),
        .Q(operand_bank[5]),
        .R(out_valid_i_1_n_0));
  FDRE \operand_bank_reg[6] 
       (.C(clk),
        .CE(operand_power),
        .D(in_bank[6]),
        .Q(operand_bank[6]),
        .R(out_valid_i_1_n_0));
  FDRE \operand_bank_reg[7] 
       (.C(clk),
        .CE(operand_power),
        .D(in_bank[7]),
        .Q(operand_bank[7]),
        .R(out_valid_i_1_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    operand_error_i_1
       (.I0(operand_error_i_2_n_0),
        .I1(operand_error_i_3_n_0),
        .I2(in_error),
        .I3(operand_error_i_4_n_0),
        .O(operand_error0));
  LUT6 #(
    .INIT(64'hFFFF981098109810)) 
    operand_error_i_2
       (.I0(in_scale[24]),
        .I1(in_scale[23]),
        .I2(operand_error_i_5_n_0),
        .I3(operand_error_i_6_n_0),
        .I4(in_bank[7]),
        .I5(in_bank[6]),
        .O(operand_error_i_2_n_0));
  LUT6 #(
    .INIT(64'hFFFF8080FF808080)) 
    operand_error_i_3
       (.I0(in_value[8]),
        .I1(in_value[7]),
        .I2(operand_error_i_7_n_0),
        .I3(in_bank[5]),
        .I4(in_bank[7]),
        .I5(in_bank[4]),
        .O(operand_error_i_3_n_0));
  LUT6 #(
    .INIT(64'hFFFFF0F0FFFEF0F0)) 
    operand_error_i_4
       (.I0(in_bank[0]),
        .I1(in_bank[3]),
        .I2(in_scale[31]),
        .I3(in_bank[2]),
        .I4(in_bank[7]),
        .I5(in_bank[1]),
        .O(operand_error_i_4_n_0));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    operand_error_i_5
       (.I0(in_scale[27]),
        .I1(in_scale[28]),
        .I2(in_scale[25]),
        .I3(in_scale[26]),
        .I4(in_scale[30]),
        .I5(in_scale[29]),
        .O(operand_error_i_5_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    operand_error_i_6
       (.I0(in_scale[27]),
        .I1(in_scale[28]),
        .I2(in_scale[25]),
        .I3(in_scale[26]),
        .I4(in_scale[30]),
        .I5(in_scale[29]),
        .O(operand_error_i_6_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    operand_error_i_7
       (.I0(in_value[11]),
        .I1(in_value[12]),
        .I2(in_value[9]),
        .I3(in_value[10]),
        .I4(in_value[14]),
        .I5(in_value[13]),
        .O(operand_error_i_7_n_0));
  FDRE operand_error_reg
       (.C(clk),
        .CE(operand_power),
        .D(operand_error0),
        .Q(operand_error),
        .R(out_valid_i_1_n_0));
  FDRE operand_last_reg
       (.C(clk),
        .CE(operand_power),
        .D(in_last),
        .Q(operand_last),
        .R(out_valid_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    \operand_power[7]_i_10 
       (.I0(in_scale[25]),
        .I1(in_scale[26]),
        .I2(in_value[10]),
        .O(\operand_power[7]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \operand_power[7]_i_11 
       (.I0(in_scale[25]),
        .I1(in_value[9]),
        .O(\operand_power[7]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \operand_power[7]_i_12 
       (.I0(in_value[8]),
        .I1(in_scale[24]),
        .O(\operand_power[7]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h51AE)) 
    \operand_power[7]_i_13 
       (.I0(in_value[7]),
        .I1(\operand_power[7]_i_14_n_0 ),
        .I2(in_value[8]),
        .I3(in_scale[23]),
        .O(\operand_power[7]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \operand_power[7]_i_14 
       (.I0(in_value[11]),
        .I1(in_value[12]),
        .I2(in_value[9]),
        .I3(in_value[10]),
        .I4(in_value[14]),
        .I5(in_value[13]),
        .O(\operand_power[7]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \operand_power[7]_i_2 
       (.I0(in_value[13]),
        .I1(in_scale[29]),
        .O(\operand_power[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \operand_power[7]_i_3 
       (.I0(in_value[12]),
        .I1(in_scale[28]),
        .O(\operand_power[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \operand_power[7]_i_4 
       (.I0(in_scale[28]),
        .I1(in_value[12]),
        .O(\operand_power[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \operand_power[7]_i_5 
       (.I0(in_value[10]),
        .I1(in_scale[26]),
        .O(\operand_power[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h1EE1)) 
    \operand_power[7]_i_6 
       (.I0(in_scale[29]),
        .I1(in_value[13]),
        .I2(in_scale[30]),
        .I3(in_value[14]),
        .O(\operand_power[7]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h1EE1)) 
    \operand_power[7]_i_7 
       (.I0(in_scale[28]),
        .I1(in_value[12]),
        .I2(in_scale[29]),
        .I3(in_value[13]),
        .O(\operand_power[7]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h6999)) 
    \operand_power[7]_i_8 
       (.I0(in_scale[28]),
        .I1(in_value[12]),
        .I2(in_scale[27]),
        .I3(in_value[11]),
        .O(\operand_power[7]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \operand_power[7]_i_9 
       (.I0(in_scale[26]),
        .I1(in_value[10]),
        .I2(in_scale[27]),
        .I3(in_value[11]),
        .O(\operand_power[7]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \operand_power[9]_i_2 
       (.I0(in_value[14]),
        .I1(in_scale[30]),
        .O(\operand_power[9]_i_2_n_0 ));
  FDRE \operand_power_reg[0] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[0]),
        .Q(\operand_power_reg_n_0_[0] ),
        .R(out_valid_i_1_n_0));
  FDRE \operand_power_reg[1] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[1]),
        .Q(\operand_power_reg_n_0_[1] ),
        .R(out_valid_i_1_n_0));
  FDRE \operand_power_reg[2] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[2]),
        .Q(\operand_power_reg_n_0_[2] ),
        .R(out_valid_i_1_n_0));
  FDRE \operand_power_reg[3] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[3]),
        .Q(\operand_power_reg_n_0_[3] ),
        .R(out_valid_i_1_n_0));
  FDRE \operand_power_reg[4] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[4]),
        .Q(\operand_power_reg_n_0_[4] ),
        .R(out_valid_i_1_n_0));
  FDRE \operand_power_reg[5] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[5]),
        .Q(\operand_power_reg_n_0_[5] ),
        .R(out_valid_i_1_n_0));
  FDRE \operand_power_reg[6] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[6]),
        .Q(\operand_power_reg_n_0_[6] ),
        .R(out_valid_i_1_n_0));
  FDRE \operand_power_reg[7] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[7]),
        .Q(\operand_power_reg_n_0_[7] ),
        .R(out_valid_i_1_n_0));
  CARRY8 \operand_power_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\operand_power_reg[7]_i_1_n_0 ,\operand_power_reg[7]_i_1_n_1 ,\operand_power_reg[7]_i_1_n_2 ,\operand_power_reg[7]_i_1_n_3 ,\operand_power_reg[7]_i_1_n_4 ,\operand_power_reg[7]_i_1_n_5 ,\operand_power_reg[7]_i_1_n_6 ,\operand_power_reg[7]_i_1_n_7 }),
        .DI({\operand_power[7]_i_2_n_0 ,\operand_power[7]_i_3_n_0 ,\operand_power[7]_i_4_n_0 ,\operand_power[7]_i_5_n_0 ,in_scale[25],in_value[9:8],in_scale[23]}),
        .O(operand_power0[7:0]),
        .S({\operand_power[7]_i_6_n_0 ,\operand_power[7]_i_7_n_0 ,\operand_power[7]_i_8_n_0 ,\operand_power[7]_i_9_n_0 ,\operand_power[7]_i_10_n_0 ,\operand_power[7]_i_11_n_0 ,\operand_power[7]_i_12_n_0 ,\operand_power[7]_i_13_n_0 }));
  FDRE \operand_power_reg[8] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[8]),
        .Q(\operand_power_reg_n_0_[8] ),
        .R(out_valid_i_1_n_0));
  FDRE \operand_power_reg[9] 
       (.C(clk),
        .CE(operand_power),
        .D(operand_power0[9]),
        .Q(\operand_power_reg_n_0_[9] ),
        .R(out_valid_i_1_n_0));
  CARRY8 \operand_power_reg[9]_i_1 
       (.CI(\operand_power_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_operand_power_reg[9]_i_1_CO_UNCONNECTED [7:1],\operand_power_reg[9]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_operand_power_reg[9]_i_1_O_UNCONNECTED [7:2],operand_power0[9:8]}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\operand_power[9]_i_2_n_0 }));
  FDRE operand_sign_reg
       (.C(clk),
        .CE(operand_power),
        .D(in_value[15]),
        .Q(operand_sign_reg_n_0),
        .R(out_valid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'hAEAA)) 
    operand_valid_i_1
       (.I0(in_valid),
        .I1(operand_valid),
        .I2(p_7_in),
        .I3(product_valid),
        .O(operand_valid_i_1_n_0));
  FDRE operand_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(operand_valid_i_1_n_0),
        .Q(operand_valid),
        .R(out_valid_i_1_n_0));
  LUT5 #(
    .INIT(32'hD5D555D5)) 
    \out_coefficient[14]_i_1 
       (.I0(resetn),
        .I1(rom_valid),
        .I2(rom_error),
        .I3(out_valid),
        .I4(out_ready),
        .O(\out_coefficient[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hD000D0D0FFFFFFFF)) 
    \out_coefficient[15]_i_1 
       (.I0(out_valid),
        .I1(out_ready),
        .I2(rom_valid),
        .I3(rom_error),
        .I4(rom_sign_reg_n_0),
        .I5(resetn),
        .O(\out_coefficient[15]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[15]_i_10 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[8]),
        .O(\out_coefficient[15]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'h8A)) 
    \out_coefficient[15]_i_2 
       (.I0(rom_valid),
        .I1(out_ready),
        .I2(out_valid),
        .O(\out_coefficient[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[15]_i_4 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[14]),
        .O(\out_coefficient[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[15]_i_5 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[13]),
        .O(\out_coefficient[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[15]_i_6 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[12]),
        .O(\out_coefficient[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[15]_i_7 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[11]),
        .O(\out_coefficient[15]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[15]_i_8 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[10]),
        .O(\out_coefficient[15]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[15]_i_9 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[9]),
        .O(\out_coefficient[15]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[7]_i_2 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[7]),
        .O(\out_coefficient[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[7]_i_3 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[6]),
        .O(\out_coefficient[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[7]_i_4 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[5]),
        .O(\out_coefficient[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[7]_i_5 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[4]),
        .O(\out_coefficient[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[7]_i_6 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[3]),
        .O(\out_coefficient[7]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[7]_i_7 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[2]),
        .O(\out_coefficient[7]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_coefficient[7]_i_8 
       (.I0(rom_sign_reg_n_0),
        .I1(coefficient_q[1]),
        .O(\out_coefficient[7]_i_8_n_0 ));
  LUT1 #(
    .INIT(2'h2)) 
    \out_coefficient[7]_i_9 
       (.I0(coefficient_q[0]),
        .O(\out_coefficient[7]_i_9_n_0 ));
  FDRE \out_coefficient_reg[0] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[7]_i_1_n_15 ),
        .Q(out_coefficient[0]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[10] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[15]_i_3_n_13 ),
        .Q(out_coefficient[10]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[11] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[15]_i_3_n_12 ),
        .Q(out_coefficient[11]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[12] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[15]_i_3_n_11 ),
        .Q(out_coefficient[12]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[13] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[15]_i_3_n_10 ),
        .Q(out_coefficient[13]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[14] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[15]_i_3_n_9 ),
        .Q(out_coefficient[14]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[15] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[15]_i_3_n_8 ),
        .Q(out_coefficient[15]),
        .R(\out_coefficient[15]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \out_coefficient_reg[15]_i_3 
       (.CI(\out_coefficient_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_out_coefficient_reg[15]_i_3_CO_UNCONNECTED [7],\out_coefficient_reg[15]_i_3_n_1 ,\out_coefficient_reg[15]_i_3_n_2 ,\out_coefficient_reg[15]_i_3_n_3 ,\out_coefficient_reg[15]_i_3_n_4 ,\out_coefficient_reg[15]_i_3_n_5 ,\out_coefficient_reg[15]_i_3_n_6 ,\out_coefficient_reg[15]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\out_coefficient_reg[15]_i_3_n_8 ,\out_coefficient_reg[15]_i_3_n_9 ,\out_coefficient_reg[15]_i_3_n_10 ,\out_coefficient_reg[15]_i_3_n_11 ,\out_coefficient_reg[15]_i_3_n_12 ,\out_coefficient_reg[15]_i_3_n_13 ,\out_coefficient_reg[15]_i_3_n_14 ,\out_coefficient_reg[15]_i_3_n_15 }),
        .S({rom_sign_reg_n_0,\out_coefficient[15]_i_4_n_0 ,\out_coefficient[15]_i_5_n_0 ,\out_coefficient[15]_i_6_n_0 ,\out_coefficient[15]_i_7_n_0 ,\out_coefficient[15]_i_8_n_0 ,\out_coefficient[15]_i_9_n_0 ,\out_coefficient[15]_i_10_n_0 }));
  FDRE \out_coefficient_reg[1] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[7]_i_1_n_14 ),
        .Q(out_coefficient[1]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[2] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[7]_i_1_n_13 ),
        .Q(out_coefficient[2]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[3] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[7]_i_1_n_12 ),
        .Q(out_coefficient[3]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[4] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[7]_i_1_n_11 ),
        .Q(out_coefficient[4]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[5] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[7]_i_1_n_10 ),
        .Q(out_coefficient[5]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[6] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[7]_i_1_n_9 ),
        .Q(out_coefficient[6]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[7] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[7]_i_1_n_8 ),
        .Q(out_coefficient[7]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \out_coefficient_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\out_coefficient_reg[7]_i_1_n_0 ,\out_coefficient_reg[7]_i_1_n_1 ,\out_coefficient_reg[7]_i_1_n_2 ,\out_coefficient_reg[7]_i_1_n_3 ,\out_coefficient_reg[7]_i_1_n_4 ,\out_coefficient_reg[7]_i_1_n_5 ,\out_coefficient_reg[7]_i_1_n_6 ,\out_coefficient_reg[7]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,rom_sign_reg_n_0}),
        .O({\out_coefficient_reg[7]_i_1_n_8 ,\out_coefficient_reg[7]_i_1_n_9 ,\out_coefficient_reg[7]_i_1_n_10 ,\out_coefficient_reg[7]_i_1_n_11 ,\out_coefficient_reg[7]_i_1_n_12 ,\out_coefficient_reg[7]_i_1_n_13 ,\out_coefficient_reg[7]_i_1_n_14 ,\out_coefficient_reg[7]_i_1_n_15 }),
        .S({\out_coefficient[7]_i_2_n_0 ,\out_coefficient[7]_i_3_n_0 ,\out_coefficient[7]_i_4_n_0 ,\out_coefficient[7]_i_5_n_0 ,\out_coefficient[7]_i_6_n_0 ,\out_coefficient[7]_i_7_n_0 ,\out_coefficient[7]_i_8_n_0 ,\out_coefficient[7]_i_9_n_0 }));
  FDRE \out_coefficient_reg[8] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[15]_i_3_n_15 ),
        .Q(out_coefficient[8]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_coefficient_reg[9] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_coefficient_reg[15]_i_3_n_14 ),
        .Q(out_coefficient[9]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE out_error_reg
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(rom_error),
        .Q(out_error),
        .R(out_valid_i_1_n_0));
  FDRE out_last_reg
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(rom_last),
        .Q(out_last),
        .R(out_valid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'h6C)) 
    \out_q[1]_i_1 
       (.I0(\rom_level_reg_n_0_[0] ),
        .I1(\rom_level_reg_n_0_[1] ),
        .I2(rom_sign_reg_n_0),
        .O(\out_q[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h1EF0)) 
    \out_q[2]_i_1 
       (.I0(\rom_level_reg_n_0_[0] ),
        .I1(\rom_level_reg_n_0_[1] ),
        .I2(\rom_level_reg_n_0_[2] ),
        .I3(rom_sign_reg_n_0),
        .O(\out_q[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h01FEFF00)) 
    \out_q[3]_i_1 
       (.I0(\rom_level_reg_n_0_[1] ),
        .I1(\rom_level_reg_n_0_[0] ),
        .I2(\rom_level_reg_n_0_[2] ),
        .I3(\rom_level_reg_n_0_[3] ),
        .I4(rom_sign_reg_n_0),
        .O(\out_q[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0001FFFEFFFF0000)) 
    \out_q[4]_i_1 
       (.I0(\rom_level_reg_n_0_[2] ),
        .I1(\rom_level_reg_n_0_[0] ),
        .I2(\rom_level_reg_n_0_[1] ),
        .I3(\rom_level_reg_n_0_[3] ),
        .I4(\rom_level_reg_n_0_[4] ),
        .I5(rom_sign_reg_n_0),
        .O(\out_q[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \out_q[5]_i_1 
       (.I0(\out_q[6]_i_2_n_0 ),
        .I1(\rom_level_reg_n_0_[5] ),
        .I2(rom_sign_reg_n_0),
        .O(\out_q[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h2D78)) 
    \out_q[6]_i_1 
       (.I0(\out_q[6]_i_2_n_0 ),
        .I1(\rom_level_reg_n_0_[5] ),
        .I2(\rom_level_reg_n_0_[6] ),
        .I3(rom_sign_reg_n_0),
        .O(\out_q[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000100)) 
    \out_q[6]_i_2 
       (.I0(\rom_level_reg_n_0_[4] ),
        .I1(\rom_level_reg_n_0_[2] ),
        .I2(\rom_level_reg_n_0_[0] ),
        .I3(rom_sign_reg_n_0),
        .I4(\rom_level_reg_n_0_[1] ),
        .I5(\rom_level_reg_n_0_[3] ),
        .O(\out_q[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFCA00CA)) 
    \out_q[7]_i_1 
       (.I0(rom_sign_reg_n_0),
        .I1(\rom_level_reg_n_0_[6] ),
        .I2(\out_q[7]_i_2_n_0 ),
        .I3(\out_q[7]_i_3_n_0 ),
        .I4(out_q[7]),
        .I5(\out_coefficient[15]_i_1_n_0 ),
        .O(\out_q[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \out_q[7]_i_2 
       (.I0(\rom_level_reg_n_0_[5] ),
        .I1(rom_sign_reg_n_0),
        .I2(\out_q[6]_i_2_n_0 ),
        .O(\out_q[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'h2F)) 
    \out_q[7]_i_3 
       (.I0(out_valid),
        .I1(out_ready),
        .I2(rom_valid),
        .O(\out_q[7]_i_3_n_0 ));
  FDRE \out_q_reg[0] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\rom_level_reg_n_0_[0] ),
        .Q(out_q[0]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_q_reg[1] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_q[1]_i_1_n_0 ),
        .Q(out_q[1]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_q_reg[2] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_q[2]_i_1_n_0 ),
        .Q(out_q[2]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_q_reg[3] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_q[3]_i_1_n_0 ),
        .Q(out_q[3]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_q_reg[4] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_q[4]_i_1_n_0 ),
        .Q(out_q[4]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_q_reg[5] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_q[5]_i_1_n_0 ),
        .Q(out_q[5]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_q_reg[6] 
       (.C(clk),
        .CE(\out_coefficient[15]_i_2_n_0 ),
        .D(\out_q[6]_i_1_n_0 ),
        .Q(out_q[6]),
        .R(\out_coefficient[14]_i_1_n_0 ));
  FDRE \out_q_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_q[7]_i_1_n_0 ),
        .Q(out_q[7]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    out_valid_i_1
       (.I0(resetn),
        .O(out_valid_i_1_n_0));
  LUT3 #(
    .INIT(8'hBA)) 
    out_valid_i_2
       (.I0(rom_valid),
        .I1(out_ready),
        .I2(out_valid),
        .O(out_valid_i_2_n_0));
  FDRE out_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_valid_i_2_n_0),
        .Q(out_valid),
        .R(out_valid_i_1_n_0));
  FDRE \p_1_out[0] 
       (.C(clk),
        .CE(level_sign),
        .D(\p_1_out[0]_i_1_n_0 ),
        .Q(p_1_out[0]),
        .R(out_valid_i_1_n_0));
  LUT5 #(
    .INIT(32'h00405555)) 
    \p_1_out[0]_i_1 
       (.I0(round_overflow_reg_n_0),
        .I1(level_error_i_6_n_0),
        .I2(rounded_q[0]),
        .I3(\p_1_out[0]_i_2_n_0 ),
        .I4(\p_1_out[0]_i_3_n_0 ),
        .O(\p_1_out[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \p_1_out[0]_i_10 
       (.I0(rounded_q[3]),
        .I1(rounded_q[6]),
        .I2(rounded_q[14]),
        .I3(rounded_q[4]),
        .O(\p_1_out[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \p_1_out[0]_i_11 
       (.I0(rounded_q[23]),
        .I1(rounded_q[18]),
        .I2(rounded_q[27]),
        .I3(rounded_q[15]),
        .O(\p_1_out[0]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \p_1_out[0]_i_12 
       (.I0(rounded_q[26]),
        .I1(rounded_q[30]),
        .I2(rounded_q[17]),
        .I3(rounded_q[22]),
        .I4(\p_1_out[0]_i_13_n_0 ),
        .O(\p_1_out[0]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \p_1_out[0]_i_13 
       (.I0(rounded_q[24]),
        .I1(rounded_q[20]),
        .I2(rounded_q[19]),
        .I3(rounded_q[16]),
        .O(\p_1_out[0]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \p_1_out[0]_i_2 
       (.I0(shift[4]),
        .I1(shift[3]),
        .I2(shift[2]),
        .I3(shift[1]),
        .I4(shift[0]),
        .O(\p_1_out[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hDDDDD0DDD0DDD0DD)) 
    \p_1_out[0]_i_3 
       (.I0(data1[0]),
        .I1(\p_1_out[1]_i_3_n_0 ),
        .I2(\p_1_out[0]_i_4_n_0 ),
        .I3(rounded_q[31]),
        .I4(\p_1_out[0]_i_5_n_0 ),
        .I5(\p_1_out[0]_i_6_n_0 ),
        .O(\p_1_out[0]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hFB)) 
    \p_1_out[0]_i_4 
       (.I0(\p_1_out[0]_i_2_n_0 ),
        .I1(shift[5]),
        .I2(\p_1_out[0]_i_7_n_0 ),
        .O(\p_1_out[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    \p_1_out[0]_i_5 
       (.I0(\p_1_out[0]_i_8_n_0 ),
        .I1(\p_1_out[0]_i_9_n_0 ),
        .I2(\p_1_out[0]_i_10_n_0 ),
        .I3(rounded_q[13]),
        .I4(rounded_q[5]),
        .I5(rounded_q[7]),
        .O(\p_1_out[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \p_1_out[0]_i_6 
       (.I0(\p_1_out[0]_i_11_n_0 ),
        .I1(rounded_q[28]),
        .I2(rounded_q[21]),
        .I3(rounded_q[29]),
        .I4(rounded_q[25]),
        .I5(\p_1_out[0]_i_12_n_0 ),
        .O(\p_1_out[0]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \p_1_out[0]_i_7 
       (.I0(shift[10]),
        .I1(shift[7]),
        .I2(shift[6]),
        .I3(shift[9]),
        .I4(shift[8]),
        .O(\p_1_out[0]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \p_1_out[0]_i_8 
       (.I0(rounded_q[8]),
        .I1(rounded_q[12]),
        .I2(rounded_q[9]),
        .I3(rounded_q[11]),
        .O(\p_1_out[0]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \p_1_out[0]_i_9 
       (.I0(rounded_q[1]),
        .I1(rounded_q[10]),
        .I2(rounded_q[0]),
        .I3(rounded_q[2]),
        .O(\p_1_out[0]_i_9_n_0 ));
  FDRE \p_1_out[1] 
       (.C(clk),
        .CE(level_sign),
        .D(\p_1_out[1]_i_1_n_0 ),
        .Q(p_1_out[1]),
        .R(out_valid_i_1_n_0));
  LUT5 #(
    .INIT(32'h04550404)) 
    \p_1_out[1]_i_1 
       (.I0(round_overflow_reg_n_0),
        .I1(data1[1]),
        .I2(\p_1_out[1]_i_3_n_0 ),
        .I3(\p_1_out[1]_i_4_n_0 ),
        .I4(level_error_i_6_n_0),
        .O(\p_1_out[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_10 
       (.I0(\p_1_out[1]_i_21_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_22_n_0 ),
        .O(p_1_in__1[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_11 
       (.I0(\p_1_out[1]_i_22_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_23_n_0 ),
        .O(p_1_in__1[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_12 
       (.I0(\p_1_out[1]_i_23_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_15_n_0 ),
        .O(p_1_in__1[1]));
  LUT5 #(
    .INIT(32'h4B487838)) 
    \p_1_out[1]_i_13 
       (.I0(\p_1_out[1]_i_15_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_16_n_0 ),
        .I3(\p_1_out[1]_i_24_n_0 ),
        .I4(\p_1_out[1]_i_25_n_0 ),
        .O(\p_1_out[1]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h57FFFFFFFFFFFFFD)) 
    \p_1_out[1]_i_14 
       (.I0(rounded_q[0]),
        .I1(shift[0]),
        .I2(shift[1]),
        .I3(shift[2]),
        .I4(shift[3]),
        .I5(shift[4]),
        .O(\p_1_out[1]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \p_1_out[1]_i_15 
       (.I0(\p_1_out[1]_i_26_n_0 ),
        .I1(shift[2]),
        .I2(\p_1_out[1]_i_27_n_0 ),
        .I3(shift[1]),
        .I4(level_error_i_76_n_0),
        .O(\p_1_out[1]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_16 
       (.I0(\p_1_out[1]_i_28_n_0 ),
        .I1(\p_1_out[1]_i_29_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_30_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_31_n_0 ),
        .O(\p_1_out[1]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_17 
       (.I0(\p_1_out[1]_i_32_n_0 ),
        .I1(\p_1_out[1]_i_33_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_34_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_35_n_0 ),
        .O(\p_1_out[1]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_18 
       (.I0(\p_1_out[1]_i_36_n_0 ),
        .I1(\p_1_out[1]_i_37_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_38_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_26_n_0 ),
        .O(\p_1_out[1]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_19 
       (.I0(\p_1_out[1]_i_34_n_0 ),
        .I1(\p_1_out[1]_i_35_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_33_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_28_n_0 ),
        .O(\p_1_out[1]_i_19_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \p_1_out[1]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\p_1_out[1]_i_2_n_0 ,\p_1_out[1]_i_2_n_1 ,\p_1_out[1]_i_2_n_2 ,\p_1_out[1]_i_2_n_3 ,\p_1_out[1]_i_2_n_4 ,\p_1_out[1]_i_2_n_5 ,\p_1_out[1]_i_2_n_6 ,\p_1_out[1]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\p_1_out[1]_i_5_n_0 }),
        .O(data1[7:0]),
        .S({p_1_in__1[7:1],\p_1_out[1]_i_13_n_0 }));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_20 
       (.I0(\p_1_out[1]_i_38_n_0 ),
        .I1(\p_1_out[1]_i_26_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_37_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_39_n_0 ),
        .O(\p_1_out[1]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_21 
       (.I0(\p_1_out[1]_i_33_n_0 ),
        .I1(\p_1_out[1]_i_28_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_35_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_30_n_0 ),
        .O(\p_1_out[1]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_22 
       (.I0(\p_1_out[1]_i_37_n_0 ),
        .I1(\p_1_out[1]_i_39_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_26_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_27_n_0 ),
        .O(\p_1_out[1]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_23 
       (.I0(\p_1_out[1]_i_35_n_0 ),
        .I1(\p_1_out[1]_i_30_n_0 ),
        .I2(shift[1]),
        .I3(\p_1_out[1]_i_28_n_0 ),
        .I4(shift[2]),
        .I5(\p_1_out[1]_i_29_n_0 ),
        .O(\p_1_out[1]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFB8FF00FF00)) 
    \p_1_out[1]_i_24 
       (.I0(\p_1_out[1]_i_30_n_0 ),
        .I1(shift[2]),
        .I2(\p_1_out[1]_i_31_n_0 ),
        .I3(\p_1_out[1]_i_40_n_0 ),
        .I4(\p_1_out[1]_i_41_n_0 ),
        .I5(shift[1]),
        .O(\p_1_out[1]_i_24_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_25 
       (.I0(level_error_i_76_n_0),
        .I1(shift[1]),
        .I2(\p_1_out[1]_i_41_n_0 ),
        .O(\p_1_out[1]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_26 
       (.I0(rounded_q[31]),
        .I1(rounded_q[15]),
        .I2(shift[3]),
        .I3(rounded_q[23]),
        .I4(shift[4]),
        .I5(rounded_q[7]),
        .O(\p_1_out[1]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_27 
       (.I0(rounded_q[27]),
        .I1(rounded_q[11]),
        .I2(shift[3]),
        .I3(rounded_q[19]),
        .I4(shift[4]),
        .I5(rounded_q[3]),
        .O(\p_1_out[1]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_28 
       (.I0(rounded_q[30]),
        .I1(rounded_q[14]),
        .I2(shift[3]),
        .I3(rounded_q[22]),
        .I4(shift[4]),
        .I5(rounded_q[6]),
        .O(\p_1_out[1]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_29 
       (.I0(rounded_q[26]),
        .I1(rounded_q[10]),
        .I2(shift[3]),
        .I3(rounded_q[18]),
        .I4(shift[4]),
        .I5(rounded_q[2]),
        .O(\p_1_out[1]_i_29_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hFEFF)) 
    \p_1_out[1]_i_3 
       (.I0(level_error_i_20_n_0),
        .I1(shift[10]),
        .I2(shift[5]),
        .I3(\p_1_out[0]_i_2_n_0 ),
        .O(\p_1_out[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_30 
       (.I0(rounded_q[28]),
        .I1(rounded_q[12]),
        .I2(shift[3]),
        .I3(rounded_q[20]),
        .I4(shift[4]),
        .I5(rounded_q[4]),
        .O(\p_1_out[1]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_31 
       (.I0(rounded_q[24]),
        .I1(rounded_q[8]),
        .I2(shift[3]),
        .I3(rounded_q[16]),
        .I4(shift[4]),
        .I5(rounded_q[0]),
        .O(\p_1_out[1]_i_31_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \p_1_out[1]_i_32 
       (.I0(rounded_q[22]),
        .I1(shift[3]),
        .I2(rounded_q[30]),
        .I3(shift[4]),
        .I4(rounded_q[14]),
        .O(\p_1_out[1]_i_32_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \p_1_out[1]_i_33 
       (.I0(rounded_q[18]),
        .I1(shift[3]),
        .I2(rounded_q[26]),
        .I3(shift[4]),
        .I4(rounded_q[10]),
        .O(\p_1_out[1]_i_33_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \p_1_out[1]_i_34 
       (.I0(rounded_q[20]),
        .I1(shift[3]),
        .I2(rounded_q[28]),
        .I3(shift[4]),
        .I4(rounded_q[12]),
        .O(\p_1_out[1]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \p_1_out[1]_i_35 
       (.I0(rounded_q[16]),
        .I1(shift[3]),
        .I2(rounded_q[24]),
        .I3(shift[4]),
        .I4(rounded_q[8]),
        .O(\p_1_out[1]_i_35_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \p_1_out[1]_i_36 
       (.I0(rounded_q[21]),
        .I1(shift[3]),
        .I2(rounded_q[29]),
        .I3(shift[4]),
        .I4(rounded_q[13]),
        .O(\p_1_out[1]_i_36_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \p_1_out[1]_i_37 
       (.I0(rounded_q[17]),
        .I1(shift[3]),
        .I2(rounded_q[25]),
        .I3(shift[4]),
        .I4(rounded_q[9]),
        .O(\p_1_out[1]_i_37_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \p_1_out[1]_i_38 
       (.I0(rounded_q[19]),
        .I1(shift[3]),
        .I2(rounded_q[27]),
        .I3(shift[4]),
        .I4(rounded_q[11]),
        .O(\p_1_out[1]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \p_1_out[1]_i_39 
       (.I0(rounded_q[29]),
        .I1(rounded_q[13]),
        .I2(shift[3]),
        .I3(rounded_q[21]),
        .I4(shift[4]),
        .I5(rounded_q[5]),
        .O(\p_1_out[1]_i_39_n_0 ));
  LUT4 #(
    .INIT(16'hDFD0)) 
    \p_1_out[1]_i_4 
       (.I0(shift[1]),
        .I1(\p_1_out[1]_i_14_n_0 ),
        .I2(shift[0]),
        .I3(\p_1_out[2]_i_3_n_0 ),
        .O(\p_1_out[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hEAEEEAEEFFFFEAEE)) 
    \p_1_out[1]_i_40 
       (.I0(\p_1_out[1]_i_42_n_0 ),
        .I1(shift[3]),
        .I2(\p_1_out[1]_i_43_n_0 ),
        .I3(\p_1_out[1]_i_44_n_0 ),
        .I4(shift[4]),
        .I5(\p_1_out[0]_i_5_n_0 ),
        .O(\p_1_out[1]_i_40_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_41 
       (.I0(\p_1_out[1]_i_27_n_0 ),
        .I1(shift[2]),
        .I2(\p_1_out[1]_i_45_n_0 ),
        .O(\p_1_out[1]_i_41_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \p_1_out[1]_i_42 
       (.I0(shift[2]),
        .I1(\p_1_out[1]_i_29_n_0 ),
        .I2(level_error_i_118_n_0),
        .I3(\p_1_out[1]_i_31_n_0 ),
        .I4(\p_1_out[1]_i_45_n_0 ),
        .O(\p_1_out[1]_i_42_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFDA8)) 
    \p_1_out[1]_i_43 
       (.I0(shift[4]),
        .I1(rounded_q[15]),
        .I2(rounded_q[16]),
        .I3(rounded_q[0]),
        .I4(\p_1_out[1]_i_46_n_0 ),
        .O(\p_1_out[1]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000440347)) 
    \p_1_out[1]_i_44 
       (.I0(rounded_q[17]),
        .I1(shift[4]),
        .I2(rounded_q[1]),
        .I3(rounded_q[22]),
        .I4(rounded_q[6]),
        .I5(\p_1_out[1]_i_47_n_0 ),
        .O(\p_1_out[1]_i_44_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \p_1_out[1]_i_45 
       (.I0(rounded_q[23]),
        .I1(rounded_q[7]),
        .I2(shift[3]),
        .I3(shift[4]),
        .I4(rounded_q[15]),
        .O(\p_1_out[1]_i_45_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \p_1_out[1]_i_46 
       (.I0(rounded_q[4]),
        .I1(rounded_q[20]),
        .I2(rounded_q[3]),
        .I3(shift[4]),
        .I4(rounded_q[19]),
        .O(\p_1_out[1]_i_46_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \p_1_out[1]_i_47 
       (.I0(rounded_q[5]),
        .I1(rounded_q[21]),
        .I2(rounded_q[2]),
        .I3(shift[4]),
        .I4(rounded_q[18]),
        .O(\p_1_out[1]_i_47_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_5 
       (.I0(\p_1_out[1]_i_15_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_16_n_0 ),
        .O(\p_1_out[1]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_6 
       (.I0(\p_1_out[1]_i_17_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_18_n_0 ),
        .O(p_1_in__1[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_7 
       (.I0(\p_1_out[1]_i_18_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_19_n_0 ),
        .O(p_1_in__1[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_8 
       (.I0(\p_1_out[1]_i_19_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_20_n_0 ),
        .O(p_1_in__1[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    \p_1_out[1]_i_9 
       (.I0(\p_1_out[1]_i_20_n_0 ),
        .I1(shift[0]),
        .I2(\p_1_out[1]_i_21_n_0 ),
        .O(p_1_in__1[4]));
  FDRE \p_1_out[2] 
       (.C(clk),
        .CE(level_sign),
        .D(\p_1_out[2]_i_1_n_0 ),
        .Q(p_1_out[2]),
        .R(out_valid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \p_1_out[2]_i_1 
       (.I0(round_overflow_reg_n_0),
        .I1(\p_1_out[2]_i_2_n_0 ),
        .O(\p_1_out[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hDFD50000DFD5DFD5)) 
    \p_1_out[2]_i_2 
       (.I0(level_error_i_6_n_0),
        .I1(\p_1_out[2]_i_3_n_0 ),
        .I2(shift[0]),
        .I3(\p_1_out[3]_i_3_n_0 ),
        .I4(\p_1_out[1]_i_3_n_0 ),
        .I5(data1[2]),
        .O(\p_1_out[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFEFFFFFFFF)) 
    \p_1_out[2]_i_3 
       (.I0(shift[4]),
        .I1(shift[3]),
        .I2(shift[2]),
        .I3(shift[1]),
        .I4(shift[0]),
        .I5(rounded_q[1]),
        .O(\p_1_out[2]_i_3_n_0 ));
  FDRE \p_1_out[3] 
       (.C(clk),
        .CE(level_sign),
        .D(\p_1_out[3]_i_1_n_0 ),
        .Q(p_1_out[3]),
        .R(out_valid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \p_1_out[3]_i_1 
       (.I0(round_overflow_reg_n_0),
        .I1(\p_1_out[3]_i_2_n_0 ),
        .O(\p_1_out[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hD0DDD000DDDDDDDD)) 
    \p_1_out[3]_i_2 
       (.I0(data1[3]),
        .I1(\p_1_out[1]_i_3_n_0 ),
        .I2(\p_1_out[3]_i_3_n_0 ),
        .I3(shift[0]),
        .I4(\p_1_out[4]_i_2_n_0 ),
        .I5(level_error_i_6_n_0),
        .O(\p_1_out[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF4FFF7)) 
    \p_1_out[3]_i_3 
       (.I0(rounded_q[0]),
        .I1(\p_1_out[6]_i_7_n_0 ),
        .I2(\p_1_out[6]_i_4_n_0 ),
        .I3(\p_1_out[6]_i_6_n_0 ),
        .I4(rounded_q[2]),
        .I5(\p_1_out[6]_i_5_n_0 ),
        .O(\p_1_out[3]_i_3_n_0 ));
  FDRE \p_1_out[4] 
       (.C(clk),
        .CE(level_sign),
        .D(\p_1_out[4]_i_1_n_0 ),
        .Q(p_1_out[4]),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'h0004440455555555)) 
    \p_1_out[4]_i_1 
       (.I0(round_overflow_reg_n_0),
        .I1(level_error_i_6_n_0),
        .I2(\p_1_out[5]_i_2_n_0 ),
        .I3(shift[0]),
        .I4(\p_1_out[4]_i_2_n_0 ),
        .I5(\p_1_out[4]_i_3_n_0 ),
        .O(\p_1_out[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFF4F7)) 
    \p_1_out[4]_i_2 
       (.I0(rounded_q[1]),
        .I1(\p_1_out[6]_i_7_n_0 ),
        .I2(\p_1_out[6]_i_4_n_0 ),
        .I3(rounded_q[3]),
        .I4(\p_1_out[6]_i_5_n_0 ),
        .I5(\p_1_out[6]_i_6_n_0 ),
        .O(\p_1_out[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \p_1_out[4]_i_3 
       (.I0(\p_1_out[1]_i_3_n_0 ),
        .I1(data1[4]),
        .O(\p_1_out[4]_i_3_n_0 ));
  FDRE \p_1_out[5] 
       (.C(clk),
        .CE(level_sign),
        .D(\p_1_out[5]_i_1_n_0 ),
        .Q(p_1_out[5]),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'h0004440455555555)) 
    \p_1_out[5]_i_1 
       (.I0(round_overflow_reg_n_0),
        .I1(level_error_i_6_n_0),
        .I2(\p_1_out[6]_i_2_n_0 ),
        .I3(shift[0]),
        .I4(\p_1_out[5]_i_2_n_0 ),
        .I5(\p_1_out[5]_i_3_n_0 ),
        .O(\p_1_out[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFEFFFFFFFEF0000)) 
    \p_1_out[5]_i_2 
       (.I0(\p_1_out[6]_i_4_n_0 ),
        .I1(\p_1_out[6]_i_6_n_0 ),
        .I2(rounded_q[2]),
        .I3(\p_1_out[6]_i_5_n_0 ),
        .I4(\p_1_out[6]_i_7_n_0 ),
        .I5(level_error_i_12_n_0),
        .O(\p_1_out[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \p_1_out[5]_i_3 
       (.I0(\p_1_out[1]_i_3_n_0 ),
        .I1(data1[5]),
        .O(\p_1_out[5]_i_3_n_0 ));
  FDRE \p_1_out[6] 
       (.C(clk),
        .CE(level_sign),
        .D(\p_1_out[6]_i_1_n_0 ),
        .Q(p_1_out[6]),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'h0004440455555555)) 
    \p_1_out[6]_i_1 
       (.I0(round_overflow_reg_n_0),
        .I1(level_error_i_6_n_0),
        .I2(level_error_i_4_n_0),
        .I3(shift[0]),
        .I4(\p_1_out[6]_i_2_n_0 ),
        .I5(\p_1_out[6]_i_3_n_0 ),
        .O(\p_1_out[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFBFFFFFFFB0000)) 
    \p_1_out[6]_i_2 
       (.I0(\p_1_out[6]_i_4_n_0 ),
        .I1(rounded_q[3]),
        .I2(\p_1_out[6]_i_5_n_0 ),
        .I3(\p_1_out[6]_i_6_n_0 ),
        .I4(\p_1_out[6]_i_7_n_0 ),
        .I5(level_error_i_9_n_0),
        .O(\p_1_out[6]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \p_1_out[6]_i_3 
       (.I0(\p_1_out[1]_i_3_n_0 ),
        .I1(data1[6]),
        .O(\p_1_out[6]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h56)) 
    \p_1_out[6]_i_4 
       (.I0(shift[2]),
        .I1(shift[0]),
        .I2(shift[1]),
        .O(\p_1_out[6]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h55555556)) 
    \p_1_out[6]_i_5 
       (.I0(shift[4]),
        .I1(shift[3]),
        .I2(shift[2]),
        .I3(shift[1]),
        .I4(shift[0]),
        .O(\p_1_out[6]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h5556)) 
    \p_1_out[6]_i_6 
       (.I0(shift[3]),
        .I1(shift[1]),
        .I2(shift[0]),
        .I3(shift[2]),
        .O(\p_1_out[6]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \p_1_out[6]_i_7 
       (.I0(shift[1]),
        .I1(shift[0]),
        .O(\p_1_out[6]_i_7_n_0 ));
  FDRE \power_q_reg[0] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[0] ),
        .Q(\power_q_reg_n_0_[0] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[1] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[1] ),
        .Q(\power_q_reg_n_0_[1] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[2] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[2] ),
        .Q(\power_q_reg_n_0_[2] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[3] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[3] ),
        .Q(\power_q_reg_n_0_[3] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[4] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[4] ),
        .Q(\power_q_reg_n_0_[4] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[5] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[5] ),
        .Q(\power_q_reg_n_0_[5] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[6] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[6] ),
        .Q(\power_q_reg_n_0_[6] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[7] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[7] ),
        .Q(\power_q_reg_n_0_[7] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[8] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[8] ),
        .Q(\power_q_reg_n_0_[8] ),
        .R(out_valid_i_1_n_0));
  FDRE \power_q_reg[9] 
       (.C(clk),
        .CE(power_q),
        .D(\operand_power_reg_n_0_[9] ),
        .Q(\power_q_reg_n_0_[9] ),
        .R(out_valid_i_1_n_0));
  (* KEEP_HIERARCHY = "yes" *) 
  DSP48E2 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AMULTSEL("A"),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .AUTORESET_PRIORITY("RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BMULTSEL("B"),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(0),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREADDINSEL("A"),
    .PREG(1),
    .RND(48'h000000000000),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48"),
    .USE_WIDEXOR("FALSE"),
    .XORSIMD("XOR24_48_96")) 
    product_q_reg
       (.A({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,resetn,A}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_product_q_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,mantissa0,in_value[6:0]}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_product_q_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_product_q_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_product_q_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(CEA2),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(operand_power),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(1'b0),
        .CEP(power_q),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_product_q_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_product_q_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_product_q_reg_P_UNCONNECTED[47:32],p_0_in2_in,product_q_reg_n_90,product_q_reg_n_91,product_q_reg_n_92,product_q_reg_n_93,product_q_reg_n_94,product_q_reg_n_95,product_q_reg_n_96,product_q_reg_n_97,product_q_reg_n_98,product_q_reg_n_99,product_q_reg_n_100,product_q_reg_n_101,product_q_reg_n_102,product_q_reg_n_103,product_q_reg_n_104,product_q_reg_n_105}),
        .PATTERNBDETECT(NLW_product_q_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_product_q_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_product_q_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(out_valid_i_1_n_0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(out_valid_i_1_n_0),
        .UNDERFLOW(NLW_product_q_reg_UNDERFLOW_UNCONNECTED),
        .XOROUT(NLW_product_q_reg_XOROUT_UNCONNECTED[7:0]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT5 #(
    .INIT(32'hDFFF00FF)) 
    product_q_reg_i_1
       (.I0(product_valid),
        .I1(p_7_in),
        .I2(operand_valid),
        .I3(resetn),
        .I4(in_valid),
        .O(CEA2));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_10
       (.I0(resetn),
        .I1(in_scale[17]),
        .O(A[17]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_11
       (.I0(resetn),
        .I1(in_scale[16]),
        .O(A[16]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_12
       (.I0(resetn),
        .I1(in_scale[15]),
        .O(A[15]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_13
       (.I0(resetn),
        .I1(in_scale[14]),
        .O(A[14]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_14
       (.I0(resetn),
        .I1(in_scale[13]),
        .O(A[13]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_15
       (.I0(resetn),
        .I1(in_scale[12]),
        .O(A[12]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_16
       (.I0(resetn),
        .I1(in_scale[11]),
        .O(A[11]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_17
       (.I0(resetn),
        .I1(in_scale[10]),
        .O(A[10]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_18
       (.I0(resetn),
        .I1(in_scale[9]),
        .O(A[9]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_19
       (.I0(resetn),
        .I1(in_scale[8]),
        .O(A[8]));
  LUT5 #(
    .INIT(32'hDF000000)) 
    product_q_reg_i_2
       (.I0(product_valid),
        .I1(p_7_in),
        .I2(operand_valid),
        .I3(resetn),
        .I4(in_valid),
        .O(operand_power));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_20
       (.I0(resetn),
        .I1(in_scale[7]),
        .O(A[7]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_21
       (.I0(resetn),
        .I1(in_scale[6]),
        .O(A[6]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_22
       (.I0(resetn),
        .I1(in_scale[5]),
        .O(A[5]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_23
       (.I0(resetn),
        .I1(in_scale[4]),
        .O(A[4]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_24
       (.I0(resetn),
        .I1(in_scale[3]),
        .O(A[3]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_25
       (.I0(resetn),
        .I1(in_scale[2]),
        .O(A[2]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_26
       (.I0(resetn),
        .I1(in_scale[1]),
        .O(A[1]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_27
       (.I0(resetn),
        .I1(in_scale[0]),
        .O(A[0]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    product_q_reg_i_28
       (.I0(out_valid),
        .I1(out_ready),
        .I2(rom_valid),
        .O(p_4_in));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    product_q_reg_i_29
       (.I0(in_value[13]),
        .I1(in_value[14]),
        .I2(in_value[11]),
        .I3(in_value[12]),
        .I4(in_value[10]),
        .I5(in_value[9]),
        .O(product_q_reg_i_29_n_0));
  LUT6 #(
    .INIT(64'hF7FFFFFF00000000)) 
    product_q_reg_i_3
       (.I0(product_valid),
        .I1(round_valid),
        .I2(p_4_in),
        .I3(level_valid),
        .I4(detect_valid),
        .I5(operand_valid),
        .O(power_q));
  LUT3 #(
    .INIT(8'hFE)) 
    product_q_reg_i_4
       (.I0(in_value[8]),
        .I1(in_value[7]),
        .I2(product_q_reg_i_29_n_0),
        .O(mantissa0));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_5
       (.I0(resetn),
        .I1(in_scale[22]),
        .O(A[22]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_6
       (.I0(resetn),
        .I1(in_scale[21]),
        .O(A[21]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_7
       (.I0(resetn),
        .I1(in_scale[20]),
        .O(A[20]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_8
       (.I0(resetn),
        .I1(in_scale[19]),
        .O(A[19]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h8)) 
    product_q_reg_i_9
       (.I0(resetn),
        .I1(in_scale[18]),
        .O(A[18]));
  LUT1 #(
    .INIT(2'h1)) 
    \product_shift_q[0]_i_1 
       (.I0(\product_shift_q[0]_i_2_n_0 ),
        .O(\product_shift_q[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h4F)) 
    \product_shift_q[0]_i_2 
       (.I0(\product_shift_q[0]_i_3_n_0 ),
        .I1(\product_shift_q[1]_i_4_n_0 ),
        .I2(\product_shift_q[0]_i_4_n_0 ),
        .O(\product_shift_q[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h33333323)) 
    \product_shift_q[0]_i_3 
       (.I0(\product_shift_q[0]_i_5_n_0 ),
        .I1(\product_shift_q[2]_i_7_n_0 ),
        .I2(\product_shift_q[2]_i_8_n_0 ),
        .I3(\detect_integer_shift_q[7]_i_14_n_0 ),
        .I4(\product_shift_q[1]_i_2_n_0 ),
        .O(\product_shift_q[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h0000FFEF)) 
    \product_shift_q[0]_i_4 
       (.I0(\detect_integer_shift_q[7]_i_13_n_0 ),
        .I1(\product_shift_q[2]_i_7_n_0 ),
        .I2(\product_shift_q[2]_i_8_n_0 ),
        .I3(\detect_integer_shift_q[7]_i_14_n_0 ),
        .I4(\product_shift_q[1]_i_2_n_0 ),
        .O(\product_shift_q[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFFFFFB)) 
    \product_shift_q[0]_i_5 
       (.I0(\product_shift_q[5]_i_4_n_0 ),
        .I1(\product_shift_q[2]_i_12_n_0 ),
        .I2(\product_shift_q[2]_i_2_n_0 ),
        .I3(\product_shift_q[5]_i_7_n_0 ),
        .I4(\product_shift_q[1]_i_6_n_0 ),
        .I5(\product_shift_q[1]_i_5_n_0 ),
        .O(\product_shift_q[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h000055F700000000)) 
    \product_shift_q[1]_i_1 
       (.I0(\product_shift_q[2]_i_4_n_0 ),
        .I1(\product_shift_q[5]_i_2_n_0 ),
        .I2(\product_shift_q[2]_i_3_n_0 ),
        .I3(\product_shift_q[2]_i_2_n_0 ),
        .I4(\product_shift_q[1]_i_2_n_0 ),
        .I5(\product_shift_q[1]_i_3_n_0 ),
        .O(product_shift_q0[1]));
  LUT6 #(
    .INIT(64'h00000001FFFFFFFF)) 
    \product_shift_q[1]_i_2 
       (.I0(\product_shift_q[2]_i_5_n_0 ),
        .I1(\product_shift_q[5]_i_4_n_0 ),
        .I2(\product_shift_q[5]_i_5_n_0 ),
        .I3(\product_shift_q[5]_i_6_n_0 ),
        .I4(\product_shift_q[5]_i_7_n_0 ),
        .I5(\product_shift_q[2]_i_6_n_0 ),
        .O(\product_shift_q[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFD5DDD5D5)) 
    \product_shift_q[1]_i_3 
       (.I0(\product_shift_q[1]_i_4_n_0 ),
        .I1(\product_shift_q[2]_i_4_n_0 ),
        .I2(\product_shift_q[1]_i_5_n_0 ),
        .I3(\product_shift_q[1]_i_6_n_0 ),
        .I4(\product_shift_q[5]_i_2_n_0 ),
        .I5(\product_shift_q[2]_i_7_n_0 ),
        .O(\product_shift_q[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFF00FF00FF00F200)) 
    \product_shift_q[1]_i_4 
       (.I0(\product_shift_q[1]_i_7_n_0 ),
        .I1(\product_shift_q[1]_i_8_n_0 ),
        .I2(\product_shift_q[2]_i_7_n_0 ),
        .I3(\product_shift_q[2]_i_8_n_0 ),
        .I4(\detect_integer_shift_q[7]_i_14_n_0 ),
        .I5(\product_shift_q[1]_i_2_n_0 ),
        .O(\product_shift_q[1]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hBA)) 
    \product_shift_q[1]_i_5 
       (.I0(p_0_in2_in[9]),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(product_q_reg_n_96),
        .O(\product_shift_q[1]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    \product_shift_q[1]_i_6 
       (.I0(product_q_reg_n_104),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(p_0_in2_in[1]),
        .O(\product_shift_q[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFFFF)) 
    \product_shift_q[1]_i_7 
       (.I0(\detect_integer_shift_q[7]_i_16_n_0 ),
        .I1(\product_shift_q[5]_i_7_n_0 ),
        .I2(\product_shift_q[5]_i_6_n_0 ),
        .I3(\product_shift_q[5]_i_5_n_0 ),
        .I4(\product_shift_q[2]_i_6_n_0 ),
        .I5(\product_shift_q[5]_i_4_n_0 ),
        .O(\product_shift_q[1]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \product_shift_q[1]_i_8 
       (.I0(p_0_in2_in[10]),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(product_q_reg_n_95),
        .O(\product_shift_q[1]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hBFB0AFAFB0B0A0A0)) 
    \product_shift_q[2]_i_1 
       (.I0(\product_shift_q[2]_i_2_n_0 ),
        .I1(\product_shift_q[2]_i_3_n_0 ),
        .I2(\product_shift_q[2]_i_4_n_0 ),
        .I3(\product_shift_q[2]_i_5_n_0 ),
        .I4(\product_shift_q[5]_i_2_n_0 ),
        .I5(\product_shift_q[2]_i_6_n_0 ),
        .O(product_shift_q0[2]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    \product_shift_q[2]_i_10 
       (.I0(product_q_reg_n_101),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(p_0_in2_in[4]),
        .O(\product_shift_q[2]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    \product_shift_q[2]_i_11 
       (.I0(product_q_reg_n_100),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(p_0_in2_in[5]),
        .O(\product_shift_q[2]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00003301)) 
    \product_shift_q[2]_i_12 
       (.I0(product_q_reg_n_90),
        .I1(p_0_in2_in[15]),
        .I2(product_q_reg_n_91),
        .I3(\product_shift_q[5]_i_3_n_0 ),
        .I4(p_0_in2_in[14]),
        .O(\product_shift_q[2]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \product_shift_q[2]_i_13 
       (.I0(p_0_in2_in[13]),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(product_q_reg_n_92),
        .O(\product_shift_q[2]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    \product_shift_q[2]_i_14 
       (.I0(product_q_reg_n_99),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(p_0_in2_in[6]),
        .O(\product_shift_q[2]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \product_shift_q[2]_i_2 
       (.I0(p_0_in2_in[11]),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(product_q_reg_n_94),
        .O(\product_shift_q[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    \product_shift_q[2]_i_3 
       (.I0(product_q_reg_n_102),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(p_0_in2_in[3]),
        .O(\product_shift_q[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000004000404)) 
    \product_shift_q[2]_i_4 
       (.I0(\product_shift_q[2]_i_7_n_0 ),
        .I1(\product_shift_q[2]_i_8_n_0 ),
        .I2(\product_shift_q[2]_i_9_n_0 ),
        .I3(\product_shift_q[2]_i_10_n_0 ),
        .I4(\product_shift_q[5]_i_2_n_0 ),
        .I5(\product_shift_q[1]_i_2_n_0 ),
        .O(\product_shift_q[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    \product_shift_q[2]_i_5 
       (.I0(product_q_reg_n_98),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(p_0_in2_in[7]),
        .O(\product_shift_q[2]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h45)) 
    \product_shift_q[2]_i_6 
       (.I0(p_0_in2_in[15]),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(product_q_reg_n_90),
        .O(\product_shift_q[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0000FFFF0010)) 
    \product_shift_q[2]_i_7 
       (.I0(\product_shift_q[2]_i_11_n_0 ),
        .I1(\product_shift_q[5]_i_4_n_0 ),
        .I2(\product_shift_q[2]_i_12_n_0 ),
        .I3(\product_shift_q[5]_i_6_n_0 ),
        .I4(\product_shift_q[2]_i_13_n_0 ),
        .I5(\product_shift_q[2]_i_9_n_0 ),
        .O(\product_shift_q[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h00FF00FF00FF00EF)) 
    \product_shift_q[2]_i_8 
       (.I0(\product_shift_q[2]_i_14_n_0 ),
        .I1(\product_shift_q[5]_i_4_n_0 ),
        .I2(\product_shift_q[2]_i_6_n_0 ),
        .I3(\product_shift_q[5]_i_5_n_0 ),
        .I4(\product_shift_q[5]_i_6_n_0 ),
        .I5(\product_shift_q[5]_i_7_n_0 ),
        .O(\product_shift_q[2]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \product_shift_q[2]_i_9 
       (.I0(p_0_in2_in[12]),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(product_q_reg_n_93),
        .O(\product_shift_q[2]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF3030FF10)) 
    \product_shift_q[3]_i_1 
       (.I0(product_q_reg_n_98),
        .I1(p_0_in2_in[7]),
        .I2(\product_shift_q[5]_i_2_n_0 ),
        .I3(product_q_reg_n_90),
        .I4(\product_shift_q[5]_i_3_n_0 ),
        .I5(p_0_in2_in[15]),
        .O(product_shift_q0[3]));
  LUT6 #(
    .INIT(64'h0000FFFF3030FFEF)) 
    \product_shift_q[4]_i_1 
       (.I0(product_q_reg_n_98),
        .I1(p_0_in2_in[7]),
        .I2(\product_shift_q[5]_i_2_n_0 ),
        .I3(product_q_reg_n_90),
        .I4(\product_shift_q[5]_i_3_n_0 ),
        .I5(p_0_in2_in[15]),
        .O(\product_shift_q[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h04FF)) 
    \product_shift_q[5]_i_1 
       (.I0(p_0_in2_in[7]),
        .I1(\product_shift_q[5]_i_2_n_0 ),
        .I2(p_0_in2_in[15]),
        .I3(\product_shift_q[5]_i_3_n_0 ),
        .O(\product_shift_q[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \product_shift_q[5]_i_10 
       (.I0(p_0_in2_in[0]),
        .I1(p_0_in2_in[3]),
        .I2(p_0_in2_in[1]),
        .I3(p_0_in2_in[2]),
        .O(\product_shift_q[5]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \product_shift_q[5]_i_11 
       (.I0(p_0_in2_in[4]),
        .I1(p_0_in2_in[7]),
        .I2(p_0_in2_in[5]),
        .I3(p_0_in2_in[6]),
        .O(\product_shift_q[5]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h00000004)) 
    \product_shift_q[5]_i_2 
       (.I0(\product_shift_q[5]_i_4_n_0 ),
        .I1(\product_shift_q[2]_i_6_n_0 ),
        .I2(\product_shift_q[5]_i_5_n_0 ),
        .I3(\product_shift_q[5]_i_6_n_0 ),
        .I4(\product_shift_q[5]_i_7_n_0 ),
        .O(\product_shift_q[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \product_shift_q[5]_i_3 
       (.I0(\product_shift_q[5]_i_8_n_0 ),
        .I1(\product_shift_q[5]_i_9_n_0 ),
        .I2(\product_shift_q[5]_i_10_n_0 ),
        .I3(\product_shift_q[5]_i_11_n_0 ),
        .O(\product_shift_q[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFECCFE)) 
    \product_shift_q[5]_i_4 
       (.I0(product_q_reg_n_95),
        .I1(p_0_in2_in[10]),
        .I2(product_q_reg_n_97),
        .I3(\product_shift_q[5]_i_3_n_0 ),
        .I4(p_0_in2_in[8]),
        .O(\product_shift_q[5]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \product_shift_q[5]_i_5 
       (.I0(p_0_in2_in[14]),
        .I1(\product_shift_q[5]_i_3_n_0 ),
        .I2(product_q_reg_n_91),
        .O(\product_shift_q[5]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFFCCFE)) 
    \product_shift_q[5]_i_6 
       (.I0(product_q_reg_n_94),
        .I1(p_0_in2_in[11]),
        .I2(product_q_reg_n_96),
        .I3(\product_shift_q[5]_i_3_n_0 ),
        .I4(p_0_in2_in[9]),
        .O(\product_shift_q[5]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFFFFCCFE)) 
    \product_shift_q[5]_i_7 
       (.I0(product_q_reg_n_92),
        .I1(p_0_in2_in[13]),
        .I2(product_q_reg_n_93),
        .I3(\product_shift_q[5]_i_3_n_0 ),
        .I4(p_0_in2_in[12]),
        .O(\product_shift_q[5]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \product_shift_q[5]_i_8 
       (.I0(p_0_in2_in[12]),
        .I1(p_0_in2_in[15]),
        .I2(p_0_in2_in[13]),
        .I3(p_0_in2_in[14]),
        .O(\product_shift_q[5]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \product_shift_q[5]_i_9 
       (.I0(p_0_in2_in[8]),
        .I1(p_0_in2_in[11]),
        .I2(p_0_in2_in[9]),
        .I3(p_0_in2_in[10]),
        .O(\product_shift_q[5]_i_9_n_0 ));
  FDRE \product_shift_q_reg[0] 
       (.C(clk),
        .CE(detect_overflow),
        .D(\product_shift_q[0]_i_1_n_0 ),
        .Q(\product_shift_q_reg_n_0_[0] ),
        .R(out_valid_i_1_n_0));
  FDRE \product_shift_q_reg[1] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_shift_q0[1]),
        .Q(\product_shift_q_reg_n_0_[1] ),
        .R(out_valid_i_1_n_0));
  FDRE \product_shift_q_reg[2] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_shift_q0[2]),
        .Q(\product_shift_q_reg_n_0_[2] ),
        .R(out_valid_i_1_n_0));
  FDRE \product_shift_q_reg[3] 
       (.C(clk),
        .CE(detect_overflow),
        .D(product_shift_q0[3]),
        .Q(\product_shift_q_reg_n_0_[3] ),
        .R(out_valid_i_1_n_0));
  FDRE \product_shift_q_reg[4] 
       (.C(clk),
        .CE(detect_overflow),
        .D(\product_shift_q[4]_i_1_n_0 ),
        .Q(\product_shift_q_reg_n_0_[4] ),
        .R(out_valid_i_1_n_0));
  FDRE \product_shift_q_reg[5] 
       (.C(clk),
        .CE(detect_overflow),
        .D(\product_shift_q[5]_i_1_n_0 ),
        .Q(\product_shift_q_reg_n_0_[5] ),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'hAAEAAAAAAAAAAAAA)) 
    product_valid_i_1
       (.I0(operand_valid),
        .I1(detect_valid),
        .I2(level_valid),
        .I3(p_4_in),
        .I4(round_valid),
        .I5(product_valid),
        .O(product_valid_i_1_n_0));
  FDRE product_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(product_valid_i_1_n_0),
        .Q(product_valid),
        .R(out_valid_i_1_n_0));
  FDRE rom_error_reg
       (.C(clk),
        .CE(rom_sign),
        .D(level_error),
        .Q(rom_error),
        .R(out_valid_i_1_n_0));
  FDRE rom_last_reg
       (.C(clk),
        .CE(rom_sign),
        .D(level_last),
        .Q(rom_last),
        .R(out_valid_i_1_n_0));
  LUT4 #(
    .INIT(16'hDF00)) 
    \rom_level[6]_i_1 
       (.I0(rom_valid),
        .I1(out_ready),
        .I2(out_valid),
        .I3(level_valid),
        .O(rom_level));
  FDRE \rom_level_reg[0] 
       (.C(clk),
        .CE(rom_level),
        .D(p_1_out[0]),
        .Q(\rom_level_reg_n_0_[0] ),
        .R(out_valid_i_1_n_0));
  FDRE \rom_level_reg[1] 
       (.C(clk),
        .CE(rom_level),
        .D(p_1_out[1]),
        .Q(\rom_level_reg_n_0_[1] ),
        .R(out_valid_i_1_n_0));
  FDRE \rom_level_reg[2] 
       (.C(clk),
        .CE(rom_level),
        .D(p_1_out[2]),
        .Q(\rom_level_reg_n_0_[2] ),
        .R(out_valid_i_1_n_0));
  FDRE \rom_level_reg[3] 
       (.C(clk),
        .CE(rom_level),
        .D(p_1_out[3]),
        .Q(\rom_level_reg_n_0_[3] ),
        .R(out_valid_i_1_n_0));
  FDRE \rom_level_reg[4] 
       (.C(clk),
        .CE(rom_level),
        .D(p_1_out[4]),
        .Q(\rom_level_reg_n_0_[4] ),
        .R(out_valid_i_1_n_0));
  FDRE \rom_level_reg[5] 
       (.C(clk),
        .CE(rom_level),
        .D(p_1_out[5]),
        .Q(\rom_level_reg_n_0_[5] ),
        .R(out_valid_i_1_n_0));
  FDRE \rom_level_reg[6] 
       (.C(clk),
        .CE(rom_level),
        .D(p_1_out[6]),
        .Q(\rom_level_reg_n_0_[6] ),
        .R(out_valid_i_1_n_0));
  LUT4 #(
    .INIT(16'hA2AA)) 
    rom_sign_i_1
       (.I0(level_valid),
        .I1(rom_valid),
        .I2(out_ready),
        .I3(out_valid),
        .O(rom_sign));
  FDRE rom_sign_reg
       (.C(clk),
        .CE(rom_sign),
        .D(level_sign_reg_n_0),
        .Q(rom_sign_reg_n_0),
        .R(out_valid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'hAEAA)) 
    rom_valid_i_1
       (.I0(level_valid),
        .I1(out_valid),
        .I2(out_ready),
        .I3(rom_valid),
        .O(rom_valid_i_1_n_0));
  FDRE rom_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(rom_valid_i_1_n_0),
        .Q(rom_valid),
        .R(out_valid_i_1_n_0));
  FDRE \round_bank_reg[0] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_bank[0]),
        .Q(round_bank[0]),
        .R(out_valid_i_1_n_0));
  FDRE \round_bank_reg[1] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_bank[1]),
        .Q(round_bank[1]),
        .R(out_valid_i_1_n_0));
  FDRE \round_bank_reg[2] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_bank[2]),
        .Q(round_bank[2]),
        .R(out_valid_i_1_n_0));
  FDRE \round_bank_reg[3] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_bank[3]),
        .Q(round_bank[3]),
        .R(out_valid_i_1_n_0));
  FDRE \round_bank_reg[4] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_bank[4]),
        .Q(round_bank[4]),
        .R(out_valid_i_1_n_0));
  FDRE \round_bank_reg[5] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_bank[5]),
        .Q(round_bank[5]),
        .R(out_valid_i_1_n_0));
  FDRE \round_bank_reg[6] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_bank[6]),
        .Q(round_bank[6]),
        .R(out_valid_i_1_n_0));
  FDRE \round_bank_reg[7] 
       (.C(clk),
        .CE(round_overflow),
        .D(detect_bank[7]),
        .Q(round_bank__0),
        .R(out_valid_i_1_n_0));
  FDRE round_error_reg
       (.C(clk),
        .CE(round_overflow),
        .D(detect_error),
        .Q(round_error),
        .R(out_valid_i_1_n_0));
  FDRE round_last_reg
       (.C(clk),
        .CE(round_overflow),
        .D(detect_last),
        .Q(round_last),
        .R(out_valid_i_1_n_0));
  FDRE round_overflow_reg
       (.C(clk),
        .CE(round_overflow),
        .D(detect_overflow_reg_n_0),
        .Q(round_overflow_reg_n_0),
        .R(out_valid_i_1_n_0));
  FDRE round_sign_reg
       (.C(clk),
        .CE(round_overflow),
        .D(detect_sign),
        .Q(round_sign),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'hAAEAAAAAAAAAAAAA)) 
    round_valid_i_1
       (.I0(detect_valid),
        .I1(level_valid),
        .I2(out_valid),
        .I3(out_ready),
        .I4(rom_valid),
        .I5(round_valid),
        .O(round_valid_i_1_n_0));
  FDRE round_valid_reg
       (.C(clk),
        .CE(1'b1),
        .D(round_valid_i_1_n_0),
        .Q(round_valid),
        .R(out_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'h4444444F44444444)) 
    \rounded_q[0]_i_1 
       (.I0(\rounded_q[31]_i_6_n_0 ),
        .I1(\rounded_q_reg[7]_i_3_n_15 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[0]_i_2_n_0 ),
        .I5(\rounded_q[0]_i_3_n_0 ),
        .O(round_jam32_return[0]));
  LUT6 #(
    .INIT(64'h00000001FFFFFFFE)) 
    \rounded_q[0]_i_2 
       (.I0(\product_shift_q_reg_n_0_[4] ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\product_shift_q_reg_n_0_[3] ),
        .I5(\product_shift_q_reg_n_0_[5] ),
        .O(\rounded_q[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA800000100000000)) 
    \rounded_q[0]_i_3 
       (.I0(\product_shift_q_reg_n_0_[3] ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[2] ),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[2]),
        .O(\rounded_q[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[10]_i_1 
       (.I0(\rounded_q[11]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[10]_i_2_n_0 ),
        .I4(\rounded_q_reg[15]_i_3_n_13 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[10]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[10]_i_2 
       (.I0(\rounded_q[12]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[10]_i_3_n_0 ),
        .O(\rounded_q[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF4F7)) 
    \rounded_q[10]_i_3 
       (.I0(p_0_in[5]),
        .I1(\rounded_q[6]_i_3_n_0 ),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[9]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .O(\rounded_q[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[11]_i_1 
       (.I0(\rounded_q[11]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[15]_i_3_n_12 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[12]_i_2_n_0 ),
        .O(round_jam32_return[11]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[11]_i_2 
       (.I0(\rounded_q[13]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[11]_i_3_n_0 ),
        .O(\rounded_q[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFCF44FFFFCF77)) 
    \rounded_q[11]_i_3 
       (.I0(p_0_in[6]),
        .I1(\rounded_q[6]_i_3_n_0 ),
        .I2(p_0_in[2]),
        .I3(\rounded_q[6]_i_5_n_0 ),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[10]),
        .O(\rounded_q[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[12]_i_1 
       (.I0(\rounded_q[12]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[15]_i_3_n_11 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[13]_i_2_n_0 ),
        .O(round_jam32_return[12]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[12]_i_2 
       (.I0(\rounded_q[14]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[12]_i_3_n_0 ),
        .O(\rounded_q[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFCF44FFFFCF77)) 
    \rounded_q[12]_i_3 
       (.I0(p_0_in[7]),
        .I1(\rounded_q[6]_i_3_n_0 ),
        .I2(p_0_in[3]),
        .I3(\rounded_q[6]_i_5_n_0 ),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[11]),
        .O(\rounded_q[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[13]_i_1 
       (.I0(\rounded_q[13]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[15]_i_3_n_10 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[14]_i_2_n_0 ),
        .O(round_jam32_return[13]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[13]_i_2 
       (.I0(\rounded_q[15]_i_4_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[13]_i_3_n_0 ),
        .O(\rounded_q[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFCF44FFFFCF77)) 
    \rounded_q[13]_i_3 
       (.I0(p_0_in[8]),
        .I1(\rounded_q[6]_i_3_n_0 ),
        .I2(p_0_in[4]),
        .I3(\rounded_q[6]_i_5_n_0 ),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[12]),
        .O(\rounded_q[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[14]_i_1 
       (.I0(\rounded_q[14]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[15]_i_3_n_9 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[15]_i_2_n_0 ),
        .O(round_jam32_return[14]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[14]_i_2 
       (.I0(\rounded_q[16]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[14]_i_3_n_0 ),
        .O(\rounded_q[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFCF44FFFFCF77)) 
    \rounded_q[14]_i_3 
       (.I0(p_0_in[9]),
        .I1(\rounded_q[6]_i_3_n_0 ),
        .I2(p_0_in[5]),
        .I3(\rounded_q[6]_i_5_n_0 ),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[13]),
        .O(\rounded_q[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[15]_i_1 
       (.I0(\rounded_q[15]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[15]_i_3_n_8 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[16]_i_2_n_0 ),
        .O(round_jam32_return[15]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \rounded_q[15]_i_10 
       (.I0(\rounded_q[15]_i_17_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[15]_i_19_n_0 ),
        .I3(\rounded_q[15]_i_16_n_0 ),
        .I4(\rounded_q[15]_i_18_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[10]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \rounded_q[15]_i_11 
       (.I0(\rounded_q[15]_i_17_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[15]_i_19_n_0 ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[15]_i_20_n_0 ),
        .O(p_1_in__0[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[15]_i_12 
       (.I0(\rounded_q[15]_i_20_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[15]_i_21_n_0 ),
        .O(p_1_in__0[8]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hF4F7)) 
    \rounded_q[15]_i_13 
       (.I0(p_0_in[6]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[14]),
        .O(\rounded_q[15]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rounded_q[15]_i_14 
       (.I0(p_0_in[29]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[21]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[15]_i_22_n_0 ),
        .O(\rounded_q[15]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rounded_q[15]_i_15 
       (.I0(p_0_in[28]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[20]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[15]_i_23_n_0 ),
        .O(\rounded_q[15]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rounded_q[15]_i_16 
       (.I0(p_0_in[27]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[19]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[15]_i_24_n_0 ),
        .O(\rounded_q[15]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rounded_q[15]_i_17 
       (.I0(p_0_in[26]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[18]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[15]_i_25_n_0 ),
        .O(\rounded_q[15]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[15]_i_18 
       (.I0(\rounded_q[15]_i_22_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\rounded_q[15]_i_26_n_0 ),
        .O(\rounded_q[15]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[15]_i_19 
       (.I0(\rounded_q[15]_i_23_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\rounded_q[15]_i_27_n_0 ),
        .O(\rounded_q[15]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[15]_i_2 
       (.I0(\rounded_q[17]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[15]_i_4_n_0 ),
        .O(\rounded_q[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[15]_i_20 
       (.I0(\rounded_q[15]_i_22_n_0 ),
        .I1(\rounded_q[15]_i_26_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[15]_i_24_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[15]_i_28_n_0 ),
        .O(\rounded_q[15]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[15]_i_21 
       (.I0(\rounded_q[15]_i_23_n_0 ),
        .I1(\rounded_q[15]_i_27_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[15]_i_25_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[15]_i_29_n_0 ),
        .O(\rounded_q[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rounded_q[15]_i_22 
       (.I0(p_0_in[25]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[33]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[17]),
        .O(\rounded_q[15]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rounded_q[15]_i_23 
       (.I0(p_0_in[24]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[32]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[16]),
        .O(\rounded_q[15]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rounded_q[15]_i_24 
       (.I0(p_0_in[23]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[31]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[15]),
        .O(\rounded_q[15]_i_24_n_0 ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rounded_q[15]_i_25 
       (.I0(p_0_in[22]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[30]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[14]),
        .O(\rounded_q[15]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rounded_q[15]_i_26 
       (.I0(p_0_in[21]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[29]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[13]),
        .O(\rounded_q[15]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rounded_q[15]_i_27 
       (.I0(p_0_in[20]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[28]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[12]),
        .O(\rounded_q[15]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rounded_q[15]_i_28 
       (.I0(p_0_in[19]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[27]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[11]),
        .O(\rounded_q[15]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \rounded_q[15]_i_29 
       (.I0(p_0_in[18]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[26]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[10]),
        .O(\rounded_q[15]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \rounded_q[15]_i_4 
       (.I0(p_0_in[2]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[10]),
        .I4(\rounded_q[6]_i_3_n_0 ),
        .I5(\rounded_q[15]_i_13_n_0 ),
        .O(\rounded_q[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \rounded_q[15]_i_5 
       (.I0(\rounded_q[23]_i_20_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[15]_i_14_n_0 ),
        .I3(\rounded_q[23]_i_19_n_0 ),
        .I4(\rounded_q[23]_i_21_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[15]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \rounded_q[15]_i_6 
       (.I0(\rounded_q[23]_i_21_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[15]_i_15_n_0 ),
        .I3(\rounded_q[23]_i_20_n_0 ),
        .I4(\rounded_q[15]_i_14_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[14]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \rounded_q[15]_i_7 
       (.I0(\rounded_q[15]_i_14_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[15]_i_16_n_0 ),
        .I3(\rounded_q[23]_i_21_n_0 ),
        .I4(\rounded_q[15]_i_15_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[13]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \rounded_q[15]_i_8 
       (.I0(\rounded_q[15]_i_15_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[15]_i_17_n_0 ),
        .I3(\rounded_q[15]_i_14_n_0 ),
        .I4(\rounded_q[15]_i_16_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[12]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \rounded_q[15]_i_9 
       (.I0(\rounded_q[15]_i_16_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[15]_i_18_n_0 ),
        .I3(\rounded_q[15]_i_15_n_0 ),
        .I4(\rounded_q[15]_i_17_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[11]));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[16]_i_1 
       (.I0(\rounded_q[17]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[16]_i_2_n_0 ),
        .I4(\rounded_q_reg[23]_i_3_n_15 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[16]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[16]_i_2 
       (.I0(\rounded_q[18]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[16]_i_3_n_0 ),
        .O(\rounded_q[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \rounded_q[16]_i_3 
       (.I0(p_0_in[3]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[11]),
        .I4(\rounded_q[6]_i_3_n_0 ),
        .I5(\rounded_q[16]_i_4_n_0 ),
        .O(\rounded_q[16]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hF4F7)) 
    \rounded_q[16]_i_4 
       (.I0(p_0_in[7]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[15]),
        .O(\rounded_q[16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[17]_i_1 
       (.I0(\rounded_q[17]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[23]_i_3_n_14 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[18]_i_2_n_0 ),
        .O(round_jam32_return[17]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[17]_i_2 
       (.I0(\rounded_q[19]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[17]_i_3_n_0 ),
        .O(\rounded_q[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \rounded_q[17]_i_3 
       (.I0(p_0_in[4]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[12]),
        .I4(\rounded_q[6]_i_3_n_0 ),
        .I5(\rounded_q[17]_i_4_n_0 ),
        .O(\rounded_q[17]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hF4F7)) 
    \rounded_q[17]_i_4 
       (.I0(p_0_in[8]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[16]),
        .O(\rounded_q[17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[18]_i_1 
       (.I0(\rounded_q[18]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[23]_i_3_n_13 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[19]_i_2_n_0 ),
        .O(round_jam32_return[18]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[18]_i_2 
       (.I0(\rounded_q[20]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[18]_i_3_n_0 ),
        .O(\rounded_q[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \rounded_q[18]_i_3 
       (.I0(p_0_in[5]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[13]),
        .I4(\rounded_q[6]_i_3_n_0 ),
        .I5(\rounded_q[18]_i_4_n_0 ),
        .O(\rounded_q[18]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hF4F7)) 
    \rounded_q[18]_i_4 
       (.I0(p_0_in[9]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[17]),
        .O(\rounded_q[18]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[19]_i_1 
       (.I0(\rounded_q[19]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[23]_i_3_n_12 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[20]_i_2_n_0 ),
        .O(round_jam32_return[19]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[19]_i_2 
       (.I0(\rounded_q[21]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[19]_i_3_n_0 ),
        .O(\rounded_q[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \rounded_q[19]_i_3 
       (.I0(p_0_in[6]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[14]),
        .I4(\rounded_q[6]_i_3_n_0 ),
        .I5(\rounded_q[23]_i_13_n_0 ),
        .O(\rounded_q[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAFFAAFEAAAAAABA)) 
    \rounded_q[1]_i_1 
       (.I0(\rounded_q[1]_i_2_n_0 ),
        .I1(\product_shift_q_reg_n_0_[4] ),
        .I2(p_0_in[3]),
        .I3(\product_shift_q_reg_n_0_[5] ),
        .I4(\rounded_q[1]_i_3_n_0 ),
        .I5(\rounded_q_reg[7]_i_3_n_14 ),
        .O(round_jam32_return[1]));
  LUT6 #(
    .INIT(64'h0004000000000000)) 
    \rounded_q[1]_i_2 
       (.I0(\rounded_q[6]_i_5_n_0 ),
        .I1(p_0_in[2]),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(\rounded_q[6]_i_3_n_0 ),
        .I4(\rounded_q[31]_i_8_n_0 ),
        .I5(\product_shift_q_reg_n_0_[1] ),
        .O(\rounded_q[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \rounded_q[1]_i_3 
       (.I0(\product_shift_q_reg_n_0_[3] ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[2] ),
        .O(\rounded_q[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[20]_i_1 
       (.I0(\rounded_q[20]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[23]_i_3_n_11 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[21]_i_2_n_0 ),
        .O(round_jam32_return[20]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[20]_i_2 
       (.I0(\rounded_q[22]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[20]_i_3_n_0 ),
        .O(\rounded_q[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \rounded_q[20]_i_3 
       (.I0(p_0_in[7]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[15]),
        .I4(\rounded_q[6]_i_3_n_0 ),
        .I5(\rounded_q[24]_i_4_n_0 ),
        .O(\rounded_q[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[21]_i_1 
       (.I0(\rounded_q[22]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[21]_i_2_n_0 ),
        .I4(\rounded_q_reg[23]_i_3_n_10 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[21]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[21]_i_2 
       (.I0(\rounded_q[23]_i_4_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[21]_i_3_n_0 ),
        .O(\rounded_q[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \rounded_q[21]_i_3 
       (.I0(p_0_in[8]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[16]),
        .I4(\rounded_q[6]_i_3_n_0 ),
        .I5(\rounded_q[25]_i_3_n_0 ),
        .O(\rounded_q[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[22]_i_1 
       (.I0(\rounded_q[23]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[22]_i_2_n_0 ),
        .I4(\rounded_q_reg[23]_i_3_n_9 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[22]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[22]_i_2 
       (.I0(\rounded_q[24]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[22]_i_3_n_0 ),
        .O(\rounded_q[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF4F7FFFFF4F70000)) 
    \rounded_q[22]_i_3 
       (.I0(p_0_in[9]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(\rounded_q[6]_i_4_n_0 ),
        .I3(p_0_in[17]),
        .I4(\rounded_q[6]_i_3_n_0 ),
        .I5(\rounded_q[26]_i_3_n_0 ),
        .O(\rounded_q[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[23]_i_1 
       (.I0(\rounded_q[23]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[23]_i_3_n_8 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[24]_i_2_n_0 ),
        .O(round_jam32_return[23]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \rounded_q[23]_i_10 
       (.I0(\rounded_q[23]_i_17_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[23]_i_19_n_0 ),
        .I3(\rounded_q[23]_i_16_n_0 ),
        .I4(\rounded_q[23]_i_18_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[18]));
  LUT6 #(
    .INIT(64'hB8B8B8B8FF33CC00)) 
    \rounded_q[23]_i_11 
       (.I0(\rounded_q[23]_i_17_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[23]_i_19_n_0 ),
        .I3(\rounded_q[23]_i_18_n_0 ),
        .I4(\rounded_q[23]_i_20_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[17]));
  LUT6 #(
    .INIT(64'hFF33CC00B8B8B8B8)) 
    \rounded_q[23]_i_12 
       (.I0(\rounded_q[23]_i_19_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[23]_i_21_n_0 ),
        .I3(\rounded_q[23]_i_18_n_0 ),
        .I4(\rounded_q[23]_i_20_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[16]));
  LUT5 #(
    .INIT(32'hCF44CF77)) 
    \rounded_q[23]_i_13 
       (.I0(p_0_in[10]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(p_0_in[2]),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[18]),
        .O(\rounded_q[23]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \rounded_q[23]_i_14 
       (.I0(p_0_in[29]),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(p_0_in[33]),
        .I3(\product_shift_q_reg_n_0_[3] ),
        .I4(p_0_in[25]),
        .I5(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[23]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \rounded_q[23]_i_15 
       (.I0(p_0_in[28]),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(p_0_in[32]),
        .I3(\product_shift_q_reg_n_0_[3] ),
        .I4(p_0_in[24]),
        .I5(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[23]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \rounded_q[23]_i_16 
       (.I0(p_0_in[27]),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(p_0_in[31]),
        .I3(\product_shift_q_reg_n_0_[3] ),
        .I4(p_0_in[23]),
        .I5(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[23]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h0000000030BB3088)) 
    \rounded_q[23]_i_17 
       (.I0(p_0_in[26]),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(p_0_in[30]),
        .I3(\product_shift_q_reg_n_0_[3] ),
        .I4(p_0_in[22]),
        .I5(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[23]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rounded_q[23]_i_18 
       (.I0(p_0_in[33]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[25]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[23]_i_22_n_0 ),
        .O(\rounded_q[23]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rounded_q[23]_i_19 
       (.I0(p_0_in[32]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[24]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[23]_i_23_n_0 ),
        .O(\rounded_q[23]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hEFFB2FF8E00B2008)) 
    \rounded_q[23]_i_2 
       (.I0(\rounded_q[25]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[29]_i_3_n_0 ),
        .I5(\rounded_q[23]_i_4_n_0 ),
        .O(\rounded_q[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rounded_q[23]_i_20 
       (.I0(p_0_in[31]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[23]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[23]_i_24_n_0 ),
        .O(\rounded_q[23]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h00B8FFFF00B80000)) 
    \rounded_q[23]_i_21 
       (.I0(p_0_in[30]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[22]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[23]_i_25_n_0 ),
        .O(\rounded_q[23]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    \rounded_q[23]_i_22 
       (.I0(p_0_in[29]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[21]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[23]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    \rounded_q[23]_i_23 
       (.I0(p_0_in[28]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[20]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[23]_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    \rounded_q[23]_i_24 
       (.I0(p_0_in[27]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[19]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[23]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h00B8)) 
    \rounded_q[23]_i_25 
       (.I0(p_0_in[26]),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(p_0_in[18]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[23]_i_25_n_0 ));
  LUT5 #(
    .INIT(32'hEEEB2228)) 
    \rounded_q[23]_i_4 
       (.I0(\rounded_q[23]_i_13_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[27]_i_4_n_0 ),
        .O(\rounded_q[23]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[23]_i_5 
       (.I0(\rounded_q[31]_i_33_n_0 ),
        .I1(\rounded_q[31]_i_34_n_0 ),
        .I2(\product_shift_q_reg_n_0_[0] ),
        .I3(\rounded_q[31]_i_32_n_0 ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q[23]_i_14_n_0 ),
        .O(p_1_in__0[23]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[23]_i_6 
       (.I0(\rounded_q[31]_i_32_n_0 ),
        .I1(\rounded_q[23]_i_14_n_0 ),
        .I2(\product_shift_q_reg_n_0_[0] ),
        .I3(\rounded_q[31]_i_34_n_0 ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q[23]_i_15_n_0 ),
        .O(p_1_in__0[22]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[23]_i_7 
       (.I0(\rounded_q[31]_i_34_n_0 ),
        .I1(\rounded_q[23]_i_15_n_0 ),
        .I2(\product_shift_q_reg_n_0_[0] ),
        .I3(\rounded_q[23]_i_14_n_0 ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q[23]_i_16_n_0 ),
        .O(p_1_in__0[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[23]_i_8 
       (.I0(\rounded_q[23]_i_14_n_0 ),
        .I1(\rounded_q[23]_i_16_n_0 ),
        .I2(\product_shift_q_reg_n_0_[0] ),
        .I3(\rounded_q[23]_i_15_n_0 ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q[23]_i_17_n_0 ),
        .O(p_1_in__0[20]));
  LUT6 #(
    .INIT(64'hB8B8B8B8FF33CC00)) 
    \rounded_q[23]_i_9 
       (.I0(\rounded_q[23]_i_15_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[23]_i_17_n_0 ),
        .I3(\rounded_q[23]_i_16_n_0 ),
        .I4(\rounded_q[23]_i_18_n_0 ),
        .I5(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[19]));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[24]_i_1 
       (.I0(\rounded_q[25]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[24]_i_2_n_0 ),
        .I4(\rounded_q_reg[31]_i_5_n_15 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[24]));
  LUT6 #(
    .INIT(64'hEFFB2FF8E00B2008)) 
    \rounded_q[24]_i_2 
       (.I0(\rounded_q[26]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[28]_i_3_n_0 ),
        .I5(\rounded_q[24]_i_3_n_0 ),
        .O(\rounded_q[24]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hEEEB2228)) 
    \rounded_q[24]_i_3 
       (.I0(\rounded_q[24]_i_4_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[28]_i_5_n_0 ),
        .O(\rounded_q[24]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hCF44CF77)) 
    \rounded_q[24]_i_4 
       (.I0(p_0_in[11]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(p_0_in[3]),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[19]),
        .O(\rounded_q[24]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[25]_i_1 
       (.I0(\rounded_q[25]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[31]_i_5_n_14 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[26]_i_2_n_0 ),
        .O(round_jam32_return[25]));
  LUT6 #(
    .INIT(64'hFEEFF22F0EE00220)) 
    \rounded_q[25]_i_2 
       (.I0(\rounded_q[25]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[29]_i_3_n_0 ),
        .I5(\rounded_q[27]_i_3_n_0 ),
        .O(\rounded_q[25]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hCF44CF77)) 
    \rounded_q[25]_i_3 
       (.I0(p_0_in[12]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(p_0_in[4]),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[20]),
        .O(\rounded_q[25]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[26]_i_1 
       (.I0(\rounded_q[27]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[26]_i_2_n_0 ),
        .I4(\rounded_q_reg[31]_i_5_n_13 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[26]));
  LUT6 #(
    .INIT(64'hFEEFF22F0EE00220)) 
    \rounded_q[26]_i_2 
       (.I0(\rounded_q[26]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[28]_i_3_n_0 ),
        .I5(\rounded_q[28]_i_4_n_0 ),
        .O(\rounded_q[26]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hCF44CF77)) 
    \rounded_q[26]_i_3 
       (.I0(p_0_in[13]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(p_0_in[5]),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[21]),
        .O(\rounded_q[26]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[27]_i_1 
       (.I0(\rounded_q[28]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[27]_i_2_n_0 ),
        .I4(\rounded_q_reg[31]_i_5_n_12 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[27]));
  LUT6 #(
    .INIT(64'hEFFB2FF8E00B2008)) 
    \rounded_q[27]_i_2 
       (.I0(\rounded_q[29]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[29]_i_4_n_0 ),
        .I5(\rounded_q[27]_i_3_n_0 ),
        .O(\rounded_q[27]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hEEEB2228)) 
    \rounded_q[27]_i_3 
       (.I0(\rounded_q[27]_i_4_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[27]_i_5_n_0 ),
        .O(\rounded_q[27]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hCF44CF77)) 
    \rounded_q[27]_i_4 
       (.I0(p_0_in[14]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(p_0_in[6]),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[22]),
        .O(\rounded_q[27]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \rounded_q[27]_i_5 
       (.I0(p_0_in[2]),
        .I1(p_0_in[18]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[10]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[26]),
        .O(\rounded_q[27]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[28]_i_1 
       (.I0(\rounded_q[29]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[28]_i_2_n_0 ),
        .I4(\rounded_q_reg[31]_i_5_n_11 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[28]));
  LUT6 #(
    .INIT(64'hE2FFFFB8E20000B8)) 
    \rounded_q[28]_i_2 
       (.I0(\rounded_q[28]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\rounded_q[31]_i_10_n_0 ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q[28]_i_4_n_0 ),
        .O(\rounded_q[28]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hCF44CF77)) 
    \rounded_q[28]_i_3 
       (.I0(p_0_in[17]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(p_0_in[9]),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[25]),
        .O(\rounded_q[28]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hEEEB2228)) 
    \rounded_q[28]_i_4 
       (.I0(\rounded_q[28]_i_5_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[28]_i_6_n_0 ),
        .O(\rounded_q[28]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hCF44CF77)) 
    \rounded_q[28]_i_5 
       (.I0(p_0_in[15]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(p_0_in[7]),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[23]),
        .O(\rounded_q[28]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \rounded_q[28]_i_6 
       (.I0(p_0_in[3]),
        .I1(p_0_in[19]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[11]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[27]),
        .O(\rounded_q[28]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF44F444F444F4)) 
    \rounded_q[29]_i_1 
       (.I0(\rounded_q[29]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[31]_i_5_n_10 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q_reg[30]_i_2_n_0 ),
        .I5(\rounded_q[31]_i_4_n_0 ),
        .O(round_jam32_return[29]));
  LUT6 #(
    .INIT(64'h0EE00220FEEFF22F)) 
    \rounded_q[29]_i_2 
       (.I0(\rounded_q[29]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[29]_i_4_n_0 ),
        .I5(\rounded_q_reg[31]_i_22_n_0 ),
        .O(\rounded_q[29]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hCF44CF77)) 
    \rounded_q[29]_i_3 
       (.I0(p_0_in[16]),
        .I1(\rounded_q[6]_i_5_n_0 ),
        .I2(p_0_in[8]),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[24]),
        .O(\rounded_q[29]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \rounded_q[29]_i_4 
       (.I0(p_0_in[4]),
        .I1(p_0_in[20]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[12]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[28]),
        .O(\rounded_q[29]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h444F444FFFFF444F)) 
    \rounded_q[2]_i_1 
       (.I0(\rounded_q[3]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[2]_i_2_n_0 ),
        .I3(\rounded_q[2]_i_3_n_0 ),
        .I4(\rounded_q_reg[7]_i_3_n_13 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[2]));
  LUT6 #(
    .INIT(64'h57FFFFFEFFFFFFFF)) 
    \rounded_q[2]_i_2 
       (.I0(\product_shift_q_reg_n_0_[3] ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[2] ),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[3]),
        .O(\rounded_q[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \rounded_q[2]_i_3 
       (.I0(\product_shift_q_reg_n_0_[1] ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[5] ),
        .O(\rounded_q[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888F888FFFFF888)) 
    \rounded_q[30]_i_1 
       (.I0(\rounded_q[31]_i_4_n_0 ),
        .I1(\rounded_q[31]_i_7_n_0 ),
        .I2(\rounded_q_reg[30]_i_2_n_0 ),
        .I3(\rounded_q[31]_i_8_n_0 ),
        .I4(\rounded_q_reg[31]_i_5_n_9 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[30]));
  LUT2 #(
    .INIT(4'h9)) 
    \rounded_q[30]_i_3 
       (.I0(\product_shift_q_reg_n_0_[0] ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .O(\rounded_q[30]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[30]_i_6 
       (.I0(p_0_in[5]),
        .I1(p_0_in[21]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[13]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[29]),
        .O(\rounded_q[30]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8F808F8F8F808080)) 
    \rounded_q[30]_i_7 
       (.I0(\product_shift_q_reg_n_0_[4] ),
        .I1(p_0_in[17]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[9]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[25]),
        .O(\rounded_q[30]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[30]_i_8 
       (.I0(p_0_in[7]),
        .I1(p_0_in[23]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[15]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[31]),
        .O(\rounded_q[30]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[30]_i_9 
       (.I0(p_0_in[3]),
        .I1(p_0_in[19]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[11]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[27]),
        .O(\rounded_q[30]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFF00000000)) 
    \rounded_q[31]_i_1 
       (.I0(round_valid),
        .I1(rom_valid),
        .I2(out_ready),
        .I3(out_valid),
        .I4(level_valid),
        .I5(detect_valid),
        .O(round_overflow));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \rounded_q[31]_i_10 
       (.I0(p_0_in[5]),
        .I1(p_0_in[21]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[13]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[29]),
        .O(\rounded_q[31]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h5050303F5F5F303F)) 
    \rounded_q[31]_i_11 
       (.I0(p_0_in[9]),
        .I1(p_0_in[25]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[33]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[17]),
        .O(\rounded_q[31]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    \rounded_q[31]_i_12 
       (.I0(\product_shift_q_reg_n_0_[3] ),
        .I1(p_0_in[33]),
        .I2(\product_shift_q_reg_n_0_[4] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\product_shift_q_reg_n_0_[2] ),
        .O(p_1_in__0[31]));
  LUT5 #(
    .INIT(32'h04FF0400)) 
    \rounded_q[31]_i_13 
       (.I0(\product_shift_q_reg_n_0_[2] ),
        .I1(\rounded_q[31]_i_25_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\rounded_q[31]_i_26_n_0 ),
        .O(p_1_in__0[30]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[31]_i_14 
       (.I0(\rounded_q[31]_i_26_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[31]_i_27_n_0 ),
        .O(p_1_in__0[29]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[31]_i_15 
       (.I0(\rounded_q[31]_i_27_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[31]_i_28_n_0 ),
        .O(p_1_in__0[28]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[31]_i_16 
       (.I0(\rounded_q[31]_i_28_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[31]_i_29_n_0 ),
        .O(p_1_in__0[27]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[31]_i_17 
       (.I0(\rounded_q[31]_i_29_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[31]_i_30_n_0 ),
        .O(p_1_in__0[26]));
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \rounded_q[31]_i_18 
       (.I0(\rounded_q[31]_i_31_n_0 ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\rounded_q[31]_i_32_n_0 ),
        .I3(\rounded_q[31]_i_30_n_0 ),
        .I4(\product_shift_q_reg_n_0_[0] ),
        .O(p_1_in__0[25]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[31]_i_19 
       (.I0(\rounded_q[31]_i_31_n_0 ),
        .I1(\rounded_q[31]_i_32_n_0 ),
        .I2(\product_shift_q_reg_n_0_[0] ),
        .I3(\rounded_q[31]_i_33_n_0 ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q[31]_i_34_n_0 ),
        .O(p_1_in__0[24]));
  LUT6 #(
    .INIT(64'hFFFF44F444F444F4)) 
    \rounded_q[31]_i_2 
       (.I0(\rounded_q[31]_i_3_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q_reg[31]_i_5_n_8 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_7_n_0 ),
        .I5(\rounded_q[31]_i_8_n_0 ),
        .O(round_jam32_return[31]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[31]_i_20 
       (.I0(p_0_in[4]),
        .I1(p_0_in[20]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[12]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[28]),
        .O(\rounded_q[31]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[31]_i_21 
       (.I0(p_0_in[8]),
        .I1(p_0_in[24]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[16]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[32]),
        .O(\rounded_q[31]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[31]_i_23 
       (.I0(p_0_in[31]),
        .I1(p_0_in[15]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[23]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[7]),
        .O(\rounded_q[31]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[31]_i_24 
       (.I0(p_0_in[27]),
        .I1(p_0_in[11]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[19]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[3]),
        .O(\rounded_q[31]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \rounded_q[31]_i_25 
       (.I0(\product_shift_q_reg_n_0_[4] ),
        .I1(p_0_in[33]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .O(\rounded_q[31]_i_25_n_0 ));
  LUT5 #(
    .INIT(32'h00000010)) 
    \rounded_q[31]_i_26 
       (.I0(\product_shift_q_reg_n_0_[2] ),
        .I1(\product_shift_q_reg_n_0_[4] ),
        .I2(p_0_in[32]),
        .I3(\product_shift_q_reg_n_0_[3] ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .O(\rounded_q[31]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000B08)) 
    \rounded_q[31]_i_27 
       (.I0(p_0_in[33]),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[31]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(\product_shift_q_reg_n_0_[2] ),
        .O(\rounded_q[31]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000B08)) 
    \rounded_q[31]_i_28 
       (.I0(p_0_in[32]),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[30]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(\product_shift_q_reg_n_0_[2] ),
        .O(\rounded_q[31]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h0004FFFF00040000)) 
    \rounded_q[31]_i_29 
       (.I0(\product_shift_q_reg_n_0_[3] ),
        .I1(p_0_in[31]),
        .I2(\product_shift_q_reg_n_0_[4] ),
        .I3(\product_shift_q_reg_n_0_[2] ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q[31]_i_31_n_0 ),
        .O(\rounded_q[31]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h54FF55CF04FF55C0)) 
    \rounded_q[31]_i_3 
       (.I0(\rounded_q[31]_i_9_n_0 ),
        .I1(\rounded_q[31]_i_10_n_0 ),
        .I2(\product_shift_q_reg_n_0_[2] ),
        .I3(\product_shift_q_reg_n_0_[1] ),
        .I4(\product_shift_q_reg_n_0_[0] ),
        .I5(\rounded_q[31]_i_11_n_0 ),
        .O(\rounded_q[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0004FFFF00040000)) 
    \rounded_q[31]_i_30 
       (.I0(\product_shift_q_reg_n_0_[3] ),
        .I1(p_0_in[30]),
        .I2(\product_shift_q_reg_n_0_[4] ),
        .I3(\product_shift_q_reg_n_0_[2] ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q[31]_i_33_n_0 ),
        .O(\rounded_q[31]_i_30_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h00000B08)) 
    \rounded_q[31]_i_31 
       (.I0(p_0_in[33]),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[4] ),
        .I3(p_0_in[29]),
        .I4(\product_shift_q_reg_n_0_[3] ),
        .O(\rounded_q[31]_i_31_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \rounded_q[31]_i_32 
       (.I0(p_0_in[31]),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[4] ),
        .I3(p_0_in[27]),
        .I4(\product_shift_q_reg_n_0_[3] ),
        .O(\rounded_q[31]_i_32_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \rounded_q[31]_i_33 
       (.I0(p_0_in[32]),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[4] ),
        .I3(p_0_in[28]),
        .I4(\product_shift_q_reg_n_0_[3] ),
        .O(\rounded_q[31]_i_33_n_0 ));
  LUT5 #(
    .INIT(32'h00000B08)) 
    \rounded_q[31]_i_34 
       (.I0(p_0_in[30]),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[4] ),
        .I3(p_0_in[26]),
        .I4(\product_shift_q_reg_n_0_[3] ),
        .O(\rounded_q[31]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[31]_i_35 
       (.I0(p_0_in[6]),
        .I1(p_0_in[22]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[14]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[30]),
        .O(\rounded_q[31]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[31]_i_36 
       (.I0(p_0_in[2]),
        .I1(p_0_in[18]),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[10]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .I5(p_0_in[26]),
        .O(\rounded_q[31]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h0A0A0A0A0A0A0A09)) 
    \rounded_q[31]_i_4 
       (.I0(\product_shift_q_reg_n_0_[5] ),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(\product_shift_q_reg_n_0_[0] ),
        .I3(\product_shift_q_reg_n_0_[1] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    \rounded_q[31]_i_6 
       (.I0(\product_shift_q_reg_n_0_[5] ),
        .I1(\product_shift_q_reg_n_0_[3] ),
        .I2(\product_shift_q_reg_n_0_[0] ),
        .I3(\product_shift_q_reg_n_0_[1] ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\product_shift_q_reg_n_0_[4] ),
        .O(\rounded_q[31]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hE2FFFFB8E20000B8)) 
    \rounded_q[31]_i_7 
       (.I0(\rounded_q[31]_i_20_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\rounded_q[31]_i_21_n_0 ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .I5(\rounded_q_reg[31]_i_22_n_0 ),
        .O(\rounded_q[31]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rounded_q[31]_i_8 
       (.I0(\product_shift_q_reg_n_0_[5] ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .O(\rounded_q[31]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[31]_i_9 
       (.I0(\rounded_q[31]_i_23_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\rounded_q[31]_i_24_n_0 ),
        .O(\rounded_q[31]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[3]_i_1 
       (.I0(\rounded_q[4]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[3]_i_2_n_0 ),
        .I4(\rounded_q_reg[7]_i_3_n_12 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[3]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF4FFF7)) 
    \rounded_q[3]_i_2 
       (.I0(p_0_in[4]),
        .I1(\rounded_q[30]_i_3_n_0 ),
        .I2(\rounded_q[6]_i_3_n_0 ),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[2]),
        .I5(\rounded_q[6]_i_5_n_0 ),
        .O(\rounded_q[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[4]_i_1 
       (.I0(\rounded_q[5]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[4]_i_2_n_0 ),
        .I4(\rounded_q_reg[7]_i_3_n_11 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[4]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF4FFF7)) 
    \rounded_q[4]_i_2 
       (.I0(p_0_in[5]),
        .I1(\rounded_q[30]_i_3_n_0 ),
        .I2(\rounded_q[6]_i_3_n_0 ),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[3]),
        .I5(\rounded_q[6]_i_5_n_0 ),
        .O(\rounded_q[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[5]_i_1 
       (.I0(\rounded_q[5]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_8_n_0 ),
        .I2(\rounded_q_reg[7]_i_3_n_10 ),
        .I3(\rounded_q[31]_i_6_n_0 ),
        .I4(\rounded_q[31]_i_4_n_0 ),
        .I5(\rounded_q[6]_i_2_n_0 ),
        .O(round_jam32_return[5]));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBB8BBBB)) 
    \rounded_q[5]_i_2 
       (.I0(\rounded_q[7]_i_4_n_0 ),
        .I1(\rounded_q[30]_i_3_n_0 ),
        .I2(\rounded_q[6]_i_3_n_0 ),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[4]),
        .I5(\rounded_q[6]_i_5_n_0 ),
        .O(\rounded_q[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[6]_i_1 
       (.I0(\rounded_q[7]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[6]_i_2_n_0 ),
        .I4(\rounded_q_reg[7]_i_3_n_9 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[6]));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBB8BBBB)) 
    \rounded_q[6]_i_2 
       (.I0(\rounded_q[8]_i_3_n_0 ),
        .I1(\rounded_q[30]_i_3_n_0 ),
        .I2(\rounded_q[6]_i_3_n_0 ),
        .I3(\rounded_q[6]_i_4_n_0 ),
        .I4(p_0_in[5]),
        .I5(\rounded_q[6]_i_5_n_0 ),
        .O(\rounded_q[6]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h56)) 
    \rounded_q[6]_i_3 
       (.I0(\product_shift_q_reg_n_0_[2] ),
        .I1(\product_shift_q_reg_n_0_[1] ),
        .I2(\product_shift_q_reg_n_0_[0] ),
        .O(\rounded_q[6]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h55555556)) 
    \rounded_q[6]_i_4 
       (.I0(\product_shift_q_reg_n_0_[4] ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[0] ),
        .I4(\product_shift_q_reg_n_0_[3] ),
        .O(\rounded_q[6]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h5556)) 
    \rounded_q[6]_i_5 
       (.I0(\product_shift_q_reg_n_0_[3] ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\product_shift_q_reg_n_0_[2] ),
        .O(\rounded_q[6]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[7]_i_1 
       (.I0(\rounded_q[8]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[7]_i_2_n_0 ),
        .I4(\rounded_q_reg[7]_i_3_n_8 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_10 
       (.I0(\rounded_q[7]_i_19_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_20_n_0 ),
        .O(p_1_in__0[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_11 
       (.I0(\rounded_q[7]_i_20_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_21_n_0 ),
        .O(p_1_in__0[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_12 
       (.I0(\rounded_q[7]_i_21_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_14_n_0 ),
        .O(p_1_in__0[1]));
  LUT6 #(
    .INIT(64'h4B4B78784B487838)) 
    \rounded_q[7]_i_13 
       (.I0(\rounded_q[7]_i_14_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_15_n_0 ),
        .I3(\rounded_q[7]_i_22_n_0 ),
        .I4(\rounded_q[7]_i_23_n_0 ),
        .I5(\rounded_q[7]_i_24_n_0 ),
        .O(\rounded_q[7]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \rounded_q[7]_i_14 
       (.I0(\rounded_q[7]_i_25_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\rounded_q[7]_i_26_n_0 ),
        .I3(\product_shift_q_reg_n_0_[1] ),
        .I4(\rounded_q[31]_i_9_n_0 ),
        .O(\rounded_q[7]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_15 
       (.I0(\rounded_q[7]_i_27_n_0 ),
        .I1(\rounded_q[7]_i_28_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[7]_i_29_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[7]_i_30_n_0 ),
        .O(\rounded_q[7]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_16 
       (.I0(\rounded_q[15]_i_24_n_0 ),
        .I1(\rounded_q[15]_i_28_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[15]_i_26_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[7]_i_25_n_0 ),
        .O(\rounded_q[7]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_17 
       (.I0(\rounded_q[15]_i_25_n_0 ),
        .I1(\rounded_q[15]_i_29_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[15]_i_27_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[7]_i_27_n_0 ),
        .O(\rounded_q[7]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_18 
       (.I0(\rounded_q[15]_i_26_n_0 ),
        .I1(\rounded_q[7]_i_25_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[15]_i_28_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[31]_i_23_n_0 ),
        .O(\rounded_q[7]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_19 
       (.I0(\rounded_q[15]_i_27_n_0 ),
        .I1(\rounded_q[7]_i_27_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[15]_i_29_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[7]_i_29_n_0 ),
        .O(\rounded_q[7]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[7]_i_2 
       (.I0(\rounded_q[9]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[7]_i_4_n_0 ),
        .O(\rounded_q[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_20 
       (.I0(\rounded_q[15]_i_28_n_0 ),
        .I1(\rounded_q[31]_i_23_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[7]_i_25_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[7]_i_26_n_0 ),
        .O(\rounded_q[7]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_21 
       (.I0(\rounded_q[15]_i_29_n_0 ),
        .I1(\rounded_q[7]_i_29_n_0 ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[7]_i_27_n_0 ),
        .I4(\product_shift_q_reg_n_0_[2] ),
        .I5(\rounded_q[7]_i_28_n_0 ),
        .O(\rounded_q[7]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA8A8AAAA08A80)) 
    \rounded_q[7]_i_22 
       (.I0(\product_shift_q_reg_n_0_[1] ),
        .I1(\rounded_q[7]_i_26_n_0 ),
        .I2(\product_shift_q_reg_n_0_[2] ),
        .I3(\rounded_q[7]_i_31_n_0 ),
        .I4(\rounded_q[7]_i_29_n_0 ),
        .I5(\rounded_q[7]_i_30_n_0 ),
        .O(\rounded_q[7]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'hFF00B8B8)) 
    \rounded_q[7]_i_23 
       (.I0(\rounded_q[7]_i_26_n_0 ),
        .I1(\product_shift_q_reg_n_0_[2] ),
        .I2(\rounded_q[7]_i_31_n_0 ),
        .I3(\rounded_q[31]_i_9_n_0 ),
        .I4(\product_shift_q_reg_n_0_[1] ),
        .O(\rounded_q[7]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'hFFAEAEAEFFAEFFAE)) 
    \rounded_q[7]_i_24 
       (.I0(\rounded_q[7]_i_32_n_0 ),
        .I1(\product_shift_q_reg_n_0_[4] ),
        .I2(\rounded_q[7]_i_33_n_0 ),
        .I3(\product_shift_q_reg_n_0_[3] ),
        .I4(\rounded_q[7]_i_34_n_0 ),
        .I5(\rounded_q[7]_i_35_n_0 ),
        .O(\rounded_q[7]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_25 
       (.I0(p_0_in[33]),
        .I1(p_0_in[17]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[25]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[9]),
        .O(\rounded_q[7]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_26 
       (.I0(p_0_in[29]),
        .I1(p_0_in[13]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[21]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[5]),
        .O(\rounded_q[7]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_27 
       (.I0(p_0_in[32]),
        .I1(p_0_in[16]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[24]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[8]),
        .O(\rounded_q[7]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_28 
       (.I0(p_0_in[28]),
        .I1(p_0_in[12]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[20]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[4]),
        .O(\rounded_q[7]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_29 
       (.I0(p_0_in[30]),
        .I1(p_0_in[14]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[22]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[6]),
        .O(\rounded_q[7]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rounded_q[7]_i_30 
       (.I0(p_0_in[26]),
        .I1(p_0_in[10]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(p_0_in[18]),
        .I4(\product_shift_q_reg_n_0_[4] ),
        .I5(p_0_in[2]),
        .O(\rounded_q[7]_i_30_n_0 ));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \rounded_q[7]_i_31 
       (.I0(p_0_in[25]),
        .I1(p_0_in[9]),
        .I2(\product_shift_q_reg_n_0_[3] ),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[17]),
        .O(\rounded_q[7]_i_31_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \rounded_q[7]_i_32 
       (.I0(\product_shift_q_reg_n_0_[2] ),
        .I1(\rounded_q[7]_i_28_n_0 ),
        .I2(\rounded_q[31]_i_24_n_0 ),
        .I3(\rounded_q[7]_i_30_n_0 ),
        .I4(\rounded_q[7]_i_31_n_0 ),
        .O(\rounded_q[7]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \rounded_q[7]_i_33 
       (.I0(\rounded_q[7]_i_36_n_0 ),
        .I1(\rounded_q[7]_i_37_n_0 ),
        .I2(\rounded_q[7]_i_38_n_0 ),
        .I3(p_0_in[2]),
        .I4(p_0_in[16]),
        .I5(p_0_in[8]),
        .O(\rounded_q[7]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFBBFCB8)) 
    \rounded_q[7]_i_34 
       (.I0(p_0_in[18]),
        .I1(\product_shift_q_reg_n_0_[4] ),
        .I2(p_0_in[2]),
        .I3(p_0_in[20]),
        .I4(p_0_in[4]),
        .I5(\rounded_q[7]_i_39_n_0 ),
        .O(\rounded_q[7]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000440347)) 
    \rounded_q[7]_i_35 
       (.I0(p_0_in[21]),
        .I1(\product_shift_q_reg_n_0_[4] ),
        .I2(p_0_in[5]),
        .I3(p_0_in[22]),
        .I4(p_0_in[6]),
        .I5(\rounded_q[7]_i_40_n_0 ),
        .O(\rounded_q[7]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000007)) 
    \rounded_q[7]_i_36 
       (.I0(\product_shift_q_reg_n_0_[3] ),
        .I1(p_0_in[17]),
        .I2(p_0_in[7]),
        .I3(p_0_in[5]),
        .I4(p_0_in[13]),
        .I5(p_0_in[4]),
        .O(\rounded_q[7]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \rounded_q[7]_i_37 
       (.I0(p_0_in[6]),
        .I1(p_0_in[11]),
        .I2(p_0_in[9]),
        .I3(p_0_in[14]),
        .O(\rounded_q[7]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \rounded_q[7]_i_38 
       (.I0(p_0_in[3]),
        .I1(p_0_in[12]),
        .I2(p_0_in[10]),
        .I3(p_0_in[15]),
        .O(\rounded_q[7]_i_38_n_0 ));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    \rounded_q[7]_i_39 
       (.I0(p_0_in[8]),
        .I1(p_0_in[24]),
        .I2(p_0_in[7]),
        .I3(\product_shift_q_reg_n_0_[4] ),
        .I4(p_0_in[23]),
        .O(\rounded_q[7]_i_39_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF4F7)) 
    \rounded_q[7]_i_4 
       (.I0(p_0_in[2]),
        .I1(\rounded_q[6]_i_3_n_0 ),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[6]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .O(\rounded_q[7]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_40 
       (.I0(p_0_in[19]),
        .I1(\product_shift_q_reg_n_0_[4] ),
        .I2(p_0_in[3]),
        .O(\rounded_q[7]_i_40_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_5 
       (.I0(\rounded_q[7]_i_14_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_15_n_0 ),
        .O(p_1_in));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_6 
       (.I0(\rounded_q[15]_i_21_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_16_n_0 ),
        .O(p_1_in__0[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_7 
       (.I0(\rounded_q[7]_i_16_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_17_n_0 ),
        .O(p_1_in__0[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_8 
       (.I0(\rounded_q[7]_i_17_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_18_n_0 ),
        .O(p_1_in__0[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    \rounded_q[7]_i_9 
       (.I0(\rounded_q[7]_i_18_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\rounded_q[7]_i_19_n_0 ),
        .O(p_1_in__0[4]));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[8]_i_1 
       (.I0(\rounded_q[9]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[8]_i_2_n_0 ),
        .I4(\rounded_q_reg[15]_i_3_n_15 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[8]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[8]_i_2 
       (.I0(\rounded_q[10]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[8]_i_3_n_0 ),
        .O(\rounded_q[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF4F7)) 
    \rounded_q[8]_i_3 
       (.I0(p_0_in[3]),
        .I1(\rounded_q[6]_i_3_n_0 ),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[7]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .O(\rounded_q[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \rounded_q[9]_i_1 
       (.I0(\rounded_q[10]_i_2_n_0 ),
        .I1(\rounded_q[31]_i_4_n_0 ),
        .I2(\rounded_q[31]_i_8_n_0 ),
        .I3(\rounded_q[9]_i_2_n_0 ),
        .I4(\rounded_q_reg[15]_i_3_n_14 ),
        .I5(\rounded_q[31]_i_6_n_0 ),
        .O(round_jam32_return[9]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'hBE82)) 
    \rounded_q[9]_i_2 
       (.I0(\rounded_q[11]_i_3_n_0 ),
        .I1(\product_shift_q_reg_n_0_[0] ),
        .I2(\product_shift_q_reg_n_0_[1] ),
        .I3(\rounded_q[9]_i_3_n_0 ),
        .O(\rounded_q[9]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF4F7)) 
    \rounded_q[9]_i_3 
       (.I0(p_0_in[4]),
        .I1(\rounded_q[6]_i_3_n_0 ),
        .I2(\rounded_q[6]_i_5_n_0 ),
        .I3(p_0_in[8]),
        .I4(\rounded_q[6]_i_4_n_0 ),
        .O(\rounded_q[9]_i_3_n_0 ));
  FDRE \rounded_q_reg[0] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[0]),
        .Q(rounded_q[0]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[10] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[10]),
        .Q(rounded_q[10]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[11] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[11]),
        .Q(rounded_q[11]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[12] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[12]),
        .Q(rounded_q[12]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[13] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[13]),
        .Q(rounded_q[13]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[14] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[14]),
        .Q(rounded_q[14]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[15] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[15]),
        .Q(rounded_q[15]),
        .R(out_valid_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \rounded_q_reg[15]_i_3 
       (.CI(\rounded_q_reg[7]_i_3_n_0 ),
        .CI_TOP(1'b0),
        .CO({\rounded_q_reg[15]_i_3_n_0 ,\rounded_q_reg[15]_i_3_n_1 ,\rounded_q_reg[15]_i_3_n_2 ,\rounded_q_reg[15]_i_3_n_3 ,\rounded_q_reg[15]_i_3_n_4 ,\rounded_q_reg[15]_i_3_n_5 ,\rounded_q_reg[15]_i_3_n_6 ,\rounded_q_reg[15]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\rounded_q_reg[15]_i_3_n_8 ,\rounded_q_reg[15]_i_3_n_9 ,\rounded_q_reg[15]_i_3_n_10 ,\rounded_q_reg[15]_i_3_n_11 ,\rounded_q_reg[15]_i_3_n_12 ,\rounded_q_reg[15]_i_3_n_13 ,\rounded_q_reg[15]_i_3_n_14 ,\rounded_q_reg[15]_i_3_n_15 }),
        .S(p_1_in__0[15:8]));
  FDRE \rounded_q_reg[16] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[16]),
        .Q(rounded_q[16]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[17] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[17]),
        .Q(rounded_q[17]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[18] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[18]),
        .Q(rounded_q[18]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[19] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[19]),
        .Q(rounded_q[19]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[1] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[1]),
        .Q(rounded_q[1]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[20] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[20]),
        .Q(rounded_q[20]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[21] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[21]),
        .Q(rounded_q[21]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[22] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[22]),
        .Q(rounded_q[22]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[23] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[23]),
        .Q(rounded_q[23]),
        .R(out_valid_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \rounded_q_reg[23]_i_3 
       (.CI(\rounded_q_reg[15]_i_3_n_0 ),
        .CI_TOP(1'b0),
        .CO({\rounded_q_reg[23]_i_3_n_0 ,\rounded_q_reg[23]_i_3_n_1 ,\rounded_q_reg[23]_i_3_n_2 ,\rounded_q_reg[23]_i_3_n_3 ,\rounded_q_reg[23]_i_3_n_4 ,\rounded_q_reg[23]_i_3_n_5 ,\rounded_q_reg[23]_i_3_n_6 ,\rounded_q_reg[23]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\rounded_q_reg[23]_i_3_n_8 ,\rounded_q_reg[23]_i_3_n_9 ,\rounded_q_reg[23]_i_3_n_10 ,\rounded_q_reg[23]_i_3_n_11 ,\rounded_q_reg[23]_i_3_n_12 ,\rounded_q_reg[23]_i_3_n_13 ,\rounded_q_reg[23]_i_3_n_14 ,\rounded_q_reg[23]_i_3_n_15 }),
        .S(p_1_in__0[23:16]));
  FDRE \rounded_q_reg[24] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[24]),
        .Q(rounded_q[24]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[25] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[25]),
        .Q(rounded_q[25]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[26] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[26]),
        .Q(rounded_q[26]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[27] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[27]),
        .Q(rounded_q[27]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[28] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[28]),
        .Q(rounded_q[28]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[29] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[29]),
        .Q(rounded_q[29]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[2] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[2]),
        .Q(rounded_q[2]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[30] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[30]),
        .Q(rounded_q[30]),
        .R(out_valid_i_1_n_0));
  MUXF8 \rounded_q_reg[30]_i_2 
       (.I0(\rounded_q_reg[30]_i_4_n_0 ),
        .I1(\rounded_q_reg[30]_i_5_n_0 ),
        .O(\rounded_q_reg[30]_i_2_n_0 ),
        .S(\rounded_q[30]_i_3_n_0 ));
  MUXF7 \rounded_q_reg[30]_i_4 
       (.I0(\rounded_q[30]_i_6_n_0 ),
        .I1(\rounded_q[30]_i_7_n_0 ),
        .O(\rounded_q_reg[30]_i_4_n_0 ),
        .S(\rounded_q[6]_i_3_n_0 ));
  MUXF7 \rounded_q_reg[30]_i_5 
       (.I0(\rounded_q[30]_i_8_n_0 ),
        .I1(\rounded_q[30]_i_9_n_0 ),
        .O(\rounded_q_reg[30]_i_5_n_0 ),
        .S(\rounded_q[6]_i_3_n_0 ));
  FDRE \rounded_q_reg[31] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[31]),
        .Q(rounded_q[31]),
        .R(out_valid_i_1_n_0));
  MUXF7 \rounded_q_reg[31]_i_22 
       (.I0(\rounded_q[31]_i_35_n_0 ),
        .I1(\rounded_q[31]_i_36_n_0 ),
        .O(\rounded_q_reg[31]_i_22_n_0 ),
        .S(\rounded_q[6]_i_3_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \rounded_q_reg[31]_i_5 
       (.CI(\rounded_q_reg[23]_i_3_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_rounded_q_reg[31]_i_5_CO_UNCONNECTED [7],\rounded_q_reg[31]_i_5_n_1 ,\rounded_q_reg[31]_i_5_n_2 ,\rounded_q_reg[31]_i_5_n_3 ,\rounded_q_reg[31]_i_5_n_4 ,\rounded_q_reg[31]_i_5_n_5 ,\rounded_q_reg[31]_i_5_n_6 ,\rounded_q_reg[31]_i_5_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\rounded_q_reg[31]_i_5_n_8 ,\rounded_q_reg[31]_i_5_n_9 ,\rounded_q_reg[31]_i_5_n_10 ,\rounded_q_reg[31]_i_5_n_11 ,\rounded_q_reg[31]_i_5_n_12 ,\rounded_q_reg[31]_i_5_n_13 ,\rounded_q_reg[31]_i_5_n_14 ,\rounded_q_reg[31]_i_5_n_15 }),
        .S(p_1_in__0[31:24]));
  FDRE \rounded_q_reg[3] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[3]),
        .Q(rounded_q[3]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[4] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[4]),
        .Q(rounded_q[4]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[5] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[5]),
        .Q(rounded_q[5]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[6] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[6]),
        .Q(rounded_q[6]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[7] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[7]),
        .Q(rounded_q[7]),
        .R(out_valid_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \rounded_q_reg[7]_i_3 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\rounded_q_reg[7]_i_3_n_0 ,\rounded_q_reg[7]_i_3_n_1 ,\rounded_q_reg[7]_i_3_n_2 ,\rounded_q_reg[7]_i_3_n_3 ,\rounded_q_reg[7]_i_3_n_4 ,\rounded_q_reg[7]_i_3_n_5 ,\rounded_q_reg[7]_i_3_n_6 ,\rounded_q_reg[7]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p_1_in}),
        .O({\rounded_q_reg[7]_i_3_n_8 ,\rounded_q_reg[7]_i_3_n_9 ,\rounded_q_reg[7]_i_3_n_10 ,\rounded_q_reg[7]_i_3_n_11 ,\rounded_q_reg[7]_i_3_n_12 ,\rounded_q_reg[7]_i_3_n_13 ,\rounded_q_reg[7]_i_3_n_14 ,\rounded_q_reg[7]_i_3_n_15 }),
        .S({p_1_in__0[7:1],\rounded_q[7]_i_13_n_0 }));
  FDRE \rounded_q_reg[8] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[8]),
        .Q(rounded_q[8]),
        .R(out_valid_i_1_n_0));
  FDRE \rounded_q_reg[9] 
       (.C(clk),
        .CE(round_overflow),
        .D(round_jam32_return[9]),
        .Q(rounded_q[9]),
        .R(out_valid_i_1_n_0));
  FDRE sign_q_reg
       (.C(clk),
        .CE(power_q),
        .D(operand_sign_reg_n_0),
        .Q(sign_q_reg_n_0),
        .R(out_valid_i_1_n_0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
