`timescale 1ns / 1ps
module SUB_TEST;
    reg [7:0] opA, opB;
    wire [7:0] result;
    SUB uut (result, opA, opB);

    initial begin
        $display("Time\topA\t\topB\t\tResult");
        $monitor("%0t\t%b\t%b\t%b", $time, opA, opB, result);

        opA = 8'b00010000;
        opB = 8'b00000001;
        #10;

        opA = 8'b00001111;
        opB = 8'b00001111;
        #10;
        $finish;
    end
endmodule
