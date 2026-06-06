class dut_monitor extends uvm_monitor;

    `uvm_component_utils(dut_monitor)

    virtual dut_if vif;

    dut_xtn xtn;

    uvm_analysis_port #(dut_xtn) monitor_port;

    function new(string name = "dut_monitor",
                 uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        monitor_port = new("monitor_port", this);

        if(!uvm_config_db#(virtual dut_if)::get(this, "", "vif", vif))
        begin
            `uvm_fatal(get_type_name(),
                       "Failed to get virtual interface")
        end

    endfunction

    task run_phase(uvm_phase phase);

        forever
        begin

            @(posedge vif.clk);

            xtn = dut_xtn::type_id::create("xtn");

            xtn.reset   = vif.reset;
            xtn.hours   = vif.hours;
            xtn.minutes = vif.minutes;
            xtn.seconds = vif.seconds;

            monitor_port.write(xtn);

        end

    endtask

endclass

