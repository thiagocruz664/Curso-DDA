module fir_filter(i_x, o_y, clock);
    parameter IN_NB = 16;
    parameter IN_FNB = 15;
    parameter OUT_NB = 18;
    parameter OUT_FNB = 16;

    parameter COEF_H0 = 1;
    parameter COEF_H1 = 1;
    parameter COEF_H2 = 1;
    parameter COEF_H3 = 1;
endmodule