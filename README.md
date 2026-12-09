# Semiconductor Silicon Wafer Defect Detection Using FPGA

A project concept focused on exploring hardware-accelerated inspection of semiconductor wafer images using an FPGA-based processing pipeline.

> **Project status: Concept / documentation stage.** This repository does not yet contain HDL source, a PYNQ/FPGA overlay, a verified image dataset, trained model, synthesis report, timing report, or measured detection results. The architecture and workflow below are proposed development steps, not completed implementation claims.

## 1. Problem statement

Wafer inspection images may contain visual patterns associated with scratches, particles, contamination, pattern irregularities or other process-related defects. Manual inspection and software-based image processing can be time-consuming for large image volumes. FPGA hardware offers parallel processing and predictable pipeline execution, but the design must be evaluated for accuracy, resource use and throughput.

## 2. Project objectives

- Identify a suitable public or permission-cleared wafer-map/image dataset.
- Define defect classes and a consistent annotation format.
- Establish a software baseline for image pre-processing and classification.
- Design a hardware-friendly processing pipeline.
- Map selected operations to FPGA logic or a programmable SoC platform.
- Compare hardware results with the software reference implementation.

## 3. Proposed system flow

```text
Wafer image / wafer map
          |
          v
Input validation and pre-processing
          |
          v
Feature extraction / candidate-region generation
          |
          v
FPGA processing pipeline
          |
          v
Defect class / anomaly indication
          |
          v
Result visualization and performance report
```

The actual algorithm must be selected after inspecting the dataset. Possible approaches to evaluate include classical image processing, feature-based classification, compact CNN inference or anomaly detection. No particular model is claimed to be implemented yet.

## 4. Proposed development stages

### Stage A — Dataset and problem definition

- Record dataset source, license, image dimensions and class distribution.
- Inspect class imbalance, image quality and annotation reliability.
- Split data into training, validation and test sets without leakage.
- Define whether the task is classification, segmentation, localization or anomaly detection.

### Stage B — Software reference

- Build a reproducible Python baseline.
- Document resizing, normalization and augmentation.
- Record per-class precision, recall, F1-score and confusion matrix.
- Freeze a test set for fair hardware comparison.

### Stage C — FPGA architecture

Candidate hardware blocks may include:

- Image input and buffering.
- Pixel normalization and window generation.
- Parallel convolution or feature extraction.
- Activation / threshold operations.
- Pooling or reduction.
- Classification output and result interface.

These blocks are options for architectural exploration. The final design depends on the selected model, FPGA family, available memory and toolchain.

### Stage D — Hardware validation

- Verify fixed-point or quantized arithmetic against the software reference.
- Run simulation and compare intermediate outputs.
- Synthesize and implement the design.
- Record LUT, FF, BRAM, DSP utilization, clock frequency and timing slack.
- Measure latency and throughput using a documented test setup.

## 5. Candidate platform and tools

The exact FPGA board and tool versions are not yet recorded in this repository. If a PYNQ-Z2 / Zynq platform is selected, document the board revision, Vivado version, PYNQ image and Python environment before implementation. Do not assume compatibility across tool versions.

Potential tools to evaluate:

- Python and a numerical/image-processing library for the reference model.
- Verilog or VHDL for custom hardware blocks.
- Vivado for synthesis and implementation on supported Xilinx devices.
- PYNQ only if the selected board and runtime support the required overlay workflow.

## 6. Evaluation metrics

| Category | Metrics |
|---|---|
| Detection quality | Accuracy, precision, recall, F1-score; IoU if segmentation is used |
| Hardware cost | LUT, FF, BRAM, DSP utilization |
| Timing | Clock frequency, critical path, timing slack |
| Performance | End-to-end latency and images/second |
| Numerical agreement | Difference between software and FPGA outputs |

No accuracy, speedup or resource-utilization numbers are claimed until measured on the target hardware.

## 7. Proposed repository structure

```text
FPGA-Wafer-Defect-Detection/
├── README.md
├── docs/
│   ├── dataset.md
│   ├── algorithm.md
│   ├── architecture.md
│   └── implementation-notes.md
├── dataset/
│   └── README.md
├── software_reference/
├── rtl/
├── constraints/
├── simulation/
├── notebooks/
├── reports/
└── results/
```

## 8. Risks and engineering considerations

- Dataset labels may not represent real production defect distributions.
- Train/test leakage can inflate reported performance.
- Quantization and fixed-point arithmetic can reduce model accuracy.
- FPGA memory bandwidth may become the bottleneck.
- A successful simulation does not prove timing closure or board-level operation.
- Defect detection must be validated by domain experts before any manufacturing use.

## 9. Immediate next steps

1. Select and cite a dataset with clear usage rights.
2. Define the defect classes and task type.
3. Train or implement a software baseline.
4. Select the exact FPGA board and toolchain.
5. Choose a hardware-friendly algorithm and document numeric precision.
6. Build RTL modules incrementally with testbenches.
7. Publish synthesis, timing and accuracy results with reproducible commands.

## Author

**Vivek Deshmukh** · Electronics and Telecommunication Engineering
