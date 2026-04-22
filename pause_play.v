module pause_play_fsm (
    input wire clk,            // System Clock (50MHz)
    input wire rst,            // Reset Button
    input wire btn_debounced,  // Input from the Debounce Module
    output reg scroll_en       // 1 = Scrolling, 0 = Paused
);

    // We need to remember the "Previous State" of the button
    // to detect the exact moment it is pressed.
    reg btn_prev;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // User Requirement: "When Reset is pressed, start scrolling"
            // So we set Enable to 1 (ON) immediately.
            scroll_en <= 1; 
            btn_prev <= 0;
        end else begin
            // 1. Edge Detection Logic
            // Check: Is button NOW 1, but WAS 0 previously?
            if (btn_debounced == 1 && btn_prev == 0) begin
                scroll_en <= ~scroll_en; // Toggle the Enable signal
            end

            // 2. Update the "Previous" memory for the next clock cycle
            btn_prev <= btn_debounced;
        end
    end

endmodule