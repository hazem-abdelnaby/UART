/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Sat Aug  8 02:52:57 2026
/////////////////////////////////////////////////////////////


module FSM_TX ( Data_Valid, ser_done, PAR_EN, CLK, RST, busy, ser_en, mux_sel
 );
  output [1:0] mux_sel;
  input Data_Valid, ser_done, PAR_EN, CLK, RST;
  output busy, ser_en;
  wire   n1, n2, n3, n4, n5, n6, n7, n8;
  wire   [2:0] cur_state;
  wire   [2:0] next_state;

  DFFRQX2M \cur_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        cur_state[1]) );
  DFFRQX2M \cur_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        cur_state[2]) );
  DFFRQX4M \cur_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        cur_state[0]) );
  OR2X8M U3 ( .A(n8), .B(next_state[1]), .Y(busy) );
  NAND2X4M U4 ( .A(n3), .B(n5), .Y(ser_en) );
  NAND2X2M U5 ( .A(n3), .B(n4), .Y(mux_sel[1]) );
  NAND2BX2M U6 ( .AN(ser_en), .B(n4), .Y(next_state[1]) );
  NOR2X4M U7 ( .A(n1), .B(n2), .Y(n8) );
  NAND3X4M U8 ( .A(cur_state[0]), .B(n1), .C(cur_state[1]), .Y(n3) );
  INVX4M U9 ( .A(cur_state[2]), .Y(n1) );
  NAND2BX4M U10 ( .AN(cur_state[0]), .B(n8), .Y(n4) );
  NAND3X2M U11 ( .A(n2), .B(n1), .C(cur_state[0]), .Y(n5) );
  NAND2X1M U12 ( .A(cur_state[0]), .B(n1), .Y(mux_sel[0]) );
  INVX4M U13 ( .A(cur_state[1]), .Y(n2) );
  NAND3X2M U14 ( .A(n4), .B(n5), .C(n6), .Y(next_state[0]) );
  AOI32X2M U15 ( .A0(n2), .A1(n1), .A2(Data_Valid), .B0(n7), .B1(cur_state[0]), 
        .Y(n6) );
  AOI21X2M U16 ( .A0(PAR_EN), .A1(ser_done), .B0(cur_state[2]), .Y(n7) );
  OAI2B1X2M U17 ( .A1N(ser_done), .A0(n3), .B0(n4), .Y(next_state[2]) );
endmodule


module serializer_TX ( P_DATA, ser_en, CLK, RST, ser_data, ser_done );
  input [7:0] P_DATA;
  input ser_en, CLK, RST;
  output ser_data, ser_done;
  wire   Counter_Done, N10, N11, N12, N13, n2, n3, n4, n5, n6, n7, n8, n9, n10,
         n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24,
         n25, n26, n27, n28, n29, n30, n31, n32, n33, n1, n34, n35;
  wire   [3:0] Counter;
  wire   [7:0] P_DATA_Hold;

  OAI32X4M U30 ( .A0(n22), .A1(n5), .A2(n4), .B0(n20), .B1(n3), .Y(N12) );
  DFFRQX2M \P_DATA_Hold_reg[6]  ( .D(n26), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[6]) );
  DFFRQX2M \P_DATA_Hold_reg[5]  ( .D(n27), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[5]) );
  DFFRQX2M \P_DATA_Hold_reg[4]  ( .D(n28), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[4]) );
  DFFRQX2M \P_DATA_Hold_reg[3]  ( .D(n29), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[3]) );
  DFFRQX2M \P_DATA_Hold_reg[2]  ( .D(n30), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[2]) );
  DFFRQX2M \P_DATA_Hold_reg[1]  ( .D(n31), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[1]) );
  DFFRQX2M \P_DATA_Hold_reg[0]  ( .D(n25), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[0]) );
  DFFRQX4M ser_done_reg ( .D(n33), .CK(CLK), .RN(RST), .Q(ser_done) );
  DFFRQX2M Counter_Done_reg ( .D(n32), .CK(CLK), .RN(RST), .Q(Counter_Done) );
  DFFRQX4M \Counter_reg[1]  ( .D(N11), .CK(CLK), .RN(RST), .Q(Counter[1]) );
  DFFRQX4M \Counter_reg[0]  ( .D(N10), .CK(CLK), .RN(RST), .Q(Counter[0]) );
  DFFRQX4M \Counter_reg[3]  ( .D(N13), .CK(CLK), .RN(RST), .Q(Counter[3]) );
  DFFRQX2M ser_data_reg ( .D(n24), .CK(CLK), .RN(RST), .Q(ser_data) );
  DFFRQX2M \Counter_reg[2]  ( .D(N12), .CK(CLK), .RN(RST), .Q(Counter[2]) );
  NOR4X4M U4 ( .A(Counter[0]), .B(Counter[1]), .C(Counter[2]), .D(Counter[3]), 
        .Y(n17) );
  AO21X8M U5 ( .A0(n2), .A1(Counter_Done), .B0(n6), .Y(n1) );
  OR2X2M U6 ( .A(n2), .B(n1), .Y(n9) );
  INVX6M U7 ( .A(n9), .Y(n34) );
  OR2X2M U8 ( .A(n1), .B(n17), .Y(n8) );
  INVX6M U9 ( .A(n8), .Y(n35) );
  NOR4X4M U10 ( .A(n3), .B(n4), .C(n5), .D(Counter[3]), .Y(n19) );
  INVX6M U11 ( .A(ser_en), .Y(n6) );
  NAND2X2M U12 ( .A(ser_en), .B(n3), .Y(n22) );
  NOR2X8M U13 ( .A(n6), .B(n19), .Y(n18) );
  AOI21X4M U14 ( .A0(n4), .A1(ser_en), .B0(N10), .Y(n20) );
  INVX2M U15 ( .A(n17), .Y(n2) );
  OAI2BB1X2M U16 ( .A0N(n1), .A1N(P_DATA_Hold[6]), .B0(n11), .Y(n26) );
  AOI22X2M U17 ( .A0(1'b0), .A1(n35), .B0(P_DATA[7]), .B1(n34), .Y(n11) );
  OAI2BB1X2M U18 ( .A0N(ser_data), .A1N(n1), .B0(n7), .Y(n24) );
  AOI22X2M U19 ( .A0(P_DATA_Hold[0]), .A1(n35), .B0(P_DATA[0]), .B1(n34), .Y(
        n7) );
  OAI2BB1X2M U20 ( .A0N(n1), .A1N(P_DATA_Hold[0]), .B0(n10), .Y(n25) );
  AOI22X2M U21 ( .A0(P_DATA_Hold[1]), .A1(n35), .B0(P_DATA[1]), .B1(n34), .Y(
        n10) );
  OAI2BB1X2M U22 ( .A0N(n1), .A1N(P_DATA_Hold[1]), .B0(n16), .Y(n31) );
  AOI22X2M U23 ( .A0(P_DATA_Hold[2]), .A1(n35), .B0(P_DATA[2]), .B1(n34), .Y(
        n16) );
  OAI2BB1X2M U24 ( .A0N(n1), .A1N(P_DATA_Hold[2]), .B0(n15), .Y(n30) );
  AOI22X2M U25 ( .A0(P_DATA_Hold[3]), .A1(n35), .B0(P_DATA[3]), .B1(n34), .Y(
        n15) );
  OAI2BB1X2M U26 ( .A0N(n1), .A1N(P_DATA_Hold[3]), .B0(n14), .Y(n29) );
  AOI22X2M U27 ( .A0(P_DATA_Hold[4]), .A1(n35), .B0(P_DATA[4]), .B1(n34), .Y(
        n14) );
  OAI2BB1X2M U28 ( .A0N(n1), .A1N(P_DATA_Hold[4]), .B0(n13), .Y(n28) );
  AOI22X2M U29 ( .A0(P_DATA_Hold[5]), .A1(n35), .B0(P_DATA[5]), .B1(n34), .Y(
        n13) );
  OAI2BB1X2M U31 ( .A0N(n1), .A1N(P_DATA_Hold[5]), .B0(n12), .Y(n27) );
  AOI22X2M U32 ( .A0(P_DATA_Hold[6]), .A1(n35), .B0(P_DATA[6]), .B1(n34), .Y(
        n12) );
  NOR2X4M U33 ( .A(n6), .B(Counter[0]), .Y(N10) );
  OAI2B2X2M U34 ( .A1N(Counter[3]), .A0(n20), .B0(n21), .B1(n6), .Y(N13) );
  AOI21X2M U35 ( .A0(Counter[3]), .A1(n3), .B0(n19), .Y(n21) );
  OAI2BB2X2M U36 ( .B0(n18), .B1(n6), .A0N(Counter_Done), .A1N(n18), .Y(n32)
         );
  OAI2BB2X2M U37 ( .B0(n18), .B1(n6), .A0N(ser_done), .A1N(n18), .Y(n33) );
  INVX2M U38 ( .A(Counter[0]), .Y(n5) );
  NOR2X2M U39 ( .A(n23), .B(n6), .Y(N11) );
  XNOR2X2M U40 ( .A(Counter[0]), .B(Counter[1]), .Y(n23) );
  INVX4M U41 ( .A(Counter[1]), .Y(n4) );
  INVX4M U42 ( .A(Counter[2]), .Y(n3) );
endmodule


module MUX_TX ( mux_sel, ser_data, par_bit, TX_OUT );
  input [1:0] mux_sel;
  input ser_data, par_bit;
  output TX_OUT;
  wire   n5, n1, n2, n3;

  INVX2M U3 ( .A(mux_sel[0]), .Y(n1) );
  NAND3X2M U4 ( .A(mux_sel[1]), .B(n1), .C(ser_data), .Y(n3) );
  NOR2BX2M U5 ( .AN(mux_sel[1]), .B(par_bit), .Y(n2) );
  CLKBUFX8M U6 ( .A(n5), .Y(TX_OUT) );
  OAI21X2M U7 ( .A0(n2), .A1(n1), .B0(n3), .Y(n5) );
endmodule


module Parity_Calc_TX ( P_DATA, Data_Valid, PAR_TYP, CLK, RST, par_bit );
  input [7:0] P_DATA;
  input Data_Valid, PAR_TYP, CLK, RST;
  output par_bit;
  wire   par_bit_inner, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13
;
  wire   [7:0] P_DATA_Hold;

  CLKXOR2X2M U5 ( .A(P_DATA_Hold[3]), .B(P_DATA_Hold[2]), .Y(n3) );
  CLKXOR2X2M U7 ( .A(P_DATA_Hold[7]), .B(P_DATA_Hold[6]), .Y(n4) );
  AO2B2X1M U8 ( .B0(P_DATA[0]), .B1(n13), .A0(P_DATA_Hold[0]), .A1N(n13), .Y(
        n5) );
  AO2B2X1M U9 ( .B0(P_DATA[1]), .B1(n13), .A0(P_DATA_Hold[1]), .A1N(n13), .Y(
        n6) );
  AO2B2X1M U10 ( .B0(P_DATA[2]), .B1(n13), .A0(P_DATA_Hold[2]), .A1N(n13), .Y(
        n7) );
  AO2B2X1M U11 ( .B0(P_DATA[3]), .B1(n13), .A0(P_DATA_Hold[3]), .A1N(n13), .Y(
        n8) );
  AO2B2X1M U12 ( .B0(P_DATA[4]), .B1(n13), .A0(P_DATA_Hold[4]), .A1N(n13), .Y(
        n9) );
  AO2B2X1M U13 ( .B0(P_DATA[5]), .B1(n13), .A0(P_DATA_Hold[5]), .A1N(n13), .Y(
        n10) );
  AO2B2X1M U14 ( .B0(P_DATA[6]), .B1(n13), .A0(P_DATA_Hold[6]), .A1N(n13), .Y(
        n11) );
  AO2B2X1M U15 ( .B0(P_DATA[7]), .B1(n13), .A0(P_DATA_Hold[7]), .A1N(n13), .Y(
        n12) );
  DFFRQX2M \P_DATA_Hold_reg[4]  ( .D(n9), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[4]) );
  DFFRQX2M \P_DATA_Hold_reg[6]  ( .D(n11), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[6]) );
  DFFRQX2M \P_DATA_Hold_reg[2]  ( .D(n7), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[2]) );
  DFFRQX2M \P_DATA_Hold_reg[5]  ( .D(n10), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[5]) );
  DFFRQX2M \P_DATA_Hold_reg[1]  ( .D(n6), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[1]) );
  DFFRQX2M \P_DATA_Hold_reg[0]  ( .D(n5), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[0]) );
  DFFRQX2M \P_DATA_Hold_reg[7]  ( .D(n12), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[7]) );
  DFFRQX2M \P_DATA_Hold_reg[3]  ( .D(n8), .CK(CLK), .RN(RST), .Q(
        P_DATA_Hold[3]) );
  DFFRQX2M par_bit_reg ( .D(par_bit_inner), .CK(CLK), .RN(RST), .Q(par_bit) );
  XOR3X1M U3 ( .A(n1), .B(n2), .C(PAR_TYP), .Y(par_bit_inner) );
  XOR3X2M U4 ( .A(P_DATA_Hold[5]), .B(P_DATA_Hold[4]), .C(n4), .Y(n1) );
  XOR3X2M U6 ( .A(P_DATA_Hold[1]), .B(P_DATA_Hold[0]), .C(n3), .Y(n2) );
  CLKBUFX12M U16 ( .A(Data_Valid), .Y(n13) );
endmodule


module Top_TX ( Data_Valid, PAR_TYP, PAR_EN, P_DATA, CLK, RST, TX_OUT, busy );
  input [7:0] P_DATA;
  input Data_Valid, PAR_TYP, PAR_EN, CLK, RST;
  output TX_OUT, busy;
  wire   ser_done, ser_en, ser_data, par_bit;
  wire   [1:0] mux_sel;

  FSM_TX U1 ( .Data_Valid(Data_Valid), .ser_done(ser_done), .PAR_EN(PAR_EN), 
        .CLK(CLK), .RST(RST), .busy(busy), .ser_en(ser_en), .mux_sel(mux_sel)
         );
  serializer_TX U2 ( .P_DATA(P_DATA), .ser_en(ser_en), .CLK(CLK), .RST(RST), 
        .ser_data(ser_data), .ser_done(ser_done) );
  MUX_TX U3 ( .mux_sel(mux_sel), .ser_data(ser_data), .par_bit(par_bit), 
        .TX_OUT(TX_OUT) );
  Parity_Calc_TX U4 ( .P_DATA(P_DATA), .Data_Valid(Data_Valid), .PAR_TYP(
        PAR_TYP), .CLK(CLK), .RST(RST), .par_bit(par_bit) );
endmodule

