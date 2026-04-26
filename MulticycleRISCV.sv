module MulticycleRISCV(
		input logic clk,
		input logic reset,
		input logic [31:0] ReadData,
		
		output logic [31:0] WriteData,
		output logic [31:0] Adr,
		output logic MemWrite

);
	
	logic [31:0] Instr;
	logic Zero;
	logic PCWrite;
	logic AdrSrc;
	logic IRWrite;
	logic [1:0] ResultSrc;
	logic [2:0] ALUControl;
	logic [1:0] ALUSrcA;
	logic [1:0] ALUSrcB;
	logic [1:0] ImmSrc;
	logic RegWrite;
	
	Controller control(
		.clk(clk),
		.reset(reset),
		.op(Instr[6:0]),
		.funct3(Instr[14:12]),
		.funct7b5(Instr[30]),
		.zero(Zero),
		.PCWrite(PCWrite),
		.AdrSrc(AdrSrc),
		.IRWrite(IRWrite),
		.ResultSrc(ResultSrc),
		.ALUControl(ALUControl),
		.ALUSrcA(ALUSrcA),
		.ALUSrcB(ALUSrcB),
		.ImmSrc(ImmSrc),
		.RegWrite(RegWrite),
		.MemWrite(MemWrite)
	);
	
	Datapath path(
		.clk(clk),
		.reset(reset),
		.ReadData(ReadData),
		.PCWrite(PCWrite),
		.AdrSrc(AdrSrc),
		.IRWrite(IRWrite),
		.ResultSrc(ResultSrc),
		.ALUControl(ALUControl),
		.ALUSrcA(ALUSrcA),
		.ALUSrcB(ALUSrcB),
		.ImmSrc(ImmSrc),
		.RegWrite(RegWrite),
		.op(Instr[6:0]),
		.funct3(Instr[14:12]),
		.funct7b5(Instr[30]),
		.zero(Zero),
		.Adr(Adr),
		.WriteData(WriteData)
	);

endmodule