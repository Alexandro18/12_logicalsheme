`timescale 1ns / 1ps

//Разработайте модуль, реализующий схему, указанную в png файле

module logicalsheme(
    input logic a, b, c, d, e, f, g,
    output logic y
    );
    
    assign y = (~d | (a & b & c)) | (~e & (~f | ~g));
    
endmodule
