module alu_8bit(
    input [7:0] A,
    input [7:0] B,
    input [2:0] SEL,

    output reg [7:0] RESULT,
    output reg CARRY,
    output reg ZERO,
    output reg OVERFLOW
);

reg [8:0] temp;

always @(*) begin

    CARRY = 0;
    OVERFLOW = 0;

    case(SEL)

        3'b000:
        begin
            temp = A + B;
            RESULT = temp[7:0];
            CARRY = temp[8];
        end

        3'b001:
        begin
            temp = A - B;
            RESULT = temp[7:0];
            CARRY = temp[8];
        end

        3'b010: RESULT = A & B;

        3'b011: RESULT = A | B;

        3'b100: RESULT = A ^ B;

        3'b101: RESULT = ~A;

        3'b110: RESULT = A << 1;

        3'b111: RESULT = A >> 1;

    endcase

    ZERO = (RESULT == 8'b0);

end

endmodule