module top(
		input logic clk,
		input logic reset,
		
		output logic [31:0] WriteData,
		output logic [31:0] DataAdr,
		output logic MemWrite

);

	logic [31:0] ReadData;

	MulticycleRISCV riscv(
		.clk(clk),
		.reset(reset),
		.ReadData(ReadData),
		.WriteData(WriteData),
		.Adr(DataAdr),
		.MemWrite(MemWrite)
	);

	InstrDataMem mem(
		.clk(clk),
		.WE(MemWrite),
		.A(DataAdr),
		.WD(WriteData),
		.RD(ReadData)
	);
	
endmodule