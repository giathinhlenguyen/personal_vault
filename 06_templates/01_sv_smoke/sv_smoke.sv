`timescale 1ns/1ps
`define PV_SMOKE_WIDTH 8

package pv_smoke_pkg;
  typedef enum bit {PV_READ, PV_WRITE} pv_smoke_op_e;

  class pv_smoke_packet;
    rand bit [`PV_SMOKE_WIDTH - 1:0] address;
    rand bit [31:0] data;
    pv_smoke_op_e operation;

    function new(pv_smoke_op_e operation = PV_READ);
      this.operation = operation;
    endfunction

    function automatic int unsigned checksum();
      return address ^ data ^ operation;
    endfunction

    task print();
      $display("op=%0d address=%0h data=%0h", operation, address, data);
    endtask
  endclass
endpackage

interface pv_smoke_if;
  logic valid;
  logic ready;
  logic [`PV_SMOKE_WIDTH - 1:0] address;
endinterface

module sv_smoke;
  import pv_smoke_pkg::*; // lowrisc-lint: waive=SVL018 package is IP-local

  pv_smoke_if bus();
  pv_smoke_packet packet;

  initial begin
    packet = new(PV_WRITE);
    packet.address = 'h12;
    packet.data = 'h1234_5678;
    packet.print();
  end
endmodule
