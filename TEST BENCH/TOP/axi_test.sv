`ifndef AXI_TEST_SV
`define AXI_TEST_SV

class axi_test extends uvm_test;

  `uvm_component_utils(axi_test)

  //---------------------------------------
  // Environment
  //---------------------------------------

  axi_env env;

  //---------------------------------------
  // Sequences
  //---------------------------------------

  axi_write_sequence wr_seq;

  axi_read_sequence rd_seq;

  //---------------------------------------
  // Constructor
  //---------------------------------------

  function new(string name="axi_test",
               uvm_component parent);

    super.new(name,parent);

  endfunction

  //---------------------------------------
  // Build Phase
  //---------------------------------------

  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    env = axi_env::type_id::create("env",this);

  endfunction

  //---------------------------------------
  // Run Phase
  //---------------------------------------

  task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    //-----------------------------------
    // Create Sequences
    //-----------------------------------

    wr_seq = axi_write_sequence::type_id::create("wr_seq");

    rd_seq = axi_read_sequence::type_id::create("rd_seq");

    //-----------------------------------
    // Run Both Together
    //-----------------------------------

    fork

      begin

        `uvm_info("TEST",
                  "Starting Write Sequence",
                  UVM_LOW)

        wr_seq.start(env.wr_agent.wr_seqr);

      end

      begin

        `uvm_info("TEST",
                  "Starting Read Sequence",
                  UVM_LOW)

        rd_seq.start(env.rd_agent.rd_seqr);

      end

    join

    #100;

    phase.drop_objection(this);

  endtask

endclass

`endif