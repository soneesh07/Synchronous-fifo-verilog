module synchronous_fifo #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 16,
    parameter ADDR_WIDTH = $clog2(DEPTH)
)(
    input clk,
    input reset,

    input wr_en,
    input rd_en,

    input [DATA_WIDTH-1:0] data_in,

    output reg [DATA_WIDTH-1:0] data_out,
    output wire full,
    output wire empty
);
// Memory array
reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];
//Write pointer
reg [ADDR_WIDTH-1:0] wr_ptr;
//read pointer
reg [ADDR_WIDTH-1:0] rd_ptr;
//Count = Number of elements currently stored
reg [ADDR_WIDTH:0] count;
wire write,read;
// Valid write/read operations
// Note: This FIFO blocks writes when full and reads when empty.
// Simultaneous read/write is supported only when both operations are valid.
assign write = wr_en && !full;
assign read  = rd_en && !empty;
always @(posedge clk or posedge reset) begin
    if(reset) begin

        wr_ptr   <= 0;
        rd_ptr   <= 0;
        count    <= 0;
        data_out <= {DATA_WIDTH{1'b0}};

    end
    else begin
        if (write) begin
            mem[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + 1;
        end
        if (read) begin
            data_out<=mem[rd_ptr] ;
            rd_ptr<=rd_ptr +1;
        end
        if (write && !(read))
            count <= count + 1;

        else if (read && !(write))
            count <= count - 1;
        
    end
end
assign full = (count >= DEPTH);
assign empty = (count == 0);
endmodule