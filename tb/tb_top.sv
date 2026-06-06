module tb_top;

    import uvm_pkg::*;
    import dut_pkg::*;

    // Interface

    dut_if vif();

    // DUT

    digital_watch dut (
        .clk     (vif.clk),
        .reset   (vif.reset),
        .hours   (vif.hours),
        .minutes (vif.minutes),
        .seconds (vif.seconds)
    );

    // Assertions

    dut_assertions assertions_inst(vif);

    // Clock Generation

    initial
    begin
        vif.clk = 1'b0;
        forever #5 vif.clk = ~vif.clk;
    end

    // Initial Reset

    initial
    begin
        vif.reset = 1'b1;
        #20;
        vif.reset = 1'b0;
    end

    // UVM Configuration & Test Start

    initial
    begin

        uvm_config_db #(virtual dut_if)::set(
            null,
            "*",
            "vif",
            vif
        );

        run_test();

    end

endmodule

