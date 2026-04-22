module bigD (
    input wire clk,           // 50MHz System Clock
    input wire btn_play,      // Pause/Play Button (Physical Pin)
    input wire btn_reset,     // Reset Button (Physical Pin)
    input wire sw1,           // Selection Switch 1
    input wire sw0,           // Selection Switch 0
    output wire [7:0] seg,    // 7-Segment Cathodes (a-g + dp)
    output wire [3:0] an      // 7-Segment Anodes (Digit Select)
);

    // --- 1. Internal Wires (The "Cables" connecting blocks) ---
    wire w_clk_500Hz;    // Fast clock for display
    wire w_clk_100Hz;    // Slow clock for debounce
    wire w_clk_scroll;   // Scrolling speed clock
    
    wire w_btn_clean;    // Clean pause/play signal
    wire w_scroll_en;    // Enable signal from FSM
    
    wire [127:0] w_full_data; // The full 12-char string from Mux
    wire [31:0] w_disp_data; // The current 4-char string for display

    // --- 2. Module Instantiations ---

    // A. Clock Divider
    // Generates the 3 timing signals we need
    clock_divider u_clk_div (
        .clk(clk),
        .rst(btn_reset),
        .clk_500Hz(w_clk_500Hz),
        .clk_100Hz(w_clk_100Hz),
        .clk_scroll(w_clk_scroll)
    );

    // B. Debounce Module
    // Cleans the mechanical noise from the Play Button
    debounce u_db (
        .clk_100Hz(w_clk_100Hz),
        .reset(btn_reset),
        .btn_in(btn_play),
        .btn_out(w_btn_clean)
    );

    // C. Pause/Play FSM
    // Toggles between Scrolling and Paused
    pause_play_fsm u_fsm (
        .clk(clk),
        .rst(btn_reset),
        .btn_debounced(w_btn_clean),
        .scroll_en(w_scroll_en)
    );

    // D. Reg Mux
    // Selects the Registration Number based on switches
    reg_mux u_mux (
        .sw1(sw1),
        .sw0(sw0),
        .data_out(w_full_data)
    );

    // E. Rotary Engine
    // Rotates the text string to create the scrolling effect
    rotary_engine u_rot (
        .clk_scroll(w_clk_scroll),
        .rst(btn_reset),
        .en(w_scroll_en),
        .data_in(w_full_data),
        .data_out(w_disp_data)
    );

    // F. Display Interface
    // Multiplexes the data onto the physical 7-segment display
    display_interface u_disp (
        .clk_500Hz(w_clk_500Hz),
        .data_in(w_disp_data),
        .an(an),
        .seg(seg)
    );

endmodule