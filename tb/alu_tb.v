`timescale 1ns/1ps

module alu_tb;

    parameter WIDTH = 8;

    reg  [WIDTH-1:0] A;
    reg  [WIDTH-1:0] B;
    reg  [2:0] opcode;

    wire [WIDTH-1:0] result;

    integer tests_passed;
    integer tests_failed;


    // ========================================
    // DESIGN UNDER TEST
    // ========================================

    alu #(
        .WIDTH(WIDTH)
    ) dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result)
    );


    // ========================================
    // SELF-CHECKING TEST TASK
    // ========================================

    task check_result;

        input [WIDTH-1:0] test_A;
        input [WIDTH-1:0] test_B;
        input [2:0] test_opcode;
        input [WIDTH-1:0] expected_result;
        input [8*12-1:0] operation;

        begin

            A = test_A;
            B = test_B;
            opcode = test_opcode;

            #10;

            if (result === expected_result) begin

                $display(
                    "[PASS] %s : A=%0d B=%0d Result=%0d",
                    operation,
                    A,
                    B,
                    result
                );

                tests_passed = tests_passed + 1;

            end
            else begin

                $display(
                    "[FAIL] %s : A=%0d B=%0d Expected=%0d Result=%0d",
                    operation,
                    A,
                    B,
                    expected_result,
                    result
                );

                tests_failed = tests_failed + 1;

            end

        end

    endtask


    // ========================================
    // TEST SEQUENCE
    // ========================================

    initial begin

        // Waveform generation
        $dumpfile("waveforms/alu.vcd");
        $dumpvars(0, alu_tb);


        // Initialize test counters
        tests_passed = 0;
        tests_failed = 0;


        $display("");
        $display("========================================");
        $display("      PARAMETERIZED ALU TESTBENCH");
        $display("========================================");
        $display("");


        // ========================================
        // BASIC FUNCTIONAL TESTS
        // ========================================

        check_result(
            8'd5,
            8'd3,
            3'b000,
            8'd8,
            "ADD"
        );


        check_result(
            8'd5,
            8'd3,
            3'b001,
            8'd2,
            "SUB"
        );


        check_result(
            8'd5,
            8'd3,
            3'b010,
            8'd1,
            "AND"
        );


        check_result(
            8'd5,
            8'd3,
            3'b011,
            8'd7,
            "OR"
        );


        check_result(
            8'd5,
            8'd3,
            3'b100,
            8'd6,
            "XOR"
        );


        check_result(
            8'd5,
            8'd3,
            3'b101,
            8'd10,
            "SHL"
        );


        check_result(
            8'd5,
            8'd3,
            3'b110,
            8'd2,
            "SHR"
        );


        // SLT False condition
        check_result(
            8'd5,
            8'd3,
            3'b111,
            8'd0,
            "SLT_FALSE"
        );


        // SLT True condition
        check_result(
            8'd2,
            8'd5,
            3'b111,
            8'd1,
            "SLT_TRUE"
        );


        // ========================================
        // EDGE CASE TESTS
        // ========================================


        // Zero addition
        check_result(
            8'd0,
            8'd0,
            3'b000,
            8'd0,
            "ADD_ZERO"
        );


        // 8-bit addition overflow
        // 255 + 1 = 256
        // 8-bit result wraps to 0
        check_result(
            8'd255,
            8'd1,
            3'b000,
            8'd0,
            "ADD_OVF"
        );


        // Subtraction underflow
        // 0 - 1 wraps to 255
        check_result(
            8'd0,
            8'd1,
            3'b001,
            8'd255,
            "SUB_UFLOW"
        );


        // AND with zero
        check_result(
            8'd255,
            8'd0,
            3'b010,
            8'd0,
            "AND_ZERO"
        );


        // OR with zero
        check_result(
            8'd255,
            8'd0,
            3'b011,
            8'd255,
            "OR_ZERO"
        );


        // XOR identical values
        check_result(
            8'd170,
            8'd170,
            3'b100,
            8'd0,
            "XOR_SAME"
        );


        // Left shift overflow
        // 10000000 << 1
        // Shifted bit is discarded
        check_result(
            8'd128,
            8'd0,
            3'b101,
            8'd0,
            "SHL_OVF"
        );


        // Right shift minimum value
        // 00000001 >> 1 = 00000000
        check_result(
            8'd1,
            8'd0,
            3'b110,
            8'd0,
            "SHR_MIN"
        );


        // SLT equal values
        // 5 < 5 is FALSE
        check_result(
            8'd5,
            8'd5,
            3'b111,
            8'd0,
            "SLT_EQUAL"
        );


        // ========================================
        // TEST SUMMARY
        // ========================================

        $display("");
        $display("========================================");

        $display(
            "TESTS PASSED : %0d",
            tests_passed
        );

        $display(
            "TESTS FAILED : %0d",
            tests_failed
        );

        $display("========================================");


        if (tests_failed == 0) begin

            $display("");
            $display("ALL TESTS PASSED");

        end
        else begin

            $display("");
            $display("SOME TESTS FAILED");

        end


        $display("");

        $finish;

    end

endmodule
