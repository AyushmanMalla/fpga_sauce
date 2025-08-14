module tb_fsmPattern;
    logic [7:0] data_in;
    logic clk, rst_n;
    logic y;

    // DUT
    fsmPattern dut (.data_in(data_in), .clk(clk), .rst_n(rst_n), .y(y));

    // Clock gen
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Stimulus
    initial begin
        rst_n   = 1;
        data_in = 8'd0;
        #2 rst_n = 0; // release reset before first rising edge

    @(posedge clk) data_in = 8'd56; 
    @(posedge clk) data_in = 8'd61;
    @(posedge clk) data_in = 8'd70;
    @(posedge clk) data_in = 8'd73;
    @(posedge clk) data_in = 8'd88;
    @(posedge clk) data_in = 8'd46;
    @(posedge clk) data_in = 8'd52;
    @(posedge clk) data_in = 8'd46;
    @(posedge clk) data_in = 8'd50;
    @(posedge clk) data_in = 8'd92;
    @(posedge clk) data_in = 8'd120;
    @(posedge clk) data_in = 8'd48;
    @(posedge clk) data_in = 8'd49;

        repeat(3) @(posedge clk);
        $finish;
    end

    // Monitor
    initial begin
      $dumpfile("begin_detector.vcd");
      $dumpvars(0, tb_fsmPattern);
        $monitor("Time=%0t | data_in=%0d | curr=%b | next=%b | y=%b",
                 $time, data_in, dut.current_state, dut.next_state, y);
    end
endmodule