module ControleMultiplicacao(
   output Tgl,
   output Zerar_sync,
	output SSFF,
   input Clk,
	input Rst,
   input Start,
	input [2:0]Contador);
	
	wire C2, C1, C0, nSFF0, nSFF1, T0, T1, T2, T3, T4, Tz, SFF0, SFF1, W0, W1, OPS, Z0, Z1;
	
	not(C2, Contador[2]);
	not(C1, Contador[1]);
	not(C0, Contador[0]);
	not(nSFF0, SFF0);
	not(nSFF1, SFF1);
	
	FlipFlopD StrtFF(
	.s(SSFF),
	.a(CTRLFFS),
	.clk(Clk),
	.reset(Rst));
	
	ControleFFD CtrlS(
	.S(CTRLFFS),
	.A(Start),
	.SFF(SSFF),
	.Op(OPS));
	
	FlipFlopD FF0(
	.s(SFF0),
	.a(CTRLFF0),
	.clk(Clk),
	.reset(Rst));
	
	ControleFFD Controle0(
	.S(CTRLFF0),
	.A(C2),
	.SFF(SFF0),
	.Op(1'b0));

	FlipFlopD FF1(
	.s(SFF1),
	.a(CTRLFF1),
	.clk(Clk),
	.reset(Rst));
	
	ControleFFD Controle1(
	.S(CTRLFF1),
	.A(SFF0),
	.SFF(SFF1),
	.Op(1'b0));
	
	and And0(T0, C0, SSFF);
	and And1(T1, C1, SSFF);
	and And2(T2, C2, SSFF);
	and And3(T3, nSFF1, SSFF);
	
	or Or0(T4, T0, T1, T2, T3);
	
	not(Tgl, T4);
	
	and And5(W0, Contador[2], C1);
	and And6(W1, Contador[1], C0);
	
	and And7(W2, C2, Contador[0]);
	and And8(W3, Contador[0], Tz);
	
	not(Tz, Zerar);
	not(nStart, Start);
	
	or Or1(OPS, W0, W1, W2, W3);
	
	and And9(Zerar, C2, C1, C0, nStart);
	
	wire Zerar;
	FlipFlopD ZerarFF(
	  .s(Zerar_sync),
	  .a(Zerar),       // Zerar original (EQ_111)
	  .clk(Clk),
	  .reset(Rst)
	);

	
endmodule