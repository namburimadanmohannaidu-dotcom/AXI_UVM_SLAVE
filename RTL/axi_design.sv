// Code your design here

module axi_slave_bfm(axi_if vif);

  initial begin

    vif.AWREADY = 0;
    vif.WREADY  = 0;
    vif.BVALID  = 0;
    vif.BRESP   = 0;

  end

  always @(posedge vif.ACLK)
  begin

    //--------------------------------
    // Address Handshake
    //--------------------------------

    if(vif.AWVALID)
      vif.AWREADY <= 1;
    else
      vif.AWREADY <= 0;

    //--------------------------------
    // Data Handshake
    //--------------------------------

    if(vif.WVALID)
      vif.WREADY <= 1;
    else
      vif.WREADY <= 0;

    //--------------------------------
    // Response Generation
    //--------------------------------

    if(vif.WVALID &&
       vif.WREADY &&
       vif.WLAST)
    begin

      vif.BRESP  <= 2'b00; // OKAY
      vif.BVALID <= 1;

    end

    if(vif.BVALID &&
       vif.BREADY)
    begin

      vif.BVALID <= 0;

    end

  end
  
  always @(posedge vif.ACLK)
  begin
    
    //--------------------------------
    // Address Handshake
    //--------------------------------
    
    if(vif.ARVALID)

      vif.ARREADY <= 1;
    
    else
      
      vif.ARREADY <= 0;
    
    //--------------------------------
    // Data Handshake
    //--------------------------------

    if(vif.ARVALID && vif.ARREADY)
      begin

        repeat(vif.ARLEN+1)
        begin

          @(posedge vif.ACLK);

          vif.RVALID <= 1;

          vif.RDATA <= $urandom;

          vif.RRESP <= 0;

        end

        vif.RLAST <= 1;

      end
    

endmodule