module divide_by_evens_clock (
    input  wire       clk,
    input  wire       resetn,
    output reg        div2,
    output reg        div4,
    output reg        div6
);
    reg       cnt4;
    reg [1:0] cnt6;

    always @(posedge clk) begin
        if (!resetn) begin
            div2 <= 1'b0;
            div4 <= 1'b0;
            div6 <= 1'b0;
            cnt4 <= 1'b0;
            cnt6 <= 2'd0;
        end else begin
            // div2 toggles every cycle (period = 2)
            div2 <= ~div2;

            // div4 toggles every 2 cycles (period = 4)
            if (cnt4 == 1'b0) begin
                div4 <= ~div4;
                cnt4 <= 1'b1;
            end else begin
                cnt4 <= 1'b0;
            end

            // div6 toggles every 3 cycles (period = 6)
            if (cnt6 == 2'd2) begin
                div6 <= ~div6;
                cnt6 <= 2'd0;
            end else if (cnt6 == 2'd0) begin
                div6 <= ~div6;
                cnt6 <= cnt6 + 2'd1;
            end else begin
                cnt6 <= cnt6 + 2'd1;
            end
        end
    end
endmodule
