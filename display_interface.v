module display_interface (
    input wire clk_500Hz,      // Fast switching clock
    input wire [31:0] data_in, // 4 characters from Rotary Engine
    output reg [3:0] an,       // Anode signals (Selects the digit)
    output reg [7:0] seg       // Segment signals (Lights up a-g)
);

    // 2-bit Counter to count 0, 1, 2, 3
    reg [1:0] digit_select;

    always @(posedge clk_500Hz) begin
        digit_select <= digit_select + 1;
    end

    // Multiplexing Logic
    always @(*) begin
        case (digit_select)
            // Digit 0 (Left-most)
            2'b00: begin
                an = 4'b0111;              // Activate 1st Digit (0 = ON)
                seg = data_in[31:24];     // Output 1st Char (Inverted for Common Anode)
            end

            // Digit 1
            2'b01: begin
                an = 4'b1011;              // Activate 2nd Digit
                seg = data_in[23:16];     // Output 2nd Char
            end

            // Digit 2
            2'b10: begin
                an = 4'b1101;              // Activate 3rd Digit
                seg = data_in[15:8];      // Output 3rd Char
            end

            // Digit 3 (Right-most)
            2'b11: begin
                an = 4'b1110;              // Activate 4th Digit
                seg = data_in[7:0];       // Output 4th Char
            end
        endcase
    end

endmodule