module window_generator(
    input clk,
    input rst,

    input [15:0] pixel_in,
    input [15:0] lb0,
    input [15:0] lb1,

    output reg [15:0] p00,p01,p02,
    output reg [15:0] p10,p11,p12,
    output reg [15:0] p20,p21,p22
);

always @(posedge clk)
begin

    if(rst)
    begin

        p00<=0; p01<=0; p02<=0;
        p10<=0; p11<=0; p12<=0;
        p20<=0; p21<=0; p22<=0;

    end
    else
    begin

        // top row
        p00 <= p01;
        p01 <= p02;
        p02 <= lb1;

        // middle row
        p10 <= p11;
        p11 <= p12;
        p12 <= lb0;

        // bottom row
        p20 <= p21;
        p21 <= p22;
        p22 <= pixel_in;

    end
end

endmodule