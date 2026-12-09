# Semiconductor Silicon Wafer Defect Detection Using FPGA

An FPGA-oriented image-processing prototype that currently implements a small streaming grayscale threshold primitive and a per-frame candidate counter, with a matching Python reference and a self-checking SystemVerilog testbench.

> **Honest implementation status:** The repository contains synthesizable RTL primitives, a Python reference implementation, unit tests and an RTL simulation testbench. The current RTL flags pixels darker than a configurable threshold. It is **not** a trained wafer-defect classifier and does not establish that dark pixels correspond to real semiconductor defects. No wafer dataset, trained model, PYNQ overlay, AXI interface, synthesis report, timing report or hardware test result is included yet.

## 1. Current scope

The first implementation milestone is deliberately small: verify the pixel streaming and counting behavior before choosing a dataset-specific defect algorithm.

Implemented:
- 8-bit grayscale pixel threshold comparator.
- Validity signal for each streamed pixel.
- Candidate pixel flag when pixel intensity is below the configured threshold.
- 32-bit per-frame candidate counter.
- Frame-start counter reset.
- Python reference implementation with matching threshold behavior.
- SystemVerilog testbench for threshold boundary cases and counter reset.
- GitHub Actions workflow for Python tests and Icarus Verilog simulation.

## 2. RTL architecture

```text
8-bit grayscale pixel stream
           |
           v
   pixel_threshold_detector
           |
     dark pixel candidate
           |
           v
      wafer_defect_core
           |
           +--> defect_valid
           +--> defect_pixel
           +--> frame_defect_count
```

The detector uses a simple comparison:

```text
candidate = pixel_valid AND (pixel_data < dark_threshold)
```

The threshold is an input so it can be changed by a future register/control interface. The current RTL does not perform image normalization, neighborhood filtering, connected-component analysis, defect localization or defect-class classification.

## 3. Repository structure

```text
FPGA-Wafer-Defect-Detection/
├── rtl/
│   ├── pixel_threshold_detector.sv
│   └── wafer_defect_core.sv
├── simulation/
│   └── tb_wafer_defect_core.sv
├── software_reference/
│   └── threshold_reference.py
├── tests/
│   └── test_threshold_reference.py
├── docs/
├── Makefile
└── README.md
```

## 4. Run the verification

### Python reference tests

Requires Python 3.10 or later:

```bash
python -m unittest discover -s tests -v
```

### RTL simulation

Install Icarus Verilog, then run:

```bash
make rtl-test
```

The testbench checks pixels below, equal to and above the threshold, verifies the candidate count, and checks that `frame_start` resets the counter.

### Run both

```bash
make test
```

GitHub Actions runs the Python tests and RTL simulation on pushes and pull requests. Check the Actions tab for the actual run result.

## 5. Target platform and PYNQ-Z7 integration

The intended direction is to evaluate this core on a PYNQ-Z7 / Zynq platform. The repository does not yet contain a board-specific block design or PYNQ overlay.

Before hardware deployment, the design still needs:
1. A defined image source and pixel format.
2. A documented clock and reset strategy.
3. A control/data interface, such as an AXI4-Lite control wrapper and an appropriate streaming or DMA path.
4. Buffering and frame-boundary handling.
5. Vivado synthesis/implementation and timing closure.
6. A PYNQ Python driver or overlay integration.
7. Comparison against a software reference on the same input frames.

## 6. Why this is not yet a wafer defect classifier

A fixed grayscale threshold can flag dark regions caused by illumination, image exposure, wafer pattern, contamination, scratches or background artifacts. It cannot distinguish these causes by itself. Real wafer defect detection needs a defined dataset, defect taxonomy, image acquisition conditions, annotation protocol and evaluation split.

No accuracy, defect recall, throughput, latency, LUT/FF/BRAM/DSP utilization or speedup numbers are claimed.

## 7. Next engineering milestones

1. Select a permission-cleared wafer map/image dataset and record its license.
2. Define the task: classification, segmentation, localization or anomaly detection.
3. Build a Python image-processing baseline and dataset inspection report.
4. Decide how image intensity will be normalized and how candidate regions will be filtered.
5. Extend the RTL with line buffers or window logic only after the software algorithm is justified.
6. Add simulation vectors derived from representative images.
7. Integrate with PYNQ-Z7 and publish synthesis, timing, resource and end-to-end performance results.

## Author

**Vivek Deshmukh** · Electronics and Telecommunication Engineering
