# Swynex Technologies — VLSI Design Internship | Task 01: Specify Logic

## Objective
Derive the digital controller output logic from the supplied fictional practice dataset, prepare the truth table, document reset/clock assumptions, and provide validation evidence.

## Source files
The three supplied CSV files are preserved unchanged in `inputs/`:
- `practice-data.csv` — 16 input/output records.
- `data-dictionary.csv` — field descriptions.
- `validation-template.csv` — supplied validation template.

The dataset is fictional practice material. No production or personal data is used.

## Logic derived from the data
Only record T08 has `expected_output = 1`:

- `reset = 0`
- `enable = 1`
- `input_a = 1`
- `input_b = 1`

All other 15 records have output 0. The resulting Boolean expression is:

```text
output_y = (~reset) & enable & input_a & input_b
Y = R' · E · A · B
```

`truth_table.csv` lists all 16 supplied records, the derived output, and the row-wise comparison.

## Interface assumptions and limitations
1. The dataset is consistent with an active-high reset: output is 0 for every row where `reset = 1`. The source dictionary does not explicitly define reset polarity, so this is a data-based interpretation.
2. Reset therefore forces the output low, independent of the other inputs.
3. The supplied interface and dataset contain no clock signal, state, or timing requirements. The implementation is consequently combinational and clockless. No synchronous/asynchronous reset timing or clock edge is inferred. A sequential controller would require a separate clock/state specification from the task owner.
4. Inputs are expected to be binary (`0` or `1`). The Python validation reference model rejects missing and non-binary values.

## RTL implementation
- `rtl/digital_controller.v` — combinational Verilog module.
- `rtl/tb_digital_controller.v` — testbench that applies all 16 combinations and compares the output against the Boolean rule.

The RTL was run in EDA Playground using Icarus Verilog 12.0. The supplied evidence includes the EPWave waveform and the EDA Playground console view. The waveform shows the complete 16-vector sweep and the single asserted output at vector 7 (T08). The console screenshot is a captured viewport; it shows the VCD creation message and the beginning of the printed vector table, not the entire console listing.

## Additional input validation
Run from the project root:

```bash
python validation/validate_logic.py
```

The reference-model validation covers:
- V01 — normal binary input: expected output 1, observed output 1.
- V02 — missing `input_b`: rejected.
- V03 — `input_a = 2`: rejected because the input is not binary.

Results are recorded in `validation/validation_results.csv`. This Python validation is separate from the RTL simulation evidence.

## Folder guide
- `inputs/` — original supplied CSV files.
- `rtl/` — Verilog design and testbench.
- `validation/` — Python reference model and validation results.
- `evidence/` — run log and screenshots from EDA Playground/EPWave.
- `truth_table.csv` — derived 16-row truth table.
- `Task01_Specify_Logic_Report.pdf` — task report.

## Reproduction
1. Open EDA Playground and select Verilog with Icarus Verilog.
2. Place `rtl/digital_controller.v` in the design editor and `rtl/tb_digital_controller.v` in the testbench editor.
3. Run the simulation. The testbench writes `dump.vcd` for EPWave and iterates all 16 input combinations.
4. Run the Python reference-model checks using the command above.

## Submission note
The truth table, RTL source, testbench, validation files, report, and available simulation screenshots are included. Review the clockless/combinational assumption with the task owner if the intended controller was expected to be sequential.
