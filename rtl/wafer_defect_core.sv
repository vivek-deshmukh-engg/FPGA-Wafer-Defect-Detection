// Minimal streaming wafer-image candidate counter.
// frame_start clears the count before a new frame is processed.
module wafer_defect_core (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        frame_start,
    input  logic        pixel_valid,
    input  logic [7:0]  pixel_data,
    input  logic [7:0]  dark_threshold,
    output logic        defect_valid,
    output logic        defect_pixel,
    output logic [31:0] frame_defect_count
);
    pixel_threshold_detector #(.PIXEL_WIDTH(8)) detector (
        .pixel_valid(pixel_valid),
        .pixel_data(pixel_data),
        .dark_threshold(dark_threshold),
        .candidate_valid(defect_valid),
        .dark_pixel_candidate(defect_pixel)
    );

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            frame_defect_count <= 32'd0;
        end else if (frame_start) begin
            frame_defect_count <= 32'd0;
        end else if (defect_pixel) begin
            frame_defect_count <= frame_defect_count + 1'b1;
        end
    end
endmodule
