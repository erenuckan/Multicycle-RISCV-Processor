module Controller (
		input logic clk,
		input logic reset,
		input logic [6:0] op,
		input logic [2:0] funct3,
		input logic funct7b5,
		input logic zero,
		
		output logic PCWrite,
		output logic AdrSrc,
		output logic IRWrite,
		output logic [1:0] ResultSrc,
		output logic [2:0] ALUControl,
		output logic [1:0] ALUSrcA,
		output logic [1:0] ALUSrcB,
		output logic [1:0] ImmSrc,
		output logic RegWrite,
		output logic MemWrite

);

	logic [1:0] ALUOp_signal;
	logic branch_signal;
	logic PCUpdate_signal;
	
	mainfsm main(
		.clk(clk),
		.reset(reset),
		.op(op),
		.ALUSrcA(ALUSrcA),
		.ALUSrcB(ALUSrcB),
		.ALUOp(ALUOp_signal),
		.ResultSrc(ResultSrc),
		.AdrSrc(AdrSrc),
		.IrWrite(IRWrite),
		.RegWrite(RegWrite),
		.Memwrite(MemWrite),
		.branch(branch_signal),
		.PCUpdate(PCUpdate_signal)
	);

	aludec alu(
		.opb5(op[5]),
		.funct3(funct3),
		.funct7b5(funct7b5),
		.ALUOp(ALUOp_signal),
		.ALUControl(ALUControl)
	);

	instrdec instr(
		.op(op),
		.ImmSrc(ImmSrc)
	);
	
	assign PCWrite = (zero & branch_signal) | PCUpdate_signal;

endmodule