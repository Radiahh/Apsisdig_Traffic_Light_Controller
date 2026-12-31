module traffic_light (
    input wire clk,
    input wire reset,

    output reg A_red,
    output reg A_yellow,
    output reg A_green,

    output reg B_red,
    output reg B_yellow,
    output reg B_green,

    output reg C_red,
    output reg C_yellow,
    output reg C_green
);

    parameter S0 = 3'd0;
    parameter S1 = 3'd1;
    parameter S2 = 3'd2;
    parameter S3 = 3'd3;
    parameter S4 = 3'd4;
    parameter S5 = 3'd5;

    reg [2:0] state;
    reg [3:0] counter;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= S0;
            counter <= 0;
        end
        else begin
            if (counter == 4'd4) begin
                counter <= 0;

                case (state)
                    S0: state <= S1;
                    S1: state <= S2;
                    S2: state <= S3;
                    S3: state <= S4;
                    S4: state <= S5;
                    S5: state <= S0;
                    default: state <= S0;
                endcase
            end
            else begin
                counter <= counter + 1;
            end
        end
    end

    always @(*) begin
        A_red = 1;
        A_yellow = 0;
        A_green = 0;

        B_red = 1;
        B_yellow = 0;
        B_green = 0;

        C_red = 1;
        C_yellow = 0;
        C_green = 0;

        case (state)
            S0: begin
                A_red = 0;
                A_green = 1;
            end

            S1: begin
                A_red = 0;
                A_yellow = 1;
            end

            S2: begin
                B_red = 0;
                B_green = 1;
            end

            S3: begin
                B_red = 0;
                B_yellow = 1;
            end

            S4: begin
                C_red = 0;
                C_green = 1;
            end

            S5: begin
                C_red = 0;
                C_yellow = 1;
            end
        endcase
    end

endmodule


