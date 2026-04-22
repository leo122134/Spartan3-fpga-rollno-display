module clock_divider (
    input wire clk,        // 50MHz System Clock
    input wire rst,        // Reset Button
    output reg clk_500Hz,  // For Display Refresh
    output reg clk_100Hz,  // For Button Debouncing
    output reg clk_scroll  // For Text Scrolling (Speed)
);

    // --- 1. Logic for 500 Hz Clock (Display) ---
    // Count to 50,000 to toggle (50MHz / 500Hz / 2)
	 
    integer count_500 = 0;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count_500 <= 0;
            clk_500Hz <= 0;
        end else if (count_500 == 49999) begin
            count_500 <= 0;        // Reset counter
            clk_500Hz <= ~clk_500Hz; // Toggle clock
        end else begin
            count_500 <= count_500 + 1;
        end
    end

    // --- 2. Logic for 100 Hz Clock (Debounce) ---
    // Count to 250,000 to toggle (50MHz / 100Hz / 2)
    integer count_100 = 0;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count_100 <= 0;
            clk_100Hz <= 0;
        end else if (count_100 == 249999) begin
            count_100 <= 0;
            clk_100Hz <= ~clk_100Hz;
        end else begin
            count_100 <= count_100 + 1;
        end
    end

    // --- 3. Logic for Scrolling Clock (Speed) ---
    // Count to 12,500,000 to toggle (approx 2 Hz)
    integer count_scroll = 0;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count_scroll <= 0;
            clk_scroll <= 0;
        end else if (count_scroll == 12499999) begin
            count_scroll <= 0;
            clk_scroll <= ~clk_scroll;
        end else begin
            count_scroll <= count_scroll + 1;
        end
    end

endmodule