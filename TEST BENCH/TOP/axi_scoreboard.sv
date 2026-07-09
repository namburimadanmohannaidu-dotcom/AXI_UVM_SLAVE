`ifndef AXI_SCOREBOARD_SV
`define AXI_SCOREBOARD_SV

`uvm_analysis_imp_decl(_WR)
`uvm_analysis_imp_decl(_RD)

class axi_scoreboard extends uvm_scoreboard;

  `uvm_component_utils(axi_scoreboard)

  //----------------------------------------
  // Analysis Implementations
  //----------------------------------------

  uvm_analysis_imp_WR #(axi_write_transaction,
                        axi_scoreboard) wr_imp;

  uvm_analysis_imp_RD #(axi_read_transaction,
                        axi_scoreboard) rd_imp;

  //----------------------------------------
  // Statistics
  //----------------------------------------

  int wr_count;

  int rd_count;

  //----------------------------------------
  // Constructor
  //----------------------------------------

  function new(string name="axi_scoreboard",
               uvm_component parent);

    super.new(name,parent);

    wr_imp = new("wr_imp",this);

    rd_imp = new("rd_imp",this);

    wr_count = 0;

    rd_count = 0;

  endfunction
  
    //----------------------------------------
  // Write Transaction
  //----------------------------------------

  function void write_WR
  (
      axi_write_transaction tr
  );

    wr_count++;

    `uvm_info("WRITE_SB",

    tr.convert2string(),

    UVM_LOW)

    //-----------------------------------
    // Burst Length Check
    //-----------------------------------

    if(tr.wdata.size()!=tr.awlen+1)

      `uvm_error("WRITE_SB",

      "Burst Length Mismatch")

    //-----------------------------------
    // BRESP Check
    //-----------------------------------

    if(tr.bresp!=2'b00)

      `uvm_error("WRITE_SB",

      "BRESP ERROR")

    else

      `uvm_info("WRITE_SB",

      "WRITE PASSED",

      UVM_LOW);

  endfunction
  
    //----------------------------------------
  // Read Transaction
  //----------------------------------------

  function void write_RD
  (
      axi_read_transaction tr
  );

    rd_count++;

    `uvm_info("READ_SB",

    tr.convert2string(),

    UVM_LOW)

    //-----------------------------------
    // Burst Length
    //-----------------------------------

    if(tr.rdata.size()!=tr.arlen+1)

      `uvm_error("READ_SB",

      "Read Burst Length Error")

    //-----------------------------------
    // RRESP
    //-----------------------------------

    if(tr.rresp!=2'b00)

      `uvm_error("READ_SB",

      "RRESP ERROR")

    else

      `uvm_info("READ_SB",

      "READ PASSED",

      UVM_LOW);

  endfunction
  
    //----------------------------------------
  // Report
  //----------------------------------------

  function void report_phase
  (
      uvm_phase phase
  );

    `uvm_info("REPORT",

    $sformatf(

    "WRITE TXNS = %0d\nREAD TXNS = %0d",

    wr_count,

    rd_count),

    UVM_NONE);

  endfunction

endclass

`endif