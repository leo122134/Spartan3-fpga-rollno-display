module rotary_engine (
    input wire clk_scroll,
    input wire rst,
    input wire en,
    input wire [127:0] data_in,  
    output reg [31:0] data_out
);

   
  
    reg [127:0] shift_reg; 

    always @(posedge clk_scroll or posedge rst) begin
        if (rst) begin
            shift_reg <= data_in;
        end else if (en) begin
       
            // Rotate 128 bits (16 chars) 
            shift_reg <= {shift_reg[119:0], shift_reg[127:120]}; 
        end
    end

    // Output top 4 chars
    always @(*) begin
        data_out = shift_reg[127:96];
    end

endmodule