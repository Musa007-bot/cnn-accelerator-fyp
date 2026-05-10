module conv3x3(

    input clk,
    input rst,

    input [15:0] p00,p01,p02,
    input [15:0] p10,p11,p12,
    input [15:0] p20,p21,p22,

    output [15:0] w00,w01,w02,
    output [15:0] w10,w11,w12,
    output [15:0] w20,w21,w22,

    output [31:0] m0,m1,m2,m3,m4,m5,m6,m7,m8,

    output [31:0] ps0,ps1,ps2,ps3,
    output [31:0] ps4,ps5,ps6,ps7,

    output [31:0] conv_out
);

//////////////////////////////////////////////////////
// KERNEL WEIGHTS
//////////////////////////////////////////////////////

assign w00 = 1;
assign w01 = 2;
assign w02 = 1;

assign w10 = 0;
assign w11 = 1;
assign w12 = 0;

assign w20 = 2;
assign w21 = 1;
assign w22 = 2;

//////////////////////////////////////////////////////
// MULTIPLICATIONS
//////////////////////////////////////////////////////

pe PE0(p00,w00,m0);
pe PE1(p01,w01,m1);
pe PE2(p02,w02,m2);

pe PE3(p10,w10,m3);
pe PE4(p11,w11,m4);
pe PE5(p12,w12,m5);

pe PE6(p20,w20,m6);
pe PE7(p21,w21,m7);
pe PE8(p22,w22,m8);

//////////////////////////////////////////////////////
// PARTIAL SUMS
//////////////////////////////////////////////////////

assign ps0 = m0 + m1;
assign ps1 = ps0 + m2;

assign ps2 = ps1 + m3;
assign ps3 = ps2 + m4;

assign ps4 = ps3 + m5;
assign ps5 = ps4 + m6;

assign ps6 = ps5 + m7;
assign ps7 = ps6 + m8;

//////////////////////////////////////////////////////
// FINAL CONVOLUTION
//////////////////////////////////////////////////////

assign conv_out = ps7;

endmodule