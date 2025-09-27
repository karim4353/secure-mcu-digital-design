// Auto-generated educational placeholder RTL. See design/microarch_spec.yaml and docs/steps/STEP_03.
// TODO: Replace behavioral stubs with production RTL after reviews.
module clk_gate (input logic clk_in, input logic enable, output logic clk_out);
    // Educational clock gating hook - do not use as production clock gating
    assign clk_out = enable ? clk_in : 1'b0;
endmodule
