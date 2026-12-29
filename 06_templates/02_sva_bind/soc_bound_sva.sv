module soc_bound_sva #(
  parameter int unsigned max_rsp_cycles = 64
) (
  input logic clk,
  input logic rst_ni,
  input logic req_valid,
  input logic req_ready,
  input logic rsp_valid,
  input logic rsp_ready,
  input logic error
);
  property p_request_known;
    @(posedge clk) disable iff (!rst_ni)
      !$isunknown({req_valid, req_ready});
  endproperty

  property p_response_known;
    @(posedge clk) disable iff (!rst_ni)
      !$isunknown({rsp_valid, rsp_ready, error});
  endproperty

  property p_response_after_request;
    @(posedge clk) disable iff (!rst_ni)
      (req_valid && req_ready) |-> ##[0:max_rsp_cycles] (rsp_valid || error);
  endproperty

  assert property (p_request_known);
  assert property (p_response_known);
  assert property (p_response_after_request);
  cover property (
    @(posedge clk) req_valid && req_ready ##[1:max_rsp_cycles] rsp_valid
  );
endmodule
