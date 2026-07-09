`ifndef AXI_ENV_SV
`define AXI_ENV_SV

class axi_env extends uvm_env;

  `uvm_component_utils(axi_env)

  //---------------------------------------
  // Components
  //---------------------------------------

  axi_write_agent wr_agent;

  axi_read_agent rd_agent;

  axi_monitor monitor;

  axi_scoreboard scoreboard;

  axi_coverage coverage;

  //---------------------------------------
  // Constructor
  //---------------------------------------

  function new(string name="axi_env",
               uvm_component parent);

    super.new(name,parent);

  endfunction

  //---------------------------------------
  // Build Phase
  //---------------------------------------

  function void build_phase(uvm_phase phase);

    super.build_phase(phase);

    //-----------------------------------
    // Create Write Agent
    //-----------------------------------

    wr_agent = axi_write_agent::type_id::create(
               "wr_agent",this);

    //-----------------------------------
    // Create Read Agent
    //-----------------------------------

    rd_agent = axi_read_agent::type_id::create(
               "rd_agent",this);

    //-----------------------------------
    // Create Monitor
    //-----------------------------------

    monitor = axi_monitor::type_id::create(
              "monitor",this);

    //-----------------------------------
    // Create Scoreboard
    //-----------------------------------

    scoreboard =
    axi_scoreboard::type_id::create(
    "scoreboard",this);

    //-----------------------------------
    // Create Coverage
    //-----------------------------------

    coverage =
    axi_coverage::type_id::create(
    "coverage",this);

  endfunction

  //---------------------------------------
  // Connect Phase
  //---------------------------------------

  function void connect_phase(uvm_phase phase);

    super.connect_phase(phase);

    //-----------------------------------
    // WRITE CONNECTIONS
    //-----------------------------------

    monitor.wr_ap.connect(
    scoreboard.wr_imp);

    monitor.wr_ap.connect(
    coverage.wr_imp);

    //-----------------------------------
    // READ CONNECTIONS
    //-----------------------------------

    monitor.rd_ap.connect(
    scoreboard.rd_imp);

    monitor.rd_ap.connect(
    coverage.rd_imp);

  endfunction

endclass

`endif