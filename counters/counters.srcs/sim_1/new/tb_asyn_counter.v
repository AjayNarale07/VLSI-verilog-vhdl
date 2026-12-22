
`timescale 1ns / 1ps

module tb_asyn_counter;

    reg clk;
    reg rst;
    wire [3:0] count;

    // Instantiate the counter
    asyn_counter uut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    // Generate clock: 10 ns period
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        rst = 1;

        // Apply reset
        #10;
        rst = 0;

        // Observe counter for 160 ns
        #160;

        // Finish simulation
        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time=%0t | rst=%b | clk=%b | count=%b",
                  $time, rst, clk, count);
    end

endmodule
