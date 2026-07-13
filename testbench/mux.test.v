`timescale 1ns / 1ps

module MUX_TEST;

    reg [7:0] nop_wire, add_out, sub_out, and_out, or_out, xor_out, invert_out, shift_left_out, shift_right_out;
    reg [3:0] opS;
    wire [7:0] result;

    MUX uut (result, nop_wire, add_out, sub_out, and_out, or_out, xor_out, invert_out, shift_left_out, shift_right_out, opS);

    initial begin
        $display("Time\topS\tResult");
        $monitor("%0t\t%d\t%b", $time, opS, result);

        nop_wire = 8'b00000000;
        add_out = 8'b00001111;
        sub_out = 8'b00000001;
        and_out = 8'b11110000;
        or_out = 8'b11111111;
        xor_out = 8'b10101010;
        invert_out = 8'b01010101;
        shift_left_out = 8'b10000000;
        shift_right_out = 8'b00000001;

        opS = 4'd1;
        #10;

        opS = 4'd4;
        #10;
        $finish;
    end
endmodule