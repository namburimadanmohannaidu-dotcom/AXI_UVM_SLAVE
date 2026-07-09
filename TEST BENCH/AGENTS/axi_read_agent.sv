`ifndef AXI_READ_AGENT_SV
`define AXI_READ_AGENT_SV

class axi_read_agent extends uvm_agent;

  `uvm_component_utils(axi_read_agent)

  //---------------------------------------
  // Components
  //---------------------------------------

  axi_read_driver     rd_drv;

  axi_read_sequencer  rd_seqr;

  //---------------------------------------
  // Constructor
  //---------------------------------------

  function new(string name="axi_read_agent",
               uvm_component parent);

    super.new(name,parent);

  endfunction

  //---------------------------------------
  // Build Phase
  //---------------------------------------

  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    rd_drv = axi_read_driver::type_id::create(
             "rd_drv",this);

    rd_seqr = axi_read_sequencer::type_id::create(
              "rd_seqr",this);

  endfunction

  //---------------------------------------
  // Connect Phase
  //---------------------------------------

  function void connect_phase(uvm_phase phase);

    super.connect_phase(phase);

    rd_drv.seq_item_port.connect(
      rd_seqr.seq_item_export);

  endfunction

endclass

`endif