
`timescale 1ns / 1ps

module tb_sync_counter;

    reg clk;
    reg rst;
    wire [3:0] count;

    // Instantiate the synchronous counter
    sync_counter uut (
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
        #12;
        rst = 0;

        // Run counter for 180 ns
        #180;

        $finish;
    end

    // Display output values
    initial begin
        $monitor("Time=%0t | clk=%b | rst=%b | count=%b",
                  $time, clk, rst, count);
    end

endmodule
