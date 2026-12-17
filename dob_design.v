module birthday_detector_fsm (
    input clk,
    input rst,
    input serial_in,
    output reg detected
);

    // FSM states
    reg [3:0] state;
    reg [3:0] next_state;

    localparam S0 = 4'd0;
    localparam S1 = 4'd1;
    localparam S2 = 4'd2;
    localparam S3 = 4'd3;
    localparam S4 = 4'd4;
    localparam S5 = 4'd5;
    localparam S6 = 4'd6;
    localparam S7 = 4'd7;
    localparam S8 = 4'd8;

    // Next state logic
    always @(*) begin

        case (state)

            S0: next_state = serial_in ? S1 : S0;

            S1: next_state = serial_in ? S1 : S2;

            S2: next_state = serial_in ? S1 : S3;

            S3: next_state = serial_in ? S1 : S4;

            S4: next_state = serial_in ? S1 : S5;

            S5: next_state = serial_in ? S6 : S0;

            S6: next_state = serial_in ? S7 : S2;

            S7: next_state = serial_in ? S1 : S8;

            S8: next_state = serial_in ? S1 : S3;

            default: next_state = S0;

        endcase

    end

    // State register and output
    always @(posedge clk) begin

        if (rst) begin
            state <= S0;
            detected <= 1'b0;
        end

        else begin
            state <= next_state;

            if ((state == S8) && (serial_in == 1'b1))
                detected <= 1'b1;
            else
                detected <= 1'b0;
        end

    end

endmodule
