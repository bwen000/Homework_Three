module g_function(
    input a, b, c,
    output g
);
    wire bc;
    
    and #10 (bc, b, c);
    or #10 (g, a, bc);
    
endmodule