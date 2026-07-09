`ifndef AXI_READ_DRIVER_SV
`define AXI_READ_DRIVER_SV

class axi_read_driver extends uvm_driver #(axi_read_transaction);

  `uvm_component_utils(axi_read_driver)

  //-----------------------------------------
  // Virtual Interface
  //-----------------------------------------

  virtual axi_if vif;

  //-----------------------------------------
  // Transaction Handle
  //-----------------------------------------

  axi_read_transaction rd_txn;

  //-----------------------------------------
  // Constructor
  //-----------------------------------------

  function new(string name="axi_read_driver",
               uvm_component parent);

    super.new(name,parent);

  endfunction

  //-----------------------------------------
  // Build Phase
  //-----------------------------------------

  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    if(!uvm_config_db #(virtual axi_if)::get(this,"","vif",vif))
      `uvm_fatal("NOVIF","Virtual Interface Not Found");

  endfunction

  //-----------------------------------------
  // Run Phase
  //-----------------------------------------

  task run_phase(uvm_phase phase);

    initialize_signals();

    forever
    begin

      seq_item_port.get_next_item(rd_txn);

      drive_read_address(rd_txn);

      receive_read_data(rd_txn);

      seq_item_port.item_done();

      `uvm_info(get_type_name(),
                rd_txn.convert2string(),
                UVM_LOW);

    end

  endtask

  //-----------------------------------------
  // Initialize Signals
  //-----------------------------------------

  task initialize_signals();

    vif.ARVALID <= 0;
    vif.RREADY  <= 0;

  endtask

  //-----------------------------------------
  // Read Address Phase
  //-----------------------------------------

  task drive_read_address(axi_read_transaction tr);

    @(posedge vif.ACLK);

    vif.ARADDR   <= tr.araddr;
    vif.ARLEN    <= tr.arlen;
    vif.ARSIZE   <= tr.arsize;
    vif.ARBURST  <= tr.arburst;

    vif.ARVALID  <= 1;

    wait(vif.ARREADY);

    @(posedge vif.ACLK);

    vif.ARVALID <= 0;

  endtask

  //-----------------------------------------
  // Read Data Phase
  //-----------------------------------------

  task receive_read_data(axi_read_transaction tr);

    tr.rdata = new[tr.arlen+1];

    foreach(tr.rdata[i])
    begin

      vif.RREADY <= 1;

      wait(vif.RVALID);

      tr.rdata[i] = vif.RDATA;

      tr.rresp = vif.RRESP;

      if(i == tr.arlen && !vif.RLAST)
        `uvm_error("READ_DRIVER",
                   "Expected RLAST on final beat")

      @(posedge vif.ACLK);

    end

    vif.RREADY <= 0;

  endtask

endclass

`endif