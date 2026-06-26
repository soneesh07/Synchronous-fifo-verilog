`timescale 1ns/1ns

module synchronous_fifo_tb;

parameter DATA_WIDTH = 8;
parameter DEPTH = 16;

reg clk;
reg reset;
reg wr_en;
reg rd_en;
reg [DATA_WIDTH-1:0] data_in;

wire [DATA_WIDTH-1:0] data_out;
wire full;
wire empty;

integer i;

// DUT
synchronous_fifo #(
    .DATA_WIDTH(DATA_WIDTH),
    .DEPTH(DEPTH)
) uut (
    .clk(clk),
    .reset(reset),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

// Clock
always #5 clk = ~clk;

// Write Task
task write_data;
    input [7:0] data;
    begin
        data_in = data;
        wr_en = 1;
        rd_en = 0;

        @(posedge clk);

        wr_en = 0;
        data_in = 0;
    end
endtask

// Read Task
task read_data;
    begin
        wr_en = 0;
        rd_en = 1;

        @(posedge clk);

        rd_en = 0;
    end
endtask

initial begin

    clk = 0;
    reset = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    // Reset
    #20;
    reset = 0;

    @(posedge clk);

    // Single Write
    $display("TEST 1 : Single Write");
    write_data(8'hA5);

    // Single Read
    $display("TEST 2 : Single Read");
    read_data();

    // Fill FIFO
    $display("TEST 3 : Fill FIFO");
    for(i = 0; i < DEPTH; i = i + 1)
        write_data(i);

    @(posedge clk);

    if(full)
        $display("PASS : FIFO FULL asserted");
    else
        $display("FAIL : FIFO FULL not asserted");

    // Overflow
    $display("TEST 4 : Overflow");
    write_data(8'hFF);

    if(full)
        $display("PASS : Overflow ignored");
    else
        $display("FAIL : Overflow handling incorrect");

    // Empty FIFO
    $display("TEST 5 : Empty FIFO");
    for(i=0;i<DEPTH;i=i+1)
        read_data();

    #1;

    if(empty)
        $display("PASS : FIFO EMPTY asserted");
    else
        $display("FAIL : FIFO EMPTY not asserted");

    // Underflow
    $display("TEST 6 : Underflow");
    read_data();

    if(empty)
        $display("PASS : Underflow ignored");
    else
        $display("FAIL : Underflow handling incorrect");

    // Simultaneous Read and Write
    $display("TEST 7 : Simultaneous Read and Write");

    write_data(8'h11);
    write_data(8'h22);

    data_in = 8'h33;
    wr_en = 1;
    rd_en = 1;

    @(posedge clk);

    wr_en = 0;
    rd_en = 0;

    if(uut.count == 2)
        $display("PASS : Simultaneous Read/Write");
    else
        $display("FAIL : Count incorrect");

    $display("Simulation Completed");

    #20;
    $finish;

end

always @(posedge clk) begin
    #1;
    $display(
        "t=%0t wr=%b rd=%b din=%h dout=%h wr_ptr=%0d rd_ptr=%0d count=%0d full=%b empty=%b",
        $time,
        wr_en,
        rd_en,
        data_in,
        data_out,
        uut.wr_ptr,
        uut.rd_ptr,
        uut.count,
        full,
        empty
    );
end

initial begin
    $dumpfile("fifo.vcd");
    $dumpvars(0, synchronous_fifo_tb);
end

endmodule