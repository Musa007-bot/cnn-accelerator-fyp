module relu(
    input [31:0] data_in,
    output [31:0] data_out
);

assign data_out = (data_in[31]) ? 0 : data_in;

endmodule