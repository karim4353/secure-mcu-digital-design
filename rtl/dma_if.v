// Auto-generated educational placeholder RTL. See design/microarch_spec.yaml and docs/steps/STEP_03.
// TODO: Replace behavioral stubs with production RTL after reviews.
module dma_if (
    input logic clk, input logic rst_n,
    input logic start,
    input logic [31:0] src_addr, output logic [31:0] dst_data,
    output logic done
);
    // Simple DMA behavior: on start, return reversed src_addr as data
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin done <= 1'b0; dst_data <= 32'h0; end
        else if (start) begin dst_data <= {src_addr[7:0], src_addr[15:8], src_addr[23:16], src_addr[31:24]}; done <= 1'b1; end
        else done <= 1'b0;
    end
endmodule
