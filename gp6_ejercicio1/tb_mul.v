`timescale 1ns / 1ps

module tb_mul;

    reg i_a, i_b;
    reg reset, clk;
    wire o_x;

    mul uut (
        .i_a(i_a),
        .i_b(i_b),
        .o_x(o_x),
        .reset(reset),
        .clk(clk)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    task multiplicar;
        input [3:0] a;
        input [3:0] b;
        integer i;
        begin
            $display("\nMultiplicacion: %b x %b", a, b);

            for (i = 0; i < 4; i = i + 1) begin
                i_a = a[i];
                i_b = b[i];

                @(posedge clk);
                #1;

                $display(
                    "A=%b B=%b | Estado=%b | aux_result=%b | Salida=%b",
                    i_a, i_b, uut.state, uut.aux_result, o_x
                );
            end
        end
    endtask

    initial begin
        i_a = 0;
        i_b = 0;
        reset = 1;

        // Reset durante los primeros dos ciclos
        repeat (2) @(negedge clk);

        // Liberar reset
        reset = 0;

        // Multiplicaciones
        multiplicar(4'b1010, 4'b0101);
        multiplicar(4'b1111, 4'b1111);
        multiplicar(4'b0011, 4'b0011);
        multiplicar(4'b1010, 4'b0001);

        #20;
        $finish;
    end

endmodule

