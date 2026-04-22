module debounce (
    input wire clk_100Hz,  
    input wire reset,     
    input wire btn_in,    
    output reg btn_out     
);

    // Three temporary storage bits (like a small memory)
    reg q1, q2, q3;

    always @(posedge clk_100Hz or posedge reset) begin
        if (reset) begin
         
            q1 <= 0;
            q2 <= 0;
            q3 <= 0;
            btn_out <= 0;
        end else begin
          
           
            q3 <= q2;     // Oldest value moves to q3
            q2 <= q1;     // Middle value moves to q2
            q1 <= btn_in; // Newest button value enters q1

            // --- Stability Check ---
            // If all 3 values are the same (all 1 or all 0),
            // it means the button has stopped bouncing.
            if (q1 == q2 && q2 == q3) begin
                btn_out <= q1; // Update the real output
            end
            // If they are different (bouncing), do nothing.
        end
    end

endmodule