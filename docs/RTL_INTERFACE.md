# RTL interface notes

## pixel_threshold_detector

| Port | Direction | Width | Meaning |
|---|---|---:|---|
| pixel_valid | input | 1 | High when pixel_data contains a valid pixel |
| pixel_data | input | 8 | Unsigned grayscale intensity |
| dark_threshold | input | 8 | Candidate threshold |
| candidate_valid | output | 1 | Mirrors pixel_valid |
| dark_pixel_candidate | output | 1 | High when a valid pixel is below dark_threshold |

The comparator is combinational. There is no internal pipeline register or back-pressure interface.

## wafer_defect_core

| Port | Direction | Width | Meaning |
|---|---|---:|---|
| clk | input | 1 | Clock |
| rst_n | input | 1 | Active-low asynchronous reset |
| frame_start | input | 1 | Synchronous clear of the per-frame counter |
| pixel_valid | input | 1 | Valid pixel strobe |
| pixel_data | input | 8 | Grayscale pixel |
| dark_threshold | input | 8 | Dark-pixel threshold |
| defect_valid | output | 1 | Mirrors pixel_valid |
| defect_pixel | output | 1 | Candidate flag |
| frame_defect_count | output | 32 | Running candidate count for current frame |

The counter increments on a rising clock edge when defect_pixel is high. frame_start has priority over pixel counting and clears the counter. The upstream source must assert frame_start before the first valid pixel of each frame.

## Integration cautions

- The RTL assumes unsigned 8-bit grayscale pixels.
- It does not know image width or height.
- It does not validate that a full frame contains the expected number of pixels.
- It does not suppress adjacent candidate pixels or group them into regions.
- There is no AXI interface, DMA, line buffer or PYNQ driver in this revision.
- The threshold must be selected from the actual dataset and validated against labeled examples.
