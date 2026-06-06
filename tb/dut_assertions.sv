//--------------------------------------------------
// ASSERTIONS
//--------------------------------------------------

module dut_assertions(dut_if vif);

    // seconds range

    property p_seconds_range;
        @(posedge vif.clk)
        vif.seconds <= 59;
    endproperty

    a_seconds_range :
        assert property(p_seconds_range);

    // minutes range

    property p_minutes_range;
        @(posedge vif.clk)
        vif.minutes <= 59;
    endproperty

    a_minutes_range :
        assert property(p_minutes_range);

    // hours range

    property p_hours_range;
        @(posedge vif.clk)
        vif.hours <= 23;
    endproperty

    a_hours_range :
        assert property(p_hours_range);

    // reset behavior

    property p_reset_state;
        @(posedge vif.clk)
        vif.reset |-> (vif.hours   == 0 &&
                       vif.minutes == 0 &&
                       vif.seconds == 0);
    endproperty

    a_reset_state :
        assert property(p_reset_state);

endmodule
