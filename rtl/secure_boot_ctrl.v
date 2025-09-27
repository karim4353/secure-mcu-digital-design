// Auto-generated educational placeholder RTL. See design/microarch_spec.yaml and docs/steps/STEP_03.
// TODO: Replace behavioral stubs with production RTL after reviews.
module secure_boot_ctrl (
    input logic clk, input logic rst_n,
    input logic lock_cmd, input logic unlock_cmd,
    output logic locked
);
    // Small stateful lock for registers - educational only
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) locked <= 1'b1;
        else if (unlock_cmd) locked <= 1'b0;
        else if (lock_cmd) locked <= 1'b1;
    end
endmodule
