module fir_filter(
    input clk,
    input reset,
    input signed [7:0] x_in,
    output reg signed [15:0] y_out
);


parameter h0 = 1;
parameter h1 = 2;
parameter h2 = 3;
parameter h3 = 4;


reg signed [7:0] x1, x2, x3;


reg signed [15:0] m0, m1, m2, m3;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        x1 <= 0; x2 <= 0; x3 <= 0;
        y_out <= 0;
    end
    else begin
        
        x3 <= x2;
        x2 <= x1;
        x1 <= x_in;

    
        m0 <= h0 * x_in;
        m1 <= h1 * x1;
        m2 <= h2 * x2;
        m3 <= h3 * x3;

        
        y_out <= m0 + m1 + m2 + m3;
    end
end

endmodule