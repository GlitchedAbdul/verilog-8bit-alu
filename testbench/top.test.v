`timescale 1ns / 1ps
module testbench;
    wire [7:0] Result;
    reg [7:0] opA, opB;
    reg [3:0] opS;
    top UUT(Result, opA, opB, opS); 

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, testbench);

        opS = 4'd1;
        opA = 8'd2;
        opB = 8'd5;
        #10;
        $display("ADD: %d + %d = %d", opA, opB, Result);

        opS = 4'd2;
        opA = 8'd9;
        opB = 8'd4;
        #10;
        $display("SUB: %d - %d = %d", opA, opB, Result);
        $finish;
    end
endmodule

// iverilog -o alu_sim *.v 
// vvp alu_sim
// open alu.vcd

// these helps to run the whole alu and runs and compiles all the .v files