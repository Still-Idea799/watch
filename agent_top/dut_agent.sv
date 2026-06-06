typedef uvm_sequencer #(dut_xtn) dut_sequencer;

class dut_agent extends uvm_agent;

    `uvm_component_utils(dut_agent)

    dut_driver       drv;
    dut_monitor      mon;
    dut_sequencer    seqr;

    dut_agent_config cfg;

    function new(string name = "dut_agent",
                 uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(!uvm_config_db #(dut_agent_config)::get
           (this, "", "dut_agent_config", cfg))
        begin
            `uvm_fatal(get_type_name(),
                       "Failed to get agent config")
        end

        mon = dut_monitor::type_id::create("mon", this);

        if(cfg.is_active == UVM_ACTIVE)
        begin
            drv  = dut_driver::type_id::create("drv", this);

            seqr = new("seqr", this);
        end

    endfunction

    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

        if(cfg.is_active == UVM_ACTIVE)
        begin
            drv.seq_item_port.connect(
                seqr.seq_item_export
            );
        end

    endfunction

endclass
