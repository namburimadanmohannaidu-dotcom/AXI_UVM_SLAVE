`ifndef AXI_IF_SV
`define AXI_IF_SV

interface axi_if(input bit ACLK);

logic ARESETn;

//-------------------------
// Write Address Channel
//-------------------------

logic [31:0] AWADDR;
logic [7:0]  AWLEN;
logic [2:0]  AWSIZE;
logic [1:0]  AWBURST;
logic        AWVALID;
logic        AWREADY;

//-------------------------
// Write Data Channel
//-------------------------

logic [31:0] WDATA;
logic        WLAST;
logic        WVALID;
logic        WREADY;

//-------------------------
// Write Response Channel
//-------------------------

logic [1:0]  BRESP;
logic        BVALID;
logic        BREADY;
  
//---------------------------------------
// READ ADDRESS CHANNEL
//---------------------------------------

logic [31:0] ARADDR;
logic [7:0]  ARLEN;
logic [2:0]  ARSIZE;
logic [1:0]  ARBURST;

logic        ARVALID;
logic        ARREADY;

//---------------------------------------
// READ DATA CHANNEL
//---------------------------------------

logic [31:0] RDATA;
logic [1:0]  RRESP;
logic        RLAST;

logic        RVALID;
logic        RREADY;  

endinterface

`endif
