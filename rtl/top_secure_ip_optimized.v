// Auto-generated educational placeholder RTL. See design/microarch_spec.yaml and docs/steps/STEP_03.
// TODO: Replace behavioral stubs with production RTL after reviews.
`include "config.sv"
module top_secure_ip_optimized (input logic clk, input logic rst_n);
    // Optimized variant with extra pipeline register hooks (educational)
    logic start;
    logic [31:0] dout;
    logic done;
    // Additional pipeline reg for optimization experiments
    logic [31:0] p_reg;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) p_reg <= 32'h0;
        else p_reg <= 32'hDEADBEEF;
    end
    crypto_accel u_crypto(.clk(clk), .rst_n(rst_n), .start(start), .din(p_reg), .dout(dout), .done(done));
endmodule
