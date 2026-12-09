# Verification status

## Automated checks

The repository includes:
- Python unit tests for the reference threshold function.
- A self-checking SystemVerilog testbench.
- GitHub Actions workflow to run both test suites.

Use the GitHub Actions tab to inspect the latest run. Do not report a passing status unless the run conclusion is successful.

## What the tests establish

The testbench verifies the RTL's specified digital behavior for a small set of input vectors:
- Pixel below threshold is flagged.
- Pixel equal to threshold is not flagged.
- Pixel above threshold is not flagged.
- Candidate counter increments for flagged pixels.
- Frame-start signal clears the counter.

The Python tests check equivalent threshold behavior and input-range validation.

## What the tests do not establish

- Correct classification of real wafer defects.
- Correct behavior for all possible image streams or timing conditions.
- FPGA synthesis, timing closure or resource use.
- PYNQ-Z7 block design integration.
- Camera or industrial image sensor acquisition.
- Semiconductor manufacturing suitability.

Add representative image-derived test vectors and hardware measurements before making those claims.
