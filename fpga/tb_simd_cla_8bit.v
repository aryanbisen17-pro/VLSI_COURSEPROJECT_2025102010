`timescale 1ns / 1ps

module tb_simd_cla_8bit;
    reg        clk;
    reg  [7:0] a, b;
    reg        cin, simd_mode;
    wire [7:0] sum, pmod_sum;
    wire       cout_lo, cout, pmod_cout_lo, pmod_cout;

    simd_cla_8bit dut (
        .clk         (clk),
        .a           (a),
        .b           (b),
        .cin         (cin),
        .simd_mode   (simd_mode),
        .sum         (sum),
        .cout_lo     (cout_lo),
        .cout        (cout),
        .pmod_sum    (pmod_sum),
        .pmod_cout_lo(pmod_cout_lo),
        .pmod_cout   (pmod_cout)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk; // 100 MHz

    integer i, seed, errors, checks;

    task run_vec;
        input [7:0] va, vb;
        input       vcin, vmode;
        reg   [4:0] exp_lo, exp_hi;
        begin
            @(negedge clk);
            a         = va;
            b         = vb;
            cin       = vcin;
            simd_mode = vmode;

            exp_lo = va[3:0] + vb[3:0] + vcin;
            exp_hi = va[7:4] + vb[7:4] + (vmode ? 1'b0 : exp_lo[4]);

            // 2 rising edges: input DFF capture -> output DFF capture
            @(posedge clk);
            @(posedge clk);
            #1;

            checks = checks + 1;
            if (sum !== {exp_hi[3:0], exp_lo[3:0]} ||
                cout_lo !== exp_lo[4] || cout !== exp_hi[4] ||
                pmod_sum !== sum || pmod_cout_lo !== cout_lo || pmod_cout !== cout) begin
                $display("FAIL (mode=%b): A=%h B=%h Cin=%b | Got C8=%b C4=%b S=%h | Exp C8=%b C4=%b S=%h",
                         vmode, va, vb, vcin, cout, cout_lo, sum,
                         exp_hi[4], exp_lo[4], {exp_hi[3:0], exp_lo[3:0]});
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("simd_cla_8bit_waves.vcd");
        $dumpvars(0, tb_simd_cla_8bit);

        a = 8'h00; b = 8'h00; cin = 1'b0; simd_mode = 1'b0;
        errors = 0; checks = 0; seed = 32'h20251020;
        @(posedge clk);

        // Directed corner vectors (Mode 0 & Mode 1)
        run_vec(8'h00, 8'h00, 1'b0, 1'b0);
        run_vec(8'h7F, 8'h00, 1'b1, 1'b0); // Worst-case 8-bit Mode-0 S7 rising
        run_vec(8'hFF, 8'h00, 1'b1, 1'b0); // Full ripple C8
        run_vec(8'h7F, 8'h00, 1'b1, 1'b1); // Mode-1 carry isolation check (C4=1 blocked)
        run_vec(8'hFF, 8'hFF, 1'b1, 1'b0); // All-generate saturation Mode 0
        run_vec(8'hFF, 8'hFF, 1'b1, 1'b1); // All-generate saturation Mode 1

        // 1,000 randomized vectors across both modes
        for (i = 0; i < 1000; i = i + 1) begin
            run_vec($random(seed), $random(seed), $random(seed), i[0]);
        end

        $display("simd_cla_8bit verification complete: %0d / %0d passed, errors = %0d",
                 checks - errors, checks, errors);
        if (errors != 0) $fatal(1, "simd_cla_8bit verification failed with %0d errors", errors);
        $finish;
    end
endmodule
