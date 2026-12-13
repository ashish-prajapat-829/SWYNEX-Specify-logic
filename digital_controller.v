// Swynex VLSI Internship - Task 01: Specify Logic
// Derived from the supplied 16-row practice-data.csv.
// Active-high reset has priority. Output is combinational.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire output_y
);
    assign output_y = (~reset) & enable & input_a & input_b;
endmodule
