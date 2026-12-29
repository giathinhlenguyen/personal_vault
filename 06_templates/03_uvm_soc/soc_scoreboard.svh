// Replace uvm_sequence_item with the project transaction type before use.
class soc_scoreboard extends uvm_component;
  `uvm_component_utils(soc_scoreboard)

  function new(string name = "soc_scoreboard", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void report_transaction(uvm_sequence_item transaction);
    `uvm_info(
      get_type_name(),
      {"Observed transaction: ", transaction.convert2string()},
      UVM_HIGH
    )
  endfunction

  // Add analysis exports, ordering policy, reference model and timeout handling
  // only after the interface protocol is known.
endclass
