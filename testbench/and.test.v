`timescale 1ns / 1ps
module AND_TEST;
    reg [7:0] opA, opB;
    wire [7:0] result;
    AND uut (result, opA, opB);

    initial begin
        $display("Time\topA\t\topB\t\tResult");
        $monitor("%0t\t%b\t%b\t%b", $time, opA, opB, result);

        opA = 8'b11110000;
        opB = 8'b10101010;
        #10;

        opA = 8'b00001111;
        opB = 8'b11110000;
        #10;
        $finish;
    end
endmodule
