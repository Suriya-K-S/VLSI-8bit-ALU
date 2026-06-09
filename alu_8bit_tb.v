module alu_8bit_tb;

reg [7:0] A;
reg [7:0] B;
reg [2:0] SEL;

wire [7:0] RESULT;
wire CARRY;
wire ZERO;
wire OVERFLOW;

alu_8bit uut(
    .A(A),
    .B(B),
    .SEL(SEL),
    .RESULT(RESULT),
    .CARRY(CARRY),
    .ZERO(ZERO),
    .OVERFLOW(OVERFLOW)
);

initial begin

    A = 8'd10;
    B = 8'd5;

    // ADD
    SEL = 3'b000;
    #10;
    $display("ADD Result=%d Carry=%b Zero=%b",
              RESULT,CARRY,ZERO);

    // SUB
    SEL = 3'b001;
    #10;
    $display("SUB Result=%d Carry=%b Zero=%b",
              RESULT,CARRY,ZERO);

    // AND
    SEL = 3'b010;
    #10;
    $display("AND Result=%b",RESULT);

    // OR
    SEL = 3'b011;
    #10;
    $display("OR Result=%b",RESULT);

    // XOR
    SEL = 3'b100;
    #10;
    $display("XOR Result=%b",RESULT);

    // NOT
    SEL = 3'b101;
    #10;
    $display("NOT Result=%b",RESULT);

    // SHIFT LEFT
    SEL = 3'b110;
    #10;
    $display("SHL Result=%b",RESULT);

    // SHIFT RIGHT
    SEL = 3'b111;
    #10;
    $display("SHR Result=%b",RESULT);

    $finish;

end

endmodule