// behavioural stand-ins for the Xilinx primitives (simulation only)
`timescale 1ns/1ps
module MMCME2_BASE #(parameter real CLKIN1_PERIOD=10.0, parameter integer DIVCLK_DIVIDE=1,
  parameter real CLKFBOUT_MULT_F=10.0, parameter real CLKOUT0_DIVIDE_F=8.0, parameter integer CLKOUT1_DIVIDE=40)
 (input CLKIN1, input CLKFBIN, output CLKFBOUT, output CLKFBOUTB, output CLKOUT0, output CLKOUT0B,
  output CLKOUT1, output CLKOUT1B, output CLKOUT2, output CLKOUT2B, output CLKOUT3, output CLKOUT3B,
  output CLKOUT4, output CLKOUT5, output CLKOUT6, output LOCKED, input PWRDWN, input RST);
  assign CLKFBOUT = CLKIN1; assign CLKOUT0 = CLKIN1; assign CLKOUT1 = CLKIN1; assign LOCKED = 1'b1;
endmodule
module BUFG (input I, output O); assign O = I; endmodule
module OBUFDS #(parameter IOSTANDARD="DEFAULT") (input I, output O, output OB); assign O = I; assign OB = ~I; endmodule
module OSERDESE2 #(parameter DATA_RATE_OQ="DDR", DATA_RATE_TQ="SDR", parameter integer DATA_WIDTH=10,
  parameter SERDES_MODE="MASTER", parameter integer TRISTATE_WIDTH=1, parameter TBYTE_CTL="FALSE", TBYTE_SRC="FALSE")
 (output OQ, output OFB, output TQ, output TFB, output SHIFTOUT1, output SHIFTOUT2, output TBYTEOUT,
  input CLK, input CLKDIV, input D1, D2, D3, D4, D5, D6, D7, D8, input OCE, input RST,
  input SHIFTIN1, SHIFTIN2, input T1, T2, T3, T4, input TBYTEIN, TCE);
  assign OQ = D1; assign SHIFTOUT1 = 1'b0; assign SHIFTOUT2 = 1'b0;
endmodule
