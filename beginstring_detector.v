typedef enum logic [3:0] {
    S0 = 4'd0,
    S1 = 4'd1,
    S2 = 4'd2,
    S3 = 4'd3,
    S4 = 4'd4,
    S5 = 4'd5,
    S6 = 4'd6,
    S7 = 4'd7,
    S8 = 4'd8,
    S9 = 4'd9,
    S10 = 4'd10,
    S11 = 4'd11,
    S12 = 4'd12,
    S13 = 4'd13
} state_t;

module begin_detector(input [7:0] data_in, input clk, input rst, output detected);

    state_t current_state, next_state;

    // Sequential logic for state update
    always_ff @ (posedge clk or posedge rst) begin 
        if (rst) current_state <= S0;
        else current_state <= next_state;
    end

    // Combinational logic for next_state
    always_comb begin 
        // Default to current_state to avoid unintended latches.
        next_state = current_state; 
        case (current_state)
            S0: if (data_in == 8'd56) next_state = S1; // Use blocking assignment
            S1: begin 
                if (data_in == 8'd61) next_state = S2;
                else next_state = S0;
            end
            S2: begin
                if (data_in == 8'd70) next_state = S3;
                else next_state = S0;
            end
            S3: begin
                if (data_in == 8'd73) next_state = S4;
                else next_state = S0;
            end
            S4: begin
                if(data_in == 8'd88) next_state = S5;
                else next_state = S0;
            end
            S5: begin 
                if (data_in == 8'd46) next_state = S6;
                else next_state = S0;
            end
            S6: begin
                if (data_in == 8'd52) next_state = S7;
                else next_state = S0;
            end
            S7: begin
                if (data_in == 8'd46) next_state = S8;
                else next_state = S0;
            end
            S8: begin
                if (data_in == 8'd50) next_state = S9;
                else next_state = S0;
            end
            S9: begin
                if (data_in == 8'd92) next_state = S10;
                else next_state = S0;
            end
            S10: begin
                if (data_in == 8'd120) next_state = S11;
                else next_state = S0;
            end
            S11: begin
                if (data_in == 8'd48) next_state = S12;
                else next_state = S0;
            end
            S12: begin 
                if (data_in == 8'd49) next_state = S13;
                else next_state = S0;
            end
            S13: next_state = S0;
            default: next_state = S0; // Best practice for robustness
        endcase
    end

    // Output is driven by a continuous assignment
    assign detected = (current_state == S13);

endmodule