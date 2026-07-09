`ifndef AXI_READ_SEQUENCE_SV
`define AXI_READ_SEQUENCE_SV

class axi_read_sequence extends uvm_sequence #(axi_read_transaction);

  `uvm_object_utils(axi_read_sequence)

  //-----------------------------------------
  // Transaction Handle
  //-----------------------------------------

  axi_read_transaction rd_txn;

  //-----------------------------------------
  // Constructor
  //-----------------------------------------

  function new(string name="axi_read_sequence");
    super.new(name);
  endfunction

  //-----------------------------------------
  // Sequence Body
  //-----------------------------------------

  task body();

    repeat(10)
    begin

      rd_txn = axi_read_transaction::type_id::create("rd_txn");

      start_item(rd_txn);

      assert(rd_txn.randomize());

      finish_item(rd_txn);

      `uvm_info(get_type_name(),
                rd_txn.convert2string(),
                UVM_LOW)

    end

  endtask

endclass

`endif