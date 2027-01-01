`timescale 1ns/1ps

module digital_controller_tb;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

integer i;
integer errors;

reg [4:0] test_vectors [0:15];
digital_controller DUT (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .result(result)
);

initial begin
$dumpfile("controller_wave.vcd");
$dumpvars(0, digital_controller_tb);
    errors = 0;

    // Expected input combinations and outputs
    test_vectors[0]  = 5'b00000;
    test_vectors[1]  = 5'b00010;
    test_vectors[2]  = 5'b00100;
    test_vectors[3]  = 5'b00110;
    test_vectors[4]  = 5'b01000;
    test_vectors[5]  = 5'b01010;
    test_vectors[6]  = 5'b01100;
    test_vectors[7]  = 5'b01111;
    test_vectors[8]  = 5'b10000;
    test_vectors[9]  = 5'b10010;
    test_vectors[10] = 5'b10100;
    test_vectors[11] = 5'b10110;
    test_vectors[12] = 5'b11000;
    test_vectors[13] = 5'b11010;
    test_vectors[14] = 5'b11100;
    test_vectors[15] = 5'b11110;

    $display("--------------------------------");
    $display("SWYNEX VLSI - TASK 01");
    $display("DIGITAL CONTROLLER TEST");
    $display("--------------------------------");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = test_vectors[i][4:1];

        #10;

        if (result !== test_vectors[i][0]) begin
            errors = errors + 1;
            $display("FAIL: Test %0d", i+1);
        end
        else begin
            $display("PASS: Test %0d | Output = %b",
                     i+1, result);
        end

    end

    $display("--------------------------------");
    $display("Total tests: 16");
    $display("Failed tests: %0d", errors);
    $display("--------------------------------");

    $finish;

end

endmodule