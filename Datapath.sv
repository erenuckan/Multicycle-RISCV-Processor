module Datapath(
		input logic clk,
		input logic reset,
		input logic [31:0] ReadData,
		input logic PCWrite,
		input logic AdrSrc,
		input logic IRWrite,
		input logic [1:0] ResultSrc,
		input logic [2:0] ALUControl,
		input logic [1:0] ALUSrcA,
		input logic [1:0] ALUSrcB,
		input logic [1:0] ImmSrc,
		input logic RegWrite,
		
		output logic [6:0] op,
		output logic [2:0] funct3,
		output logic funct7b5,
		output logic zero,
		output logic [31:0] Adr,
		output logic [31:0] WriteData

);
	
	logic [31:0] PC;
	logic [31:0] Result;
	logic [31:0] Instr;
	logic [31:0] Data;
	logic [31:0] RD1;
	logic [31:0] RD2;
	logic [31:0] ImmExt;
	logic [31:0] OldPC;
	logic [31:0] A;
	logic [31:0] SrcA;
	logic [31:0] SrcB;
	logic [31:0] ALUResult;
	logic [31:0] ALUOut;
	
	assign op 		 = Instr[6:0];
	assign funct3 	 = Instr[14:12];
	assign funct7b5 = Instr[30];
	
	FlopEnr #(32) pcreg(clk, reset, PCWrite, Result, PC);
	
	Mux2 #(32) pcadr(PC, Result, AdrSrc, Adr);

	FlopEnr2 #(32) meminstr(clk, reset, IRWrite, PC, ReadData, OldPC, Instr);
	
	Flopr #(32) memrd(clk, reset, ReadData, Data);
	
	RegFile regf(
		.clk(clk),
		.we3(RegWrite),
		.a1(Instr[19:15]),
		.a2(Instr[24:20]),
		.a3(Instr[11:7]),
		.wd3(Result),
		.rd1(RD1),
		.rd2(RD2)
	);
	
	Extend ext(Instr[31:7], ImmSrc, ImmExt);
	
	Flopr2 #(32) rfdest(clk, reset, RD1, RD2, A, WriteData);
	
	Mux3 #(32) alusrca(PC, OldPC, A, ALUSrcA, SrcA);
	
	Mux3 #(32) alusrcb(WriteData, ImmExt, 32'd4, ALUSrcB, SrcB);
	
	ALU alu(
		.a(SrcA),
		.b(SrcB),
		.alucontrol(ALUControl),
		.result(ALUResult),
		.zero(zero)
	);
	
	Flopr #(32) aluout(clk, reset, ALUResult, ALUOut);
	
	Mux3 #(32) aluresult(ALUOut, Data, ALUResult, ResultSrc, Result);


endmodule