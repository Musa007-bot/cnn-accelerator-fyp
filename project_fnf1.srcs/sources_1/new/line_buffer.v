module line_buffer(
    input clk,
    input rst,
    input [15:0] pixel_in,

    output reg [15:0] lb0,
    output reg [15:0] lb1
);

always @(posedge clk)
begin
    if(rst)
    begin
        lb0 <= 0;
        lb1 <= 0;
    end
    else
    begin
        lb1 <= lb0;
        lb0 <= pixel_in;
    end
end

endmodule


