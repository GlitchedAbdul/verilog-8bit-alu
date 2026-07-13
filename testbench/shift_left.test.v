`timescale 1ns / 1ps
module SHIFT_LEFT_TEST;
    reg [7:0] op;
    wire [7:0] result;
    SHIFT_LEFT uut (result, op);

    initial begin
        $display("Time\top\t\tResult");
        $monitor("%0t\t%b\t%b", $time, op, result);

        op = 8'b00001111;
        #10;

        op = 8'b10000000;
        #10;
        $finish;
    end
endmodule
