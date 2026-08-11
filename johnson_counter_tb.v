`timescale 1ns/1ps

module johnson_counter_tb;

reg clk;
reg reset;
wire [3:0] q;

// Instantiate the Johnson Counter
johnson_counter uut (
    .clk(clk),
    .reset(reset),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    // Initialize signals
    clk = 0;
    reset = 1;

    // Hold reset for 10 ns
    #10;
    reset = 0;

    // Run simulation
    #80;

    // End simulation
    $finish;
end

// Display output
initial begin
    $monitor("Time = %0t | Reset = %b | Q = %b",
             $time, reset, q);
end

endmodule