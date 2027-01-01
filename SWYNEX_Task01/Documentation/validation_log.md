# SWYNEX VLSI Design Internship
## Task 01 – Validation Log

### 1. Validation Objective

To verify that the digital controller produces the expected output for different combinations of reset, enable, input_a and input_b.

### 2. Test Results

| Case ID | Reset | Enable | Input A | Input B | Expected | Observed | Status |
|---|---:|---:|---:|---:|---:|---:|---|
| TC01 | 0 | 1 | 1 | 1 | 1 | 1 | PASS |
| TC02 | 1 | 1 | 1 | 1 | 0 | 0 | PASS |
| TC03 | 0 | 0 | 1 | 1 | 0 | 0 | PASS |

### 3. Test Case Explanation

**TC01 – Normal operation**

All required conditions are satisfied. The output should become HIGH.

**TC02 – Reset condition**

Reset is HIGH. The output should remain LOW regardless of the other inputs.

**TC03 – Disabled condition**

Enable is LOW. The output should remain LOW.

### 4. Simulation Evidence

Simulation tool: Icarus Verilog

Waveform viewer: GTKWave

Waveform file: controller_wave.vcd

The waveform shows the output becoming HIGH only when all required conditions are satisfied.

The testbench error counter displayed zero errors.
### TC04 – Missing Input Validation

- Input: `input_a` is empty.
- Expected result: Record should be rejected.
- Observed result: `REJECTED | Missing input: input_a`
- Status: PASS.

### TC05 – Constraint Violation Validation

- Input: `enable = 2`.
- Constraint: Binary inputs must contain only 0 or 1.
- Expected result: Record should be rejected.
- Observed result: `REJECTED | Invalid binary value in enable`
- Status: PASS.

### Conclusion

Both additional validation cases passed. The Python input-validation script successfully identified missing input and an invalid binary value. These checks validate the input-data handling process separately from the Verilog logic simulation.
