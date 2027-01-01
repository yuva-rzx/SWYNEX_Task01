# SWYNEX VLSI Design Internship
## Task 01: Specify Logic

### 1. Project Overview
This project implements a simulated digital controller using Verilog HDL.

The objective is to define the controller's logic behaviour, develop a Verilog module and verify its functionality using simulation.

### 2. Inputs and Output

| Signal | Description |
|---|---|
| reset | Reset input |
| enable | Controller enable |
| input_a | First data input |
| input_b | Second data input |
| result | Controller output |

### 3. Boolean Logic

The implemented logic equation is:

Y = (~reset) & enable & input_a & input_b

The output becomes HIGH only when:
- Reset is LOW.
- Enable is HIGH.
- Input A is HIGH.
- Input B is HIGH.

Otherwise, the output remains LOW.

### 4. Design Assumptions

- Reset is assumed to be active HIGH.
- The design is implemented as combinational logic.
- No clock input is included in the current implementation.
- These assumptions are based on the interpreted practice-data behaviour and should be confirmed with the internship mentor.

### 5. Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- Windows 11

### 6. Simulation and Verification

The design was compiled and simulated using Icarus Verilog.

A testbench was developed to verify all 16 possible binary input combinations.

GTKWave was used to inspect the input and output waveforms.

### 7. Validation Results

| Test condition | Expected result |
|---|---|
| Reset LOW, Enable HIGH, A HIGH, B HIGH | HIGH |
| Reset HIGH, Enable HIGH, A HIGH, B HIGH | LOW |
| Reset LOW, Enable LOW, A HIGH, B HIGH | LOW |

The simulation completed with zero reported errors.

### 8. Limitations

- The current implementation does not include clocked operation.
- Missing-input and unknown-value behaviour requires additional validation.
- The reset and timing assumptions require mentor confirmation.

### 9. Conclusion

The digital controller was implemented using Verilog HDL and successfully simulated using Icarus Verilog.

The GTKWave waveform confirms the expected output behaviour for the tested binary input combinations.