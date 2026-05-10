`timescale 1ns/1ps

module tb_cnn_top;

reg clk;
reg rst;

reg [15:0] pixel_in;

wire [31:0] conv_out;
wire [31:0] relu_out;

wire [15:0] p00,p01,p02;
wire [15:0] p10,p11,p12;
wire [15:0] p20,p21,p22;

wire [15:0] w00,w01,w02;
wire [15:0] w10,w11,w12;
wire [15:0] w20,w21,w22;

wire [31:0] m0,m1,m2,m3,m4,m5,m6,m7,m8;

wire [31:0] ps0,ps1,ps2,ps3;
wire [31:0] ps4,ps5,ps6,ps7;

cnn_top DUT(

    .clk(clk),
    .rst(rst),
    .pixel_in(pixel_in),

    .conv_out(conv_out),
    .relu_out(relu_out),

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
    .ps7(ps7)
);

always #5 clk = ~clk;

integer i;

initial
begin

    clk = 0;
    rst = 1;
    pixel_in = 0;

    #20;
    rst = 0;

    // 9x9 image stream
    for(i=1;i<=81;i=i+1)
    begin
        #10 pixel_in = i;
    end

    #200;

    $finish;

end

endmodule