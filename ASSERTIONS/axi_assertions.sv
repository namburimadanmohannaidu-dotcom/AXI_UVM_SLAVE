`ifndef AXI_ASSERTIONS_SV
`define AXI_ASSERTIONS_SV

module axi_assertions(axi_if vif);

  //--------------------------------------------
  // Default Clock
  //--------------------------------------------

  default clocking cb @(posedge vif.ACLK);
  endclocking

  //--------------------------------------------
  // 1. AWADDR must remain stable until handshake
  //--------------------------------------------

  property p_awaddr_stable;

    disable iff(!vif.ARESETn)

    (vif.AWVALID && !vif.AWREADY)
    |=> $stable(vif.AWADDR);

  endproperty

  AWADDR_STABLE :
  assert property(p_awaddr_stable)
  else
    $error("AWADDR changed before handshake");

  //--------------------------------------------
  // 2. WDATA must remain stable until handshake
  //--------------------------------------------

  property p_wdata_stable;

    disable iff(!vif.ARESETn)

    (vif.WVALID && !vif.WREADY)
    |=> $stable(vif.WDATA);

  endproperty

  WDATA_STABLE :
  assert property(p_wdata_stable)
  else
    $error("WDATA changed before handshake");

  //--------------------------------------------
  // 3. WLAST must be asserted only on final beat
  //--------------------------------------------

  property p_wlast_valid;

    disable iff(!vif.ARESETn)

    vif.WLAST |-> vif.WVALID;

  endproperty

  WLAST_VALID :
  assert property(p_wlast_valid)
  else
    $error("WLAST asserted without WVALID");

  //--------------------------------------------
  // 4. BVALID should eventually follow WLAST
  //--------------------------------------------

  property p_write_response;

    disable iff(!vif.ARESETn)

    (vif.WVALID && vif.WREADY && vif.WLAST)
    |-> ##[1:10] vif.BVALID;

  endproperty

  WRITE_RESPONSE :
  assert property(p_write_response)
  else
    $error("No write response generated");

  //--------------------------------------------
  // 5. AWVALID should remain asserted until AWREADY
  //--------------------------------------------

  property p_awvalid_hold;

    disable iff(!vif.ARESETn)

    (vif.AWVALID && !vif.AWREADY)
    |=> vif.AWVALID;

  endproperty

  AWVALID_HOLD :
  assert property(p_awvalid_hold)
  else
    $error("AWVALID deasserted before handshake");

  //--------------------------------------------
  // 6. WVALID should remain asserted until WREADY
  //--------------------------------------------

  property p_wvalid_hold;

    disable iff(!vif.ARESETn)

    (vif.WVALID && !vif.WREADY)
    |=> vif.WVALID;

  endproperty

  WVALID_HOLD :
  assert property(p_wvalid_hold)
  else
    $error("WVALID deasserted before handshake");

  //--------------------------------------------
  // 7. BRESP must be OKAY
  //--------------------------------------------

  property p_bresp_okay;

    disable iff(!vif.ARESETn)

    vif.BVALID |-> (vif.BRESP == 2'b00);

  endproperty

  BRESP_OKAY :
  assert property(p_bresp_okay)
  else
    $error("BRESP is not OKAY");

endmodule

`endif