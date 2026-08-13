`timescale 1ns/1ps

module testbench;

    reg [3:0] A;
    reg [3:0] B;
    reg [2:0] OP;

    wire [3:0] RESULT;
    wire CARRY_BORROW;

    integer pass_count;
    integer fail_count;

    alu_4bit DUT (
        .A(A),
        .B(B),
        .OP(OP),
        .RESULT(RESULT),
        .CARRY_BORROW(CARRY_BORROW)
    );

    // ------------------------------------------------
    // Automatic checking task
    // ------------------------------------------------
    task check_result;
        input [3:0] expected_result;
        input expected_carry;

        begin
            #1;

            if ((RESULT === expected_result) &&
                (CARRY_BORROW === expected_carry)) begin

                $display("PASS: A=%h B=%h OP=%b RESULT=%h CARRY=%b",
                         A, B, OP, RESULT, CARRY_BORROW);

                pass_count = pass_count + 1;

            end
            else begin

                $display("FAIL: A=%h B=%h OP=%b",
                         A, B, OP);

                $display("      Expected: RESULT=%h CARRY=%b",
                         expected_result, expected_carry);

                $display("      Actual:   RESULT=%h CARRY=%b",
                         RESULT, CARRY_BORROW);

                fail_count = fail_count + 1;

            end
        end
    endtask


    // ------------------------------------------------
    // Test cases
    // ------------------------------------------------
    initial begin

        pass_count = 0;
        fail_count = 0;

        // ONLY waveform signals are dumped
        $dumpfile("alu_waveform.vcd");

        $dumpvars(0,
                  A,
                  B,
                  OP,
                  RESULT,
                  CARRY_BORROW);

        $display("");
        $display("==============================================");
        $display("          4-BIT ALU FUNCTIONAL TEST");
        $display("==============================================");


        // ============================================
        // ADDITION
        // OP = 000
        // ============================================

        A = 4'h3;
        B = 4'h2;
        OP = 3'b000;
        #10;
        check_result(4'h5, 1'b0);

        A = 4'h5;
        B = 4'h3;
        OP = 3'b000;
        #10;
        check_result(4'h8, 1'b0);

        A = 4'h7;
        B = 4'h1;
        OP = 3'b000;
        #10;
        check_result(4'h8, 1'b0);

        // 15 + 1 = 16
        // RESULT = 0000, CARRY = 1
        A = 4'hF;
        B = 4'h1;
        OP = 3'b000;
        #10;
        check_result(4'h0, 1'b1);


        // ============================================
        // SUBTRACTION
        // OP = 001
        // ============================================

        A = 4'h6;
        B = 4'h2;
        OP = 3'b001;
        #10;
        check_result(4'h4, 1'b0);

        A = 4'h8;
        B = 4'h3;
        OP = 3'b001;
        #10;
        check_result(4'h5, 1'b0);

        A = 4'hF;
        B = 4'h5;
        OP = 3'b001;
        #10;
        check_result(4'hA, 1'b0);


        // ============================================
        // AND
        // OP = 010
        // ============================================

        A = 4'hC;
        B = 4'hA;
        OP = 3'b010;
        #10;
        check_result(4'h8, 1'b0);

        A = 4'hF;
        B = 4'hA;
        OP = 3'b010;
        #10;
        check_result(4'hA, 1'b0);

        A = 4'h9;
        B = 4'h3;
        OP = 3'b010;
        #10;
        check_result(4'h1, 1'b0);


        // ============================================
        // OR
        // OP = 011
        // ============================================

        A = 4'hC;
        B = 4'hA;
        OP = 3'b011;
        #10;
        check_result(4'hE, 1'b0);

        A = 4'h1;
        B = 4'h2;
        OP = 3'b011;
        #10;
        check_result(4'h3, 1'b0);

        A = 4'h8;
        B = 4'h7;
        OP = 3'b011;
        #10;
        check_result(4'hF, 1'b0);


        // ============================================
        // XOR
        // OP = 100
        // ============================================

        A = 4'hC;
        B = 4'hA;
        OP = 3'b100;
        #10;
        check_result(4'h6, 1'b0);

        A = 4'hF;
        B = 4'hA;
        OP = 3'b100;
        #10;
        check_result(4'h5, 1'b0);

        A = 4'h9;
        B = 4'h3;
        OP = 3'b100;
        #10;
        check_result(4'hA, 1'b0);


        // ============================================
        // VERIFICATION SUMMARY
        // ============================================

        $display("");
        $display("==============================================");
        $display("             VERIFICATION SUMMARY");
        $display("==============================================");

        $display("TOTAL TESTS : %0d",
                 pass_count + fail_count);

        $display("PASSED      : %0d",
                 pass_count);

        $display("FAILED      : %0d",
                 fail_count);

        if (fail_count == 0) begin
            $display("RESULT      : ALL TESTS PASSED");
        end
        else begin
            $display("RESULT      : SOME TESTS FAILED");
        end

        $display("==============================================");

        $finish;

    end

endmodule
