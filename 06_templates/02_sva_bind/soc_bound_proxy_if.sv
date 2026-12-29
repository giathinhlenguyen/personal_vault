interface soc_bound_proxy_if (
  input logic clk,
  input logic rst_ni
);
  logic req_valid;
  logic req_ready;
  logic rsp_valid;
  logic rsp_ready;
  logic error;

  modport monitor (
    input clk,
    input rst_ni,
    input req_valid,
    input req_ready,
    input rsp_valid,
    input rsp_ready,
    input error
  );
endinterface
