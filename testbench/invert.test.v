`timescale 1ns / 1ps
module INVERT_TEST;
    reg [7:0] op;
    wire [7:0] result;
    INVERT uut (result, op);

    initial begin
        $display("Time\top\t\tResult");
        $monitor("%0t\t%b\t%b", $time, op, result);

        op = 8'b00000000;
        #10;

        op = 8'b10101010;
        #10;
        $finish;
    end
endmodule
