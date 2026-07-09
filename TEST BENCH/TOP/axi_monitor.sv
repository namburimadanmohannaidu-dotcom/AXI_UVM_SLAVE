`ifndef AXI_MONITOR_SV
`define AXI_MONITOR_SV

class axi_monitor extends uvm_monitor;

  `uvm_component_utils(axi_monitor)

  //---------------------------------------------
  // Virtual Interface
  //---------------------------------------------

  virtual axi_if vif;

  //---------------------------------------------
  // Transaction Handles
  //---------------------------------------------

  axi_write_transaction wr_txn;

  axi_read_transaction rd_txn;

  //---------------------------------------------
  // Analysis Ports
  //---------------------------------------------

  uvm_analysis_port #(axi_write_transaction) wr_ap;

  uvm_analysis_port #(axi_read_transaction) rd_ap;

  //---------------------------------------------
  // Constructor
  //---------------------------------------------

  function new(string name="axi_monitor",
               uvm_component parent);

    super.new(name,parent);

    wr_ap = new("wr_ap",this);

    rd_ap = new("rd_ap",this);

  endfunction

  //---------------------------------------------
  // Build Phase
  //---------------------------------------------

  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    if(!uvm_config_db #(virtual axi_if)::get(this,"","vif",vif))

      `uvm_fatal("MONITOR","Interface Not Found")

  endfunction

  //---------------------------------------------
  // Run Phase
  //---------------------------------------------

  task run_phase(uvm_phase phase);

    fork

      monitor_write();

      monitor_read();

    join

  endtask

      //---------------------------------------------
  // Monitor Write Channel
  //---------------------------------------------

  task monitor_write();

    forever
    begin

      @(posedge vif.ACLK);

      if(vif.AWVALID && vif.AWREADY)
      begin

        wr_txn =
        axi_write_transaction::type_id::create("wr_txn",this);

        //-------------------------
        // Address
        //-------------------------

        wr_txn.awaddr  = vif.AWADDR;

        wr_txn.awlen   = vif.AWLEN;

        wr_txn.awsize  = vif.AWSIZE;

        wr_txn.awburst = vif.AWBURST;

        //-------------------------
        // Allocate Data Array
        //-------------------------

        wr_txn.wdata = new[wr_txn.awlen+1];

        //-------------------------
        // Capture Data
        //-------------------------

        foreach(wr_txn.wdata[i])
        begin

          do
            @(posedge vif.ACLK);

          while(!(vif.WVALID && vif.WREADY));

          wr_txn.wdata[i] = vif.WDATA;

          if(i == wr_txn.awlen)

            if(!vif.WLAST)

              `uvm_error("MONITOR",
                         "WLAST Missing")

        end

        //-------------------------
        // Capture BRESP
        //-------------------------

        do
          @(posedge vif.ACLK);

        while(!(vif.BVALID && vif.BREADY));

        wr_txn.bresp = vif.BRESP;

        //-------------------------
        // Send to Scoreboard
        //-------------------------

        wr_ap.write(wr_txn);

        `uvm_info("WRITE_MONITOR",

        wr_txn.convert2string(),

        UVM_LOW);

      end

    end

  endtask
      
        //---------------------------------------------
  // Monitor Read Channel
  //---------------------------------------------

  task monitor_read();

    forever
    begin

      @(posedge vif.ACLK);

      if(vif.ARVALID && vif.ARREADY)
      begin

        rd_txn =
        axi_read_transaction::type_id::create("rd_txn",this);

        //-------------------------
        // Address
        //-------------------------

        rd_txn.araddr  = vif.ARADDR;

        rd_txn.arlen   = vif.ARLEN;

        rd_txn.arsize  = vif.ARSIZE;

        rd_txn.arburst = vif.ARBURST;

        //-------------------------
        // Allocate Data Array
        //-------------------------

        rd_txn.rdata = new[rd_txn.arlen+1];

        //-------------------------
        // Capture Data
        //-------------------------

        foreach(rd_txn.rdata[i])
        begin

          do
            @(posedge vif.ACLK);

          while(!(vif.RVALID && vif.RREADY));

          rd_txn.rdata[i] = vif.RDATA;

          rd_txn.rresp = vif.RRESP;

          if(i == rd_txn.arlen)

            if(!vif.RLAST)

              `uvm_error("MONITOR",
                         "RLAST Missing")

        end

        //-------------------------
        // Send Transaction
        //-------------------------

        rd_ap.write(rd_txn);

        `uvm_info("READ_MONITOR",

        rd_txn.convert2string(),

        UVM_LOW);

      end

    end

  endtask

endclass

`endif