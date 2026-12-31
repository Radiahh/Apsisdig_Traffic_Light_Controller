`timescale 1ns/1ps

module traffic_light_tb;

    reg clk;
    reg reset;

    wire A_red, A_yellow, A_green;
    wire B_red, B_yellow, B_green;
    wire C_red, C_yellow, C_green;

    traffic_light uut (
        .clk(clk),
        .reset(reset),
        .A_red(A_red),
        .A_yellow(A_yellow),
        .A_green(A_green),
        .B_red(B_red),
        .B_yellow(B_yellow),
        .B_green(B_green),
        .C_red(C_red),
        .C_yellow(C_yellow),
        .C_green(C_green)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        $dumpfile("traffic_light.vcd");
        $dumpvars(0, traffic_light_tb);

        #12;
        reset = 0;

        check_state(0, 9'b001100100);
        check_state(1, 9'b010100100);
        check_state(2, 9'b100001100);
        check_state(3, 9'b100010100);
        check_state(4, 9'b100100001);
        check_state(5, 9'b100100010);
        check_state(0, 9'b001100100);

        $display("SEMUA PENGUJIAN SELESAI");
        $finish;
    end

    task check_state;
        input integer state_number;
        input [8:0] expected;

        begin
            if ({
                A_red, A_yellow, A_green,
                B_red, B_yellow, B_green,
                C_red, C_yellow, C_green
            } !== expected) begin

                $display("FAIL: State S%0d", state_number);
                $display("Expected: %b", expected);
                $display("Actual  : %b", {
                    A_red, A_yellow, A_green,
                    B_red, B_yellow, B_green,
                    C_red, C_yellow, C_green
                });

                $finish;
            end
            else begin
                $display("PASS: State S%0d", state_number);
            end

            repeat (5) @(posedge clk);
            #1;
        end
    endtask

endmodule
