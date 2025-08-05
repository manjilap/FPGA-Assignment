module processor_tb();

reg clk;
reg rst;

processor uut(
    .clk(clk),
    .rst(rst)
);

initial begin
    clk = 0;
    rst = 1;
    #10 rst = 0;
end

// clock generation
always #5 clk = ~clk;

// Test monitor
initial begin
    $dumpfile("processor.vcd");
    $dumpvars(0, processor_tb);

    #100 $finish;
end

endmodule
