module pe(
    input [15:0] pixel,
    input [15:0] weight,

    output [31:0] mult_out
);

assign mult_out = pixel * weight;

endmodule