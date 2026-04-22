module reg_mux (
    input wire sw1,
    input wire sw0,
    output reg [127:0] data_out 
);

   
    
    // NUMBERS
    localparam N0 = 8'b11000000; 
    localparam N1 = 8'b11111001; 
    localparam N2 = 8'b10100100; 
    localparam N4 = 8'b10011001; 
    localparam N5 = 8'b10010010; 
    localparam N9 = 8'b10010000; 

  
    localparam LS = 8'b10010010; 
    localparam LP = 8'b10001100; 
    localparam LE = 8'b10000110; 
    localparam LL = 8'b11000111; 
    localparam LC = 8'b11000110; 

   
    //letters
    localparam LD = 8'b10100001; 
  
    localparam LA = 8'b10001000;
   
    localparam LB = 8'b10000011;

    localparam LF = 8'b10001110;

    localparam LN = 8'b10101011;

    localparam LI = N1; 

   
    localparam DASH  = 8'b10111111; 
    localparam blank = 8'b11111111; 

    
    always @(*) begin
        case ({sw1, sw0})
            // Selection 00: SP24-ELC-124
            2'b00: begin
                data_out = {LS, LP, N2, N4, DASH, LE, LL, LC, DASH, N1, N2, N4, blank, DASH, DASH, blank};
            end

            2'b01: begin
                data_out = {LS, LP, N2, N4, DASH, LE, LL, LC, DASH, N0, N0, N5, blank, DASH, DASH, blank};
            end

            2'b10: begin
                data_out = {LS, LP, N2, N4, DASH, LE, LL, LC, DASH, N0, N9, N1, blank, DASH, DASH, blank};
            end

            2'b11: begin
                data_out = {LD, LL, LD, blank, DASH, blank, LL, LA, LB, DASH, LF, LI, LN, LA, LL, blank};
            end
        endcase
    end

endmodule