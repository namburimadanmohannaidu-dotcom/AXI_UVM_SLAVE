`ifndef AXI_WRITE_AGENT_SV
`define AXI_WRITE_AGENT_SV

class axi_write_agent extends uvm_agent;

  `uvm_component_utils(axi_write_agent)

  //---------------------------------------
  // Components
  //---------------------------------------

  axi_write_driver     wr_drv;

  axi_write_sequencer  wr_seqr;

  //---------------------------------------
  // Constructor
  //---------------------------------------

  function new(string name="axi_write_agent",
               uvm_component parent);

    super.new(name,parent);

  endfunction

  //---------------------------------------
  // Build Phase
  //---------------------------------------

  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    wr_drv = axi_write_driver::type_id::create(
              "wr_drv",this);

    wr_seqr = axi_write_sequencer::type_id::create(
               "wr_seqr",this);

  endfunction

  //---------------------------------------
  // Connect Phase
  //---------------------------------------

  function void connect_phase(uvm_phase phase);

    super.connect_phase(phase);

    wr_drv.seq_item_port.connect(
        wr_seqr.seq_item_export);

  endfunction

endclass

`endif