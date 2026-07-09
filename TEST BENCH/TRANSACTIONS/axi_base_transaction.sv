`ifndef AXI_BASE_TRANSACTION_SV
`define AXI_BASE_TRANSACTION_SV

class axi_base_transaction extends uvm_sequence_item;

  `uvm_object_utils(axi_base_transaction)

  function new(string name="axi_base_transaction");

    super.new(name);

  endfunction

endclass

`endif