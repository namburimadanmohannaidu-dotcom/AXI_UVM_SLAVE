`ifndef AXI_WRITE_SEQUENCE_SV
`define AXI_WRITE_SEQUENCE_SV

class axi_write_sequence extends uvm_sequence #(axi_write_transaction);

  `uvm_object_utils(axi_write_sequence)

  //-----------------------------------------
  // Transaction Handle
  //-----------------------------------------

  axi_write_transaction wr_txn;

  //-----------------------------------------
  // Constructor
  //-----------------------------------------

  function new(string name="axi_write_sequence");
    super.new(name);
  endfunction

  //-----------------------------------------
  // Sequence Body
  //-----------------------------------------

  task body();

    repeat(10)
    begin

      wr_txn = axi_write_transaction::type_id::create("wr_txn");

      start_item(wr_txn);

      assert(wr_txn.randomize());

      //-------------------------------------
      // Allocate Burst Data
      //-------------------------------------

      wr_txn.wdata = new[wr_txn.awlen+1];

      foreach(wr_txn.wdata[i])
        wr_txn.wdata[i] = $urandom;

      finish_item(wr_txn);

      `uvm_info(get_type_name(),
                wr_txn.convert2string(),
                UVM_LOW)

    end

  endtask

endclass

`endif