// Import uvm_pkg and include uvm_macros.svh before including this template.
class soc_agent_cfg extends uvm_object;
  `uvm_object_utils(soc_agent_cfg)

  uvm_active_passive_enum is_active = UVM_PASSIVE;
  bit has_coverage = 1;
  bit has_checks = 1;
  int unsigned timeout_cycles = 1000;

  function new(string name = "soc_agent_cfg");
    super.new(name);
  endfunction
endclass
