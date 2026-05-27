`timescale 1ns / 1ps

module logicalsheme_tb;

    logic a, b, c, d, e, f, g;
    logic y;
    
    logicalsheme logicalsheme1 (.a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .y(y));
    
    initial begin
        a = 0; b = 0; c = 0; d = 0; e = 0; f = 0; g = 0; #10;
        assert (y === 1) else $error("(a = 0; b = 0; c = 0; d = 0; e = 0; f = 0; g = 0;), y = %b, yexpected = 1", y);
        
        a = 0; b = 0; c = 0; d = 0; e = 0; f = 1; g = 0; #10;
        assert (y === 1) else $error("(a = 0; b = 0; c = 0; d = 0; e = 0; f = 1; g = 0;), y = %b, yexpected = 1", y);
        
        a = 0; b = 0; c = 0; d = 1; e = 1; f = 1; g = 1; #10;
        assert (y === 0) else $error("(a = 0; b = 0; c = 0; d = 1; e = 1; f = 1; g = 1;), y = %b, yexpected = 0", y);
        
    end
    
endmodule
