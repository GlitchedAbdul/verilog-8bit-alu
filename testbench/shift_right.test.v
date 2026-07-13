`timescale 1ns / 1ps
module SHIFT_RIGHT_TEST;
    reg [7:0] op;
    wire [7:0] result;
    SHIFT_RIGHT uut (result, op);

    initial begin
        $display("Time\top\t\tResult");
        $monitor("%0t\t%b\t%b", $time, op, result);

        op = 8'b11110000;
        #10;

        op = 8'b00000001;
        #10;
        $finish;
    end
endmodule