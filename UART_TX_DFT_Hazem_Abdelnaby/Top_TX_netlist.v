/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Tue Sep  1 00:53:00 2026
/////////////////////////////////////////////////////////////


module FSM_TX_test_1 ( Data_Valid, ser_done, PAR_EN, CLK, RST, busy, ser_en, 
        mux_sel, test_si, test_so, test_se );
  output [1:0] mux_sel;
  input Data_Valid, ser_done, PAR_EN, CLK, RST, test_si, test_se;
  output busy, ser_en, test_so;
  wire   n6, n7, n8, n9, n10, n11, n4, n5;
  wire   [2:0] cur_state;
  wire   [2:0] next_state;
  assign test_so = cur_state[2];

  SDFFRQX2M \cur_state_reg[2]  ( .D(next_state[2]), .SI(cur_state[1]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(cur_state[2]) );
  SDFFRQX2M \cur_state_reg[1]  ( .D(next_state[1]), .SI(cur_state[0]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(cur_state[1]) );
  SDFFRQX2M \cur_state_reg[0]  ( .D(next_state[0]), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(cur_state[0]) );
  OR2X8M U6 ( .A(n11), .B(next_state[1]), .Y(busy) );
  NOR2X2M U7 ( .A(n5), .B(n4), .Y(n11) );
  NAND2X2M U8 ( .A(n6), .B(n8), .Y(ser_en) );
  NAND2BX2M U9 ( .AN(ser_en), .B(n7), .Y(next_state[1]) );
  NAND2X2M U10 ( .A(n6), .B(n7), .Y(mux_sel[1]) );
  NAND2BX2M U11 ( .AN(cur_state[0]), .B(n11), .Y(n7) );
  NAND3X2M U12 ( .A(cur_state[0]), .B(n5), .C(cur_state[1]), .Y(n6) );
  NAND3X2M U13 ( .A(n4), .B(n5), .C(cur_state[0]), .Y(n8) );
  OAI2B1X2M U14 ( .A1N(ser_done), .A0(n6), .B0(n7), .Y(next_state[2]) );
  INVX2M U15 ( .A(cur_state[2]), .Y(n5) );
  NAND3X2M U16 ( .A(n7), .B(n8), .C(n9), .Y(next_state[0]) );
  AOI32X1M U17 ( .A0(n4), .A1(n5), .A2(Data_Valid), .B0(n10), .B1(cur_state[0]), .Y(n9) );
  AOI21X2M U18 ( .A0(PAR_EN), .A1(ser_done), .B0(cur_state[2]), .Y(n10) );
  INVX2M U19 ( .A(cur_state[1]), .Y(n4) );
  NAND2X2M U20 ( .A(cur_state[0]), .B(n5), .Y(mux_sel[0]) );
endmodule


module serializer_TX_test_1 ( P_DATA, ser_en, CLK, RST, ser_data, ser_done, 
        test_si, test_se );
  input [7:0] P_DATA;
  input ser_en, CLK, RST, test_si, test_se;
  output ser_data, ser_done;
  wire   Counter_Done, N10, N11, N12, N13, n21, n22, n23, n24, n25, n26, n27,
         n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41,
         n42, n43, n44, n45, n46, n47, n15, n16, n17, n18, n19, n20;
  wire   [3:0] Counter;
  wire   [7:0] P_DATA_Hold;

  SDFFRQX2M \P_DATA_Hold_reg[6]  ( .D(n40), .SI(P_DATA_Hold[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[6]) );
  SDFFRQX2M \P_DATA_Hold_reg[5]  ( .D(n41), .SI(P_DATA_Hold[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[5]) );
  SDFFRQX2M \P_DATA_Hold_reg[4]  ( .D(n42), .SI(P_DATA_Hold[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[4]) );
  SDFFRQX2M \P_DATA_Hold_reg[3]  ( .D(n43), .SI(P_DATA_Hold[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[3]) );
  SDFFRQX2M \P_DATA_Hold_reg[2]  ( .D(n44), .SI(P_DATA_Hold[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[2]) );
  SDFFRQX2M \P_DATA_Hold_reg[1]  ( .D(n45), .SI(P_DATA_Hold[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[1]) );
  SDFFRQX2M \P_DATA_Hold_reg[0]  ( .D(n39), .SI(Counter[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[0]) );
  SDFFRQX2M ser_data_reg ( .D(n38), .SI(P_DATA_Hold[6]), .SE(test_se), .CK(CLK), .RN(RST), .Q(ser_data) );
  SDFFRQX2M Counter_Done_reg ( .D(n46), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(Counter_Done) );
  SDFFRQX2M ser_done_reg ( .D(n47), .SI(ser_data), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(ser_done) );
  SDFFRQX2M \Counter_reg[2]  ( .D(N12), .SI(Counter[1]), .SE(test_se), .CK(CLK), .RN(RST), .Q(Counter[2]) );
  SDFFRQX2M \Counter_reg[1]  ( .D(N11), .SI(Counter[0]), .SE(test_se), .CK(CLK), .RN(RST), .Q(Counter[1]) );
  SDFFRQX2M \Counter_reg[0]  ( .D(N10), .SI(Counter_Done), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(Counter[0]) );
  SDFFRQX2M \Counter_reg[3]  ( .D(N13), .SI(Counter[2]), .SE(test_se), .CK(CLK), .RN(RST), .Q(Counter[3]) );
  AO21XLM U11 ( .A0(n17), .A1(Counter_Done), .B0(n20), .Y(n15) );
  NOR4X1M U18 ( .A(Counter[0]), .B(Counter[1]), .C(Counter[2]), .D(Counter[3]), 
        .Y(n31) );
  INVX2M U19 ( .A(ser_en), .Y(n20) );
  OAI32X1M U20 ( .A0(n36), .A1(n16), .A2(n18), .B0(n34), .B1(n19), .Y(N12) );
  NAND2X2M U21 ( .A(ser_en), .B(n19), .Y(n36) );
  NOR2X2M U22 ( .A(n17), .B(n15), .Y(n23) );
  NOR2X2M U23 ( .A(n15), .B(n31), .Y(n22) );
  NOR2X2M U24 ( .A(n20), .B(n33), .Y(n32) );
  AOI21X2M U25 ( .A0(n18), .A1(ser_en), .B0(N10), .Y(n34) );
  INVX2M U26 ( .A(n31), .Y(n17) );
  NOR4X1M U27 ( .A(n19), .B(n18), .C(n16), .D(Counter[3]), .Y(n33) );
  OAI2B2X1M U28 ( .A1N(Counter[3]), .A0(n34), .B0(n35), .B1(n20), .Y(N13) );
  AOI21X2M U29 ( .A0(Counter[3]), .A1(n19), .B0(n33), .Y(n35) );
  OAI2BB2X1M U30 ( .B0(n32), .B1(n20), .A0N(Counter_Done), .A1N(n32), .Y(n46)
         );
  OAI2BB2X1M U31 ( .B0(n32), .B1(n20), .A0N(ser_done), .A1N(n32), .Y(n47) );
  NOR2X2M U32 ( .A(n20), .B(Counter[0]), .Y(N10) );
  INVX2M U33 ( .A(Counter[2]), .Y(n19) );
  INVX2M U34 ( .A(Counter[0]), .Y(n16) );
  INVX2M U35 ( .A(Counter[1]), .Y(n18) );
  NOR2X2M U36 ( .A(n37), .B(n20), .Y(N11) );
  XNOR2X2M U37 ( .A(Counter[0]), .B(Counter[1]), .Y(n37) );
  OAI2BB1X2M U38 ( .A0N(ser_data), .A1N(n15), .B0(n21), .Y(n38) );
  AOI22X1M U39 ( .A0(P_DATA_Hold[0]), .A1(n22), .B0(P_DATA[0]), .B1(n23), .Y(
        n21) );
  OAI2BB1X2M U40 ( .A0N(n15), .A1N(P_DATA_Hold[0]), .B0(n24), .Y(n39) );
  AOI22X1M U41 ( .A0(P_DATA_Hold[1]), .A1(n22), .B0(P_DATA[1]), .B1(n23), .Y(
        n24) );
  OAI2BB1X2M U42 ( .A0N(n15), .A1N(P_DATA_Hold[1]), .B0(n30), .Y(n45) );
  AOI22X1M U43 ( .A0(P_DATA_Hold[2]), .A1(n22), .B0(P_DATA[2]), .B1(n23), .Y(
        n30) );
  OAI2BB1X2M U44 ( .A0N(n15), .A1N(P_DATA_Hold[2]), .B0(n29), .Y(n44) );
  AOI22X1M U45 ( .A0(P_DATA_Hold[3]), .A1(n22), .B0(P_DATA[3]), .B1(n23), .Y(
        n29) );
  OAI2BB1X2M U46 ( .A0N(n15), .A1N(P_DATA_Hold[3]), .B0(n28), .Y(n43) );
  AOI22X1M U47 ( .A0(P_DATA_Hold[4]), .A1(n22), .B0(P_DATA[4]), .B1(n23), .Y(
        n28) );
  OAI2BB1X2M U48 ( .A0N(n15), .A1N(P_DATA_Hold[4]), .B0(n27), .Y(n42) );
  AOI22X1M U49 ( .A0(P_DATA_Hold[5]), .A1(n22), .B0(P_DATA[5]), .B1(n23), .Y(
        n27) );
  OAI2BB1X2M U50 ( .A0N(n15), .A1N(P_DATA_Hold[5]), .B0(n26), .Y(n41) );
  AOI22X1M U51 ( .A0(P_DATA_Hold[6]), .A1(n22), .B0(P_DATA[6]), .B1(n23), .Y(
        n26) );
  OAI2BB1X2M U52 ( .A0N(n15), .A1N(P_DATA_Hold[6]), .B0(n25), .Y(n40) );
  NAND2X2M U53 ( .A(P_DATA[7]), .B(n23), .Y(n25) );
endmodule


module MUX_TX ( mux_sel, ser_data, par_bit, TX_OUT );
  input [1:0] mux_sel;
  input ser_data, par_bit;
  output TX_OUT;
  wire   n5, n2, n3, n4;

  CLKBUFX8M U3 ( .A(n5), .Y(TX_OUT) );
  OAI21X2M U4 ( .A0(n2), .A1(n4), .B0(n3), .Y(n5) );
  NAND3X2M U5 ( .A(mux_sel[1]), .B(n4), .C(ser_data), .Y(n3) );
  NOR2BX2M U6 ( .AN(mux_sel[1]), .B(par_bit), .Y(n2) );
  INVX2M U7 ( .A(mux_sel[0]), .Y(n4) );
endmodule


module Parity_Calc_TX_test_1 ( P_DATA, Data_Valid, PAR_TYP, CLK, RST, par_bit, 
        test_si, test_se );
  input [7:0] P_DATA;
  input Data_Valid, PAR_TYP, CLK, RST, test_si, test_se;
  output par_bit;
  wire   par_bit_inner, n1, n2, n3, n4, n7, n9, n11, n13, n15, n17, n19, n21;
  wire   [7:0] P_DATA_Hold;

  SDFFRQX2M par_bit_reg ( .D(par_bit_inner), .SI(P_DATA_Hold[7]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(par_bit) );
  SDFFRQX2M \P_DATA_Hold_reg[5]  ( .D(n17), .SI(P_DATA_Hold[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[5]) );
  SDFFRQX2M \P_DATA_Hold_reg[1]  ( .D(n9), .SI(P_DATA_Hold[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[1]) );
  SDFFRQX2M \P_DATA_Hold_reg[4]  ( .D(n15), .SI(P_DATA_Hold[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[4]) );
  SDFFRQX2M \P_DATA_Hold_reg[0]  ( .D(n7), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), .Q(P_DATA_Hold[0]) );
  SDFFRQX2M \P_DATA_Hold_reg[6]  ( .D(n19), .SI(P_DATA_Hold[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[6]) );
  SDFFRQX2M \P_DATA_Hold_reg[2]  ( .D(n11), .SI(P_DATA_Hold[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[2]) );
  SDFFRQX2M \P_DATA_Hold_reg[7]  ( .D(n21), .SI(P_DATA_Hold[6]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[7]) );
  SDFFRQX2M \P_DATA_Hold_reg[3]  ( .D(n13), .SI(P_DATA_Hold[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(P_DATA_Hold[3]) );
  XOR3XLM U3 ( .A(n1), .B(n2), .C(PAR_TYP), .Y(par_bit_inner) );
  XOR3XLM U4 ( .A(P_DATA_Hold[5]), .B(P_DATA_Hold[4]), .C(n4), .Y(n1) );
  XOR3XLM U5 ( .A(P_DATA_Hold[1]), .B(P_DATA_Hold[0]), .C(n3), .Y(n2) );
  CLKXOR2X2M U6 ( .A(P_DATA_Hold[7]), .B(P_DATA_Hold[6]), .Y(n4) );
  CLKXOR2X2M U7 ( .A(P_DATA_Hold[3]), .B(P_DATA_Hold[2]), .Y(n3) );
  AO2B2X2M U8 ( .B0(P_DATA[0]), .B1(Data_Valid), .A0(P_DATA_Hold[0]), .A1N(
        Data_Valid), .Y(n7) );
  AO2B2X2M U9 ( .B0(P_DATA[1]), .B1(Data_Valid), .A0(P_DATA_Hold[1]), .A1N(
        Data_Valid), .Y(n9) );
  AO2B2X2M U10 ( .B0(P_DATA[2]), .B1(Data_Valid), .A0(P_DATA_Hold[2]), .A1N(
        Data_Valid), .Y(n11) );
  AO2B2X2M U11 ( .B0(P_DATA[3]), .B1(Data_Valid), .A0(P_DATA_Hold[3]), .A1N(
        Data_Valid), .Y(n13) );
  AO2B2X2M U12 ( .B0(P_DATA[4]), .B1(Data_Valid), .A0(P_DATA_Hold[4]), .A1N(
        Data_Valid), .Y(n15) );
  AO2B2X2M U13 ( .B0(P_DATA[5]), .B1(Data_Valid), .A0(P_DATA_Hold[5]), .A1N(
        Data_Valid), .Y(n17) );
  AO2B2X2M U14 ( .B0(P_DATA[6]), .B1(Data_Valid), .A0(P_DATA_Hold[6]), .A1N(
        Data_Valid), .Y(n19) );
  AO2B2X2M U15 ( .B0(P_DATA[7]), .B1(Data_Valid), .A0(P_DATA_Hold[7]), .A1N(
        Data_Valid), .Y(n21) );
endmodule


module MUX_2X1_1 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;


  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(SEL), .Y(OUT) );
endmodule


module MUX_2X1_0 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;


  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(SEL), .Y(OUT) );
endmodule


module Top_TX ( Data_Valid, PAR_TYP, PAR_EN, P_DATA, CLK, RST, SI, SE, 
        scan_clk, scan_rst, test_mode, SO, TX_OUT, busy );
  input [7:0] P_DATA;
  input Data_Valid, PAR_TYP, PAR_EN, CLK, RST, SI, SE, scan_clk, scan_rst,
         test_mode;
  output SO, TX_OUT, busy;
  wire   ser_done, ser_en, ser_data, par_bit, CLK_OUT, RST_OUT, n1, n3;
  wire   [1:0] mux_sel;
  assign SO = par_bit;

  BUFX2M U5 ( .A(Data_Valid), .Y(n1) );
  FSM_TX_test_1 U1 ( .Data_Valid(n1), .ser_done(ser_done), .PAR_EN(PAR_EN), 
        .CLK(CLK_OUT), .RST(RST_OUT), .busy(busy), .ser_en(ser_en), .mux_sel(
        mux_sel), .test_si(SI), .test_so(n3), .test_se(SE) );
  serializer_TX_test_1 U2 ( .P_DATA(P_DATA), .ser_en(ser_en), .CLK(CLK_OUT), 
        .RST(RST_OUT), .ser_data(ser_data), .ser_done(ser_done), .test_si(n3), 
        .test_se(SE) );
  MUX_TX U3 ( .mux_sel(mux_sel), .ser_data(ser_data), .par_bit(par_bit), 
        .TX_OUT(TX_OUT) );
  Parity_Calc_TX_test_1 U4 ( .P_DATA(P_DATA), .Data_Valid(n1), .PAR_TYP(
        PAR_TYP), .CLK(CLK_OUT), .RST(RST_OUT), .par_bit(par_bit), .test_si(
        ser_done), .test_se(SE) );
  MUX_2X1_1 U5_CLK ( .IN_0(CLK), .IN_1(scan_clk), .SEL(test_mode), .OUT(
        CLK_OUT) );
  MUX_2X1_0 U5_RST ( .IN_0(RST), .IN_1(scan_rst), .SEL(test_mode), .OUT(
        RST_OUT) );
endmodule

