`ifndef AXI_WRITE_TRANSACTION_SV
`define AXI_WRITE_TRANSACTION_SV

class axi_write_transaction extends axi_base_transaction;

  //---------------------------------------
  // Write Address Channel
  //---------------------------------------

  rand bit [31:0] awaddr;
  rand bit [7:0]  awlen;
  rand bit [2:0]  awsize;
  rand bit [1:0]  awburst;

  //---------------------------------------
  // Write Data Channel
  //---------------------------------------

  rand bit [31:0] wdata[];

  //---------------------------------------
  // Write Response
  //---------------------------------------

  bit [1:0] bresp;

  //---------------------------------------
  // Constraints
  //---------------------------------------

  constraint c_write
  {
    awlen inside {[0:15]};
    awsize inside {[0:2]};
    awburst inside {0,1,2};
  }

  //---------------------------------------

  `uvm_object_utils_begin(axi_write_transaction)

    `uvm_field_int(awaddr,UVM_ALL_ON)
    `uvm_field_int(awlen,UVM_ALL_ON)
    `uvm_field_int(awsize,UVM_ALL_ON)
    `uvm_field_int(awburst,UVM_ALL_ON)
    `uvm_field_array_int(wdata,UVM_ALL_ON)
    `uvm_field_int(bresp,UVM_ALL_ON)

  `uvm_object_utils_end

  //---------------------------------------

  function new(string name="axi_write_transaction");

    super.new(name);

  endfunction

  //---------------------------------------

  function string convert2string();

    string str;

    str = "\n========== WRITE TRANSACTION ==========\n";

    str = {str,$sformatf("AWADDR  : %08h\n",awaddr)};
    str = {str,$sformatf("AWLEN   : %0d\n",awlen)};
    str = {str,$sformatf("AWSIZE  : %0d\n",awsize)};
    str = {str,$sformatf("AWBURST : %0d\n",awburst)};

    foreach(wdata[i])

      str = {str,
      $sformatf("WDATA[%0d] : %08h\n",
      i,wdata[i])};

    str = {str,$sformatf("BRESP : %0d\n",bresp)};

    return str;

  endfunction

endclass

`endif