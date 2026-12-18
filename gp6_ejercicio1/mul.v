module mul (i_a, i_b, o_x, reset, clk);
parameter NB_STATE = 2; //4 estados
parameter NB_DATA = 4;

input i_a;
input i_b;
input reset;
input clk;

output  reg     o_x;

reg     [NB_STATE-1 : 0]    state;
reg     [NB_DATA-1 : 0]     aux_i_a;
reg     [NB_DATA-1 : 0]     aux_i_b;
reg     [2 : 0]             aux_result;

always @(posedge clk or posedge reset) begin
    if (reset) begin //estado de reset, con reset en alto
        state <= 2'b00;
        aux_i_a <= 4'b0000;
        aux_i_b <= 4'b0000;
        aux_result <= 3'b000;
        o_x <= 1'b0;
    end else begin //logica del multiplicador
        case (state)
            2'b00: begin
                aux_result = {2'b00,(i_a & i_b)};
                aux_i_a[0] <= i_a;
                aux_i_b[0] <= i_b;

                o_x <= aux_result[0];

                state <= 3'b001;
            end
            2'b01: begin
                aux_result = {2'b00, aux_i_a[0] & i_b} +
                                {2'b00, i_a & aux_i_b[0]};
                aux_i_a[1] <= i_a;
                aux_i_b[1] <= i_b;

                o_x <= aux_result[0];

                state <= 3'b010;
            end
            2'b10: begin
                aux_result = {2'b00, aux_i_a[0] & i_b} +
                                {2'b00, aux_i_a[1] & aux_i_b[1]} +
                                {2'b00, i_a & aux_i_b[0]} +
                                {2'b00, aux_result[1]};
                aux_i_a[2] <= i_a;
                aux_i_b[2] <= i_b;

                o_x <= aux_result[0];

                state <= 3'b011;
            end
            2'b11: begin
                aux_result = {2'b00, aux_i_a[0] & i_b} +
                                {2'b00, aux_i_a[1] & aux_i_b[2]} +
                                {2'b00, aux_i_a[2] & aux_i_b[1]} +
                                {2'b00, i_a & aux_i_b[0]} +
                                {2'b00, aux_result[1]};
                aux_i_a[3] <= i_a;
                aux_i_b[3] <= i_b;

                o_x <= aux_result[0];

                state <= 3'b000;
            end
        endcase
    end
end

endmodule