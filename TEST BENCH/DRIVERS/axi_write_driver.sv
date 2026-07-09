`ifndef AXI_WRITE_DRIVER_SV
`define AXI_WRITE_DRIVER_SV

class axi_write_driver extends uvm_driver #(axi_write_transaction);

  `uvm_component_utils(axi_write_driver)

  //-----------------------------------------
  // Virtual Interface
  //-----------------------------------------

  virtual axi_if vif;

  //-----------------------------------------
  // Transaction Handle
  //-----------------------------------------

  axi_write_transaction wr_txn;

  //-----------------------------------------
  // Constructor
  //-----------------------------------------

  function new(string name="axi_write_driver",
               uvm_component parent);

    super.new(name,parent);

  endfunction

  //-----------------------------------------
  // Build Phase
  //-----------------------------------------

  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    if(!uvm_config_db #(virtual axi_if)::get(this,"","vif",vif))
      `uvm_fatal("NOVIF","Virtual Interface Not Found")

  endfunction

  //-----------------------------------------
  // Run Phase
  //-----------------------------------------

  task run_phase(uvm_phase phase);

    initialize_signals();

    forever
    begin

      seq_item_port.get_next_item(wr_txn);

      drive_write_address(wr_txn);

      drive_write_data(wr_txn);

      get_write_response(wr_txn);

      seq_item_port.item_done();

      `uvm_info(get_type_name(),
                wr_txn.convert2string(),
                UVM_LOW)

    end

  endtask

  //-----------------------------------------
  // Initialize Signals
  //-----------------------------------------

  task initialize_signals();

    vif.AWVALID <= 0;
    vif.WVALID  <= 0;
    vif.WLAST   <= 0;
    vif.BREADY  <= 0;

  endtask

  //-----------------------------------------
  // Address Phase
  //-----------------------------------------

  task drive_write_address(axi_write_transaction tr);

    @(posedge vif.ACLK);

    vif.AWADDR   <= tr.awaddr;
    vif.AWLEN    <= tr.awlen;
    vif.AWSIZE   <= tr.awsize;
    vif.AWBURST  <= tr.awburst;

    vif.AWVALID  <= 1;

    wait(vif.AWREADY);

    @(posedge vif.ACLK);

    vif.AWVALID <= 0;

  endtask

  //-----------------------------------------
  // Data Phase
  //-----------------------------------------

  task drive_write_data(axi_write_transaction tr);

    foreach(tr.wdata[i])
    begin

      @(posedge vif.ACLK);

      vif.WDATA  <= tr.wdata[i];
      vif.WVALID <= 1;

      if(i == tr.awlen)
        vif.WLAST <= 1;
      else
        vif.WLAST <= 0;

      wait(vif.WREADY);

    end

    @(posedge vif.ACLK);

    vif.WVALID <= 0;
    vif.WLAST  <= 0;

  endtask

  //-----------------------------------------
  // Response Phase
  //-----------------------------------------

  task get_write_response(axi_write_transaction tr);

    vif.BREADY <= 1;

    wait(vif.BVALID);

    tr.bresp = vif.BRESP;

    @(posedge vif.ACLK);

    vif.BREADY <= 0;

  endtask

endclass

`endif