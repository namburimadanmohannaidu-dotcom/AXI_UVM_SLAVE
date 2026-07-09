`ifndef AXI_COVERAGE_SV
`define AXI_COVERAGE_SV

`uvm_analysis_imp_decl(_WR)
`uvm_analysis_imp_decl(_RD)

class axi_coverage extends uvm_component;

  `uvm_component_utils(axi_coverage)

  //------------------------------------------
  // Analysis Imports
  //------------------------------------------

  uvm_analysis_imp_WR #(axi_write_transaction,
                        axi_coverage) wr_imp;

  uvm_analysis_imp_RD #(axi_read_transaction,
                        axi_coverage) rd_imp;

  //------------------------------------------
  // Transaction Handles
  //------------------------------------------

  axi_write_transaction wr_txn;

  axi_read_transaction rd_txn;

  //------------------------------------------
  // Constructor
  //------------------------------------------

  function new(string name="axi_coverage",
               uvm_component parent);

    super.new(name,parent);

    wr_imp = new("wr_imp",this);

    rd_imp = new("rd_imp",this);

    wr_cov = new();

    rd_cov = new();

  endfunction
  
    //------------------------------------------
  // WRITE COVERGROUP
  //------------------------------------------

  covergroup wr_cov;

    option.per_instance = 1;

    //-----------------------------------

    AWBURST_CP :
    coverpoint wr_txn.awburst
    {
      bins FIXED = {0};
      bins INCR  = {1};
      bins WRAP  = {2};
    }

    //-----------------------------------

    AWLEN_CP :
    coverpoint wr_txn.awlen
    {
      bins LEN1  = {0};
      bins LEN4  = {3};
      bins LEN8  = {7};
      bins LEN16 = {15};
    }

    //-----------------------------------

    AWSIZE_CP :
    coverpoint wr_txn.awsize
    {
      bins BYTE = {0};
      bins HALF = {1};
      bins WORD = {2};
    }

    //-----------------------------------

    BRESP_CP :
    coverpoint wr_txn.bresp
    {
      bins OKAY  = {0};
      bins EXOKAY= {1};
      bins SLVERR= {2};
      bins DECERR= {3};
    }

    //-----------------------------------

    cross AWBURST_CP,AWLEN_CP;

    cross AWBURST_CP,AWSIZE_CP;

  endgroup
  
    //------------------------------------------
  // READ COVERGROUP
  //------------------------------------------

  covergroup rd_cov;

    option.per_instance = 1;

    //-----------------------------------

    ARBURST_CP :
    coverpoint rd_txn.arburst
    {
      bins FIXED = {0};
      bins INCR  = {1};
      bins WRAP  = {2};
    }

    //-----------------------------------

    ARLEN_CP :
    coverpoint rd_txn.arlen
    {
      bins LEN1  = {0};
      bins LEN4  = {3};
      bins LEN8  = {7};
      bins LEN16 = {15};
    }

    //-----------------------------------

    ARSIZE_CP :
    coverpoint rd_txn.arsize
    {
      bins BYTE = {0};
      bins HALF = {1};
      bins WORD = {2};
    }

    //-----------------------------------

    RRESP_CP :
    coverpoint rd_txn.rresp
    {
      bins OKAY  = {0};
      bins EXOKAY= {1};
      bins SLVERR= {2};
      bins DECERR= {3};
    }

    //-----------------------------------

    cross ARBURST_CP,ARLEN_CP;

    cross ARBURST_CP,ARSIZE_CP;

  endgroup
  
    //------------------------------------------
  // WRITE SAMPLE
  //------------------------------------------

  function void write_WR
  (
      axi_write_transaction tr
  );

    wr_txn = tr;

    wr_cov.sample();

    `uvm_info("WR_COV",
    "Write Coverage Sampled",
    UVM_LOW);

  endfunction
  
    //------------------------------------------
  // READ SAMPLE
  //------------------------------------------

  function void write_RD
  (
      axi_read_transaction tr
  );

    rd_txn = tr;

    rd_cov.sample();

    `uvm_info("RD_COV",
    "Read Coverage Sampled",
    UVM_LOW);

  endfunction

endclass

`endif