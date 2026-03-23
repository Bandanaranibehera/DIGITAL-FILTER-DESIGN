module tb_fir;

reg clk, reset;
reg signed [7:0] x_in;
wire signed [15:0] y_out;

fir_filter uut(clk, reset, x_in, y_out);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    x_in = 0;

    #10 reset = 0;

    
    #10 x_in = 1;
    #10 x_in = 2;
    #10 x_in = 3;
    #10 x_in = 4;
    #10 x_in = 5;
    #10 x_in = 0;
    #50 $finish;
end

endmodule