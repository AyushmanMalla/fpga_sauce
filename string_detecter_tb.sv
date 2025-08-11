`timescale 1ns/1ps

module tb_begin_detector();
//Declare all the connections to the ports of the pattern_detector module

    reg [7:0] data_in;
    reg clk;
    reg rst;
    wire detected;

    begin_detector dut (
        .data_in(data_in),
        .clk(clk),
        .rst(rst),
        .detected(detected)
    );

    //clock generation block
    initial begin 
        clk = 1'b0;
        forever #5 clk = ~clk; //10ns period
    end

    //test stimulus block
    initial begin 
        rst = 1'b1;
        data_in = 8'd0;
        #20 //hold reset for a few clock cycles

        //release rst
        rst = 1'b0;

        // Start sending in data 
        #5 data_in = 8'd56; //start sending data from posedge of clk State S0 to S1
        #10 data_in = 8'd61; // State S1 to S2
        #10 data_in = 8'd70; // State S2 to S3
        #10 data_in = 8'd73; // State S3 to S4
        #10 data_in = 8'd88; // State S4 to S5
        #10 data_in = 8'd46; // State S5 to S6
        #10 data_in = 8'd52; // State S6 to S7
        #10 data_in = 8'd46; // State S7 to S8
        #10 data_in = 8'd50; // State S8 to S9
        #10 data_in = 8'd92; // State S9 to S10
        #10 data_in = 8'd120; // State S10 to S11
        #10 data_in = 8'd48; // State S11 to S12
        #10 data_in = 8'd49; // State S12 to S13

        #10
        $finish;
    end

initial begin
        $dumpfile("begin_detector.vcd");
        $dumpvars(0, tb_begin_detector);
        $monitor("Time=%0t, clk=%b, rst=%b, data_in=%h, detected=%b, current_state=%b", 
            $time, clk, rst, data_in, detected, dut.current_state);
    end
endmodule
