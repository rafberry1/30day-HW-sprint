module mux2to1 (a,b,sel, y);
	input a,b,sel;
	output reg y;
always @ (a or b or sel) begin
	if (sel == 0) begin 
		y = a;
	end else begin
		y = b;
	end
end
endmodule
