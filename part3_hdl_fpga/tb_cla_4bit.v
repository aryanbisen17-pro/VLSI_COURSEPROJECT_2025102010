`timescale 1ns / 1ps

module tb_cla_4bit;
    reg        clk;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum, pmod_sum;
    wire       cout, pmod_cout;

    cla_4bit dut (
        .clk      (clk),
        .a        (a),
        .b        (b),
        .cin      (cin),
        .sum      (sum),
        .cout     (cout),
        .pmod_sum (pmod_sum),
        .pmod_cout(pmod_cout)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk; // 100 MHz

    integer ia, ib, ic;
    integer errors, checks;
    reg [4:0] expected;

    initial begin
        $dumpfile("cla_4bit_waves.vcd");
        $dumpvars(0, tb_cla_4bit);

        a = 4'h0; b = 4'h0; cin = 1'b0;
        errors = 0; checks = 0;
        @(posedge clk);

        for (ia = 0; ia < 16; ia = ia + 1) begin
            for (ib = 0; ib < 16; ib = ib + 1) begin
                for (ic = 0; ic < 2; ic = ic + 1) begin
                    @(negedge clk);
                    a   = ia[3:0];
                    b   = ib[3:0];
                    cin = ic[0];
                    expected = ia + ib + ic;

                    // 2 rising edges: input DFF capture -> output DFF capture
                    @(posedge clk);
                    @(posedge clk);
                    #1;

                    checks = checks + 1;
                    if ({cout, sum} !== expected || pmod_sum !== sum || pmod_cout !== cout) begin
                        $display("FAIL: A=%h B=%h Cin=%b | Got=%b_%h (pmod=%b_%h) Exp=%b_%h",
                                 a, b, cin, cout, sum, pmod_cout, pmod_sum, expected[4], expected[3:0]);
                        errors = errors + 1;
                    end
                end
            end
        end

        $display("cla_4bit verification complete: %0d / %0d passed, errors = %0d",
                 checks - errors, checks, errors);
        if (errors != 0) $fatal(1, "cla_4bit verification failed with %0d errors", errors);
        $finish;
    end
endmodule
