`ifndef AXI_READ_SEQUENCER_SV
`define AXI_READ_SEQUENCER_SV

class axi_read_sequencer extends uvm_sequencer #(axi_read_transaction);

  `uvm_component_utils(axi_read_sequencer)

  //-----------------------------------------
  // Constructor
  //-----------------------------------------

  function new(string name="axi_read_sequencer",
               uvm_component parent);

    super.new(name,parent);

  endfunction

endclass

`endif