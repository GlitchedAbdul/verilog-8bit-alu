module top(Result, opA, opB, opS);
    output [7:0] Result;
    input [7:0] opA, opB;
    input [3:0] opS;

    wire [7:0] w_nop, w_add, w_sub, w_and, w_or, w_xor, 
               w_invert, w_shift_left, w_shift_right;

    NOP nop_inst(w_nop, opA,opB);
    ADD add_inst(w_add, opA, opB);
    SUB sub_inst(w_sub, opA, opB);
    AND and_inst(w_and, opA, opB);
    OR or_inst(w_or, opA, opB);
    XOR xor_inst(w_xor, opA, opB);
    INVERT invert_inst(w_invert, opA);
    SHIFT_LEFT shift_left_inst(w_shift_left, opA);
    SHIFT_RIGHT shift_right_inst(w_shift_right, opA);

    MUX mux_inst(Result, w_nop, w_add, w_sub, w_and, w_or, w_xor, 
                 w_invert, w_shift_left, w_shift_right, opS);
endmodule