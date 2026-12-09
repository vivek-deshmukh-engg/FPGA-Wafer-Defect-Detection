`timescale 1ns/1ps

module tb_wafer_defect_core;
    logic clk = 0;
    logic rst_n = 0;
    logic frame_start = 0;
    logic pixel_valid = 0;
    logic [7:0] pixel_data = 0;
    logic [7:0] dark_threshold = 8'd100;
    logic defect_valid;
    logic defect_pixel;
    logic [31:0] frame_defect_count;

    always #5 clk = ~clk;

    wafer_defect_core dut (
        .clk(clk),
        .rst_n(rst_n),
        .frame_start(frame_start),
        .pixel_valid(pixel_valid),
        .pixel_data(pixel_data),
        .dark_threshold(dark_threshold),
        .defect_valid(defect_valid),
        .defect_pixel(defect_pixel),
        .frame_defect_count(frame_defect_count)
    );

    task automatic send_pixel(input logic [7:0] value, input logic expected_flag);
        begin
            @(negedge clk);
            pixel_valid = 1;
            pixel_data = value;
            #1;
            if (defect_valid !== 1'b1 || defect_pixel !== expected_flag) begin
                $display("FAIL pixel=%0d expected=%0d got=%0d", value, expected_flag, defect_pixel);
                $fatal(1);
            end
            @(posedge clk);
            #1;
            pixel_valid = 0;
        end
    endtask

    initial begin
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1;
        frame_start = 1;
        @(posedge clk);
        #1;
        if (frame_defect_count !== 0) $fatal(1, "frame_start did not clear count");
        @(negedge clk);
        frame_start = 0;

        send_pixel(8'd150, 1'b0);
        send_pixel(8'd50,  1'b1);
        send_pixel(8'd99,  1'b1);
        send_pixel(8'd100, 1'b0);
        send_pixel(8'd200, 1'b0);

        if (frame_defect_count !== 2) begin
            $display("FAIL expected count=2 got=%0d", frame_defect_count);
            $fatal(1);
        end

        @(negedge clk);
        frame_start = 1;
        @(posedge clk);
        #1;
        if (frame_defect_count !== 0) $fatal(1, "new frame count was not reset");

        $display("PASS: threshold flags and frame counter verified");
        $finish;
    end
endmodule
