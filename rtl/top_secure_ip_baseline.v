// Auto-generated educational placeholder RTL. See design/microarch_spec.yaml and docs/steps/STEP_03.
// TODO: Replace behavioral stubs with production RTL after reviews.
`include "config.sv"
module top_secure_ip_baseline (input logic clk, input logic rst_n);
    // Instantiate baseline components
    logic start;
    logic [31:0] dout;
    logic done;
    crypto_accel u_crypto(.clk(clk), .rst_n(rst_n), .start(start), .din(32'hDEADBEEF), .dout(dout), .done(done));
endmodule
