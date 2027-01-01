module digital_controller(
    input reset,
    input enable,
    input input_a,
    input input_b,
    output result
    );
assign result=(~reset)& enable & input_a & input_b;
endmodule