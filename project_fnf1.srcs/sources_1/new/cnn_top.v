module cnn_top(

    input clk,
    input rst,
    input [15:0] pixel_in,

    output [31:0] conv_out,
    output [31:0] relu_out,

    output [15:0] p00,p01,p02,
    output [15:0] p10,p11,p12,
    output [15:0] p20,p21,p22,

    output [15:0] w00,w01,w02,
    output [15:0] w10,w11,w12,
    output [15:0] w20,w21,w22,

    output [31:0] m0,m1,m2,m3,m4,m5,m6,m7,m8,

    output [31:0] ps0,ps1,ps2,ps3,
    output [31:0] ps4,ps5,ps6,ps7

);

wire [15:0] lb0;
wire [15:0] lb1;

//////////////////////////////////////////////////////
// LINE BUFFERS
//////////////////////////////////////////////////////

line_buffer LB(
    .clk(clk),
    .rst(rst),
    .pixel_in(pixel_in),

    .lb0(lb0),
    .lb1(lb1)
);

//////////////////////////////////////////////////////
// WINDOW GENERATOR
//////////////////////////////////////////////////////

window_generator WG(

    .clk(clk),
    .rst(rst),

    .pixel_in(pixel_in),
    .lb0(lb0),
    .lb1(lb1),

    .p00(p00),
    .p01(p01),
    .p02(p02),

    .p10(p10),
    .p11(p11),
    .p12(p12),

    .p20(p20),
    .p21(p21),
    .p22(p22)
);

//////////////////////////////////////////////////////
// CONVOLUTION ENGINE
//////////////////////////////////////////////////////

conv3x3 CONV(

    .clk(clk),
    .rst(rst),

    .p00(p00),
    .p01(p01),
    .p02(p02),

    .p10(p10),
    .p11(p11),
    .p12(p12),

    .p20(p20),
    .p21(p21),
    .p22(p22),

    .w00(w00),
    .w01(w01),
    .w02(w02),

    .w10(w10),
    .w11(w11),
    .w12(w12),

    .w20(w20),
    .w21(w21),
    .w22(w22),

    .m0(m0),
    .m1(m1),
    .m2(m2),
    .m3(m3),
    .m4(m4),
    .m5(m5),
    .m6(m6),
    .m7(m7),
    .m8(m8),

    .ps0(ps0),
    .ps1(ps1),
    .ps2(ps2),
    .ps3(ps3),
    .ps4(ps4),
    .ps5(ps5),
    .ps6(ps6),
    .ps7(ps7),

    .conv_out(conv_out)
);

//////////////////////////////////////////////////////
// RELU
//////////////////////////////////////////////////////

relu RELU(
    .data_in(conv_out),
    .data_out(relu_out)
);

endmodule