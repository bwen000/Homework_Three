module h_function(
    input a, b, c,
    output h
);
    wire a_bar, b_bar, c_bar;
    wire m3_temp, m4_temp, m5_temp, m6_temp, m7_temp;
    wire m3, m4, m5, m6, m7;
    wire temp1, temp2, temp3, temp4;
    wire nand_all;
    
    nand #12 (a_bar, a, a);
    nand #12 (b_bar, b, b);
    nand #12 (c_bar, c, c);
    
    nand #12 (temp1, b, c);
    nand #12 (m3_temp, a_bar, temp1);
    nand #12 (m3, m3_temp, m3_temp);
    
    nand #12 (temp2, a, b_bar);
    nand #12 (m4_temp, temp2, c_bar);
    nand #12 (m4, m4_temp, m4_temp);
    
    nand #12 (temp3, a, b_bar);
    nand #12 (m5_temp, temp3, c);
    nand #12 (m5, m5_temp, m5_temp);
    
    nand #12 (temp4, a, b);
    nand #12 (m6_temp, temp4, c_bar);
    nand #12 (m6, m6_temp, m6_temp);
    
    wire temp5;
    nand #12 (temp5, a, b);
    nand #12 (m7_temp, temp5, c);
    nand #12 (m7, m7_temp, m7_temp);
    
    nand #12 (nand_all, m3, m4, m5, m6, m7);
    nand #12 (h, nand_all, nand_all);
    
endmodule