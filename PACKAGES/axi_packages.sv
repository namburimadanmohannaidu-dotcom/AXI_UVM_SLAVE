package axi_pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  //---------------------------------------
  // Transactions
  //---------------------------------------

  `include "axi_base_transaction.sv"
  `include "axi_write_transaction.sv"
  `include "axi_read_transaction.sv"

  //---------------------------------------
  // Sequences
  //---------------------------------------

  `include "axi_write_sequence.sv"
  `include "axi_read_sequence.sv"

  //---------------------------------------
  // Sequencers
  //---------------------------------------

  `include "axi_write_sequencer.sv"
  `include "axi_read_sequencer.sv"

  //---------------------------------------
  // Drivers
  //---------------------------------------

  `include "axi_write_driver.sv"
  `include "axi_read_driver.sv"

  //---------------------------------------
  // Monitor
  //---------------------------------------

  `include "axi_monitor.sv"

  //---------------------------------------
  // Agent
  //---------------------------------------

  `include "axi_write_agent.sv"
  `include "axi_read_agent.sv"

  //---------------------------------------
  // Scoreboard
  //---------------------------------------

  `include "axi_scoreboard.sv"

  //---------------------------------------
  // Coverage
  //---------------------------------------

  `include "axi_coverage.sv"

  //---------------------------------------
  // Environment
  //---------------------------------------

  `include "axi_env.sv"

  //---------------------------------------
  // Test
  //---------------------------------------

  `include "axi_test.sv"

endpackage