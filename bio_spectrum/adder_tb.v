`timescale 1ns / 1ps

module adder_tb;

    // 1. Declare inputs as "reg" (because we drive them)
    reg [3:0] a;
    reg [3:0] b;
    reg       cin;

    // 2. Declare outputs as "wire" (because we observe them)
    wire [3:0] sum;
    wire       cout;

    // 3. Instantiate the Unit Under Test (UUT)
    adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        // Required for GTKWave in WSL: Tells iverilog to save waves to a file
        $dumpfile("adder_waves.vcd");
        $dumpvars(0, adder_tb);

        // --- Test Case 1: Simple Addition ---
        a = 4'd2; b = 4'd3; cin = 0;
        #10; // Wait 10 nanoseconds
        
        // --- Test Case 2: Using the Carry In ---
        a = 4'd5; b = 4'd5; cin = 1;
        #10;

        // --- Test Case 3: Triggering a Carry Out (Overflow) ---
        a = 4'd12; b = 4'd8; cin = 0;
        #10;

        $display("Simulation complete. Open adder_waves.vcd in GTKWave.");
        $finish;
    end

endmodule