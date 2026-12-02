`timescale 1ns / 1ps

// Stage 1 & 5: Positive-edge-triggered Master-Slave TG DFF (dff_cell)
module dff_cell (
    input  wire D,
    input  wire CLK,
    output reg  Q
);
    initial Q = 1'b0;
    always @(posedge CLK) begin
        Q <= D;
    end
endmodule

// Stage 2a: Bitwise Propagate / Generate (pg_cell)
module pg_cell (
    input  wire A,
    input  wire B,
    output wire P,
    output wire G
);
    assign P = A ^ B;
    assign G = A & B;
endmodule

// Stage 2b: 2-Bit Group Propagate / Generate (GRP_PG2)
module grp_pg2 (
    input  wire P_hi,
    input  wire G_hi,
    input  wire P_lo,
    input  wire G_lo,
    output wire P_grp,
    output wire G_grp
);
    assign P_grp = P_hi & P_lo;
    assign G_grp = G_hi | (P_hi & G_lo);
endmodule

// Stage 2c: Fast 2-Input AND for P20 / P30 (AND2_FAST)
module and2_fast (
    input  wire A,
    input  wire B,
    output wire Y
);
    assign Y = A & B;
endmodule

// Stage 3: Domino Carry Lookahead Cell for C4 (domino_carry_c4 RTL equivalent)
module domino_carry_c4 (
    input  wire G32,
    input  wire P32,
    input  wire G10,
    input  wire P30,
    input  wire C0,
    output wire C4
);
    assign C4 = G32 | (P32 & G10) | (P30 & C0);
endmodule

// Stage 3: Full 4-Bit Domino Carry Lookahead Network
module domino_carry_network (
    input  wire [3:0] p,
    input  wire [3:0] g,
    input  wire       c0,
    output wire       c1,
    output wire       c2,
    output wire       c3,
    output wire       c4
);
    wire p10, g10, p32, g32, p20, p30;

    grp_pg2   u_pg10 (.P_hi(p[1]), .G_hi(g[1]), .P_lo(p[0]), .G_lo(g[0]), .P_grp(p10), .G_grp(g10));
    grp_pg2   u_pg32 (.P_hi(p[3]), .G_hi(g[3]), .P_lo(p[2]), .G_lo(g[2]), .P_grp(p32), .G_grp(g32));
    and2_fast u_p20  (.A(p[2]),    .B(p10),     .Y(p20));
    and2_fast u_p30  (.A(p32),     .B(p10),     .Y(p30));

    assign c1 = g[0] | (p[0] & c0);
    assign c2 = g10  | (p10  & c0);
    assign c3 = g[2] | (p[2] & g10) | (p20 & c0);

    domino_carry_c4 u_dom_c4 (
        .G32(g32),
        .P32(p32),
        .G10(g10),
        .P30(p30),
        .C0 (c0),
        .C4 (c4)
    );
endmodule

// Stage 4: Static CMOS Sum XOR (sum_xor_cell)
module sum_xor_cell (
    input  wire P,
    input  wire C,
    output wire S
);
    assign S = P ^ C;
endmodule

// 4-Bit Combinational CLA Core
module cla_4bit_core (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       c0,
    output wire [3:0] s,
    output wire       c4
);
    wire [3:0] p, g;
    wire c1, c2, c3;

    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : g_pg_stage
            pg_cell u_pg (.A(a[i]), .B(b[i]), .P(p[i]), .G(g[i]));
        end
    endgenerate

    domino_carry_network u_carry_stage (
        .p (p),
        .g (g),
        .c0(c0),
        .c1(c1),
        .c2(c2),
        .c3(c3),
        .c4(c4)
    );

    sum_xor_cell u_sum0 (.P(p[0]), .C(c0), .S(s[0]));
    sum_xor_cell u_sum1 (.P(p[1]), .C(c1), .S(s[1]));
    sum_xor_cell u_sum2 (.P(p[2]), .C(c2), .S(s[2]));
    sum_xor_cell u_sum3 (.P(p[3]), .C(c3), .S(s[3]));
endmodule

// Top-Level Registered 4-Bit CLA (Exact Port Match for 4-Bit Boolean Board XDC)
module cla_4bit (
    input  wire       clk,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout,
    output wire [3:0] pmod_sum,
    output wire       pmod_cout
);
    wire [3:0] a_q, b_q;
    wire       cin_q;
    wire [3:0] s_int;
    wire       cout_int;

    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : g_in_reg
            dff_cell u_dff_a (.D(a[i]), .CLK(clk), .Q(a_q[i]));
            dff_cell u_dff_b (.D(b[i]), .CLK(clk), .Q(b_q[i]));
        end
    endgenerate
    dff_cell u_dff_cin (.D(cin), .CLK(clk), .Q(cin_q));

    cla_4bit_core u_cla4 (
        .a (a_q),
        .b (b_q),
        .c0(cin_q),
        .s (s_int),
        .c4(cout_int)
    );

    generate
        for (i = 0; i < 4; i = i + 1) begin : g_out_reg
            dff_cell u_dff_s (.D(s_int[i]), .CLK(clk), .Q(sum[i]));
        end
    endgenerate
    dff_cell u_dff_cout (.D(cout_int), .CLK(clk), .Q(cout));

    assign pmod_sum  = sum;
    assign pmod_cout = cout;
endmodule
