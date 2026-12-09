// Streaming 8-bit grayscale threshold primitive.
// This detects dark-pixel candidates only; it is not a wafer defect classifier.
module pixel_threshold_detector #(
    parameter int PIXEL_WIDTH = 8
) (
    input  logic                  pixel_valid,
    input  logic [PIXEL_WIDTH-1:0] pixel_data,
    input  logic [PIXEL_WIDTH-1:0] dark_threshold,
    output logic                  candidate_valid,
    output logic                  dark_pixel_candidate
);
    always_comb begin
        candidate_valid = pixel_valid;
        dark_pixel_candidate = pixel_valid && (pixel_data < dark_threshold);
    end
endmodule
