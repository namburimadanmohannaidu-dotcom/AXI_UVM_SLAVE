`ifndef AXI_READ_TRANSACTION_SV
`define AXI_READ_TRANSACTION_SV

class axi_read_transaction extends axi_base_transaction;

  //---------------------------------------
  // Read Address
  //---------------------------------------

  rand bit [31:0] araddr;
  rand bit [7:0]  arlen;
  rand bit [2:0]  arsize;
  rand bit [1:0]  arburst;

  //---------------------------------------
  // Read Data
  //---------------------------------------

  bit [31:0] rdata[];

  bit [1:0] rresp;

  //---------------------------------------
  // Constraints
  //---------------------------------------

  constraint c_read
  {
    arlen inside {[0:15]};
    arsize inside {[0:2]};
    arburst inside {0,1,2};
  }

  //---------------------------------------

  `uvm_object_utils_begin(axi_read_transaction)

    `uvm_field_int(araddr,UVM_ALL_ON)
    `uvm_field_int(arlen,UVM_ALL_ON)
    `uvm_field_int(arsize,UVM_ALL_ON)
    `uvm_field_int(arburst,UVM_ALL_ON)
    `uvm_field_array_int(rdata,UVM_ALL_ON)
    `uvm_field_int(rresp,UVM_ALL_ON)

  `uvm_object_utils_end

  //---------------------------------------

  function new(string name="axi_read_transaction");

    super.new(name);

  endfunction

  //---------------------------------------

  function string convert2string();

    string str;

    str = "\n========== READ TRANSACTION ==========\n";

    str = {str,$sformatf("ARADDR  : %08h\n",araddr)};
    str = {str,$sformatf("ARLEN   : %0d\n",arlen)};
    str = {str,$sformatf("ARSIZE  : %0d\n",arsize)};
    str = {str,$sformatf("ARBURST : %0d\n",arburst)};

    foreach(rdata[i])

      str = {str,
      $sformatf("RDATA[%0d] : %08h\n",
      i,rdata[i])};

    str = {str,$sformatf("RRESP : %0d\n",rresp)};

    return str;

  endfunction

endclass

`endif