module counter4bit (
    input            clk,
    input            reset,   // synchronous, active-high
    output reg [3:0] q
);

    always @(posedge clk) begin
        if (reset) begin 
            q <= 4'd0;
        end else begin
            q <= q + 4'd1;    // wraps from 15 back to 0
		  end
	end 
endmodule
