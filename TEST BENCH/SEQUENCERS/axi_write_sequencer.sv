`ifndef AXI_WRITE_SEQUENCER_SV
`define AXI_WRITE_SEQUENCER_SV

class axi_write_sequencer extends uvm_sequencer #(axi_write_transaction);

  `uvm_component_utils(axi_write_sequencer)

  //-----------------------------------------
  // Constructor
  //-----------------------------------------

  function new(string name="axi_write_sequencer",
               uvm_component parent);

    super.new(name,parent);

  endfunction

endclass

`endif