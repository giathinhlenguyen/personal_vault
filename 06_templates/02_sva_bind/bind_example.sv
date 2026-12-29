// Replace dut_module, dut_instance and signal paths with project names.
// Keep this bind file in the project testbench layer, not in synthesizable RTL.
//
// bind dut_module dut_sva_i soc_bound_sva (
//   .clk       (clk_i),
//   .rst_ni    (rst_ni),
//   .req_valid (req_valid),
//   .req_ready (req_ready),
//   .rsp_valid (rsp_valid),
//   .rsp_ready (rsp_ready),
//   .error     (error_o)
// );
