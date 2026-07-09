// Code your testbench here
// or browse Examples

`include "axi_interface.sv"
`include "axi_packages.sv"
`include "axi_assertions.sv"

module top;

  import uvm_pkg::*;
  import axi_pkg::*;

  bit ACLK;

  // Interface
  axi_if vif(ACLK);

  // Slave BFM
  axi_slave_bfm bfm(vif);
  
  //Assertions
  axi_assertions assertion_inst(vif);

  //--------------------------
  // Clock Generation
  //--------------------------
  initial
    ACLK = 0;

  always #5 ACLK = ~ACLK;

  //--------------------------
  // Reset Generation
  //--------------------------
  initial begin
    vif.ARESETn = 0;

    repeat(5)
      @(posedge ACLK);

    vif.ARESETn = 1;
  end

  //--------------------------
  // UVM Config DB
  //--------------------------
  initial begin
    uvm_config_db #(virtual axi_if)::set(null, "*", "vif", vif);
  end

  //--------------------------
  // Run Test
  //--------------------------
  initial begin
    run_test("axi_test");
  end

  //--------------------------
  // Dump Waveform
  //--------------------------
  initial begin
    $dumpfile("axi_protocol.vcd");
    $dumpvars(0, top);
  end

  //--------------------------
  // Timeout
  //--------------------------
  initial begin
    #5000;
    `uvm_error("TIMEOUT", "Simulation Timeout")
    $finish;
  end

endmodule