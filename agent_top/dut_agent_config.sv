class dut_agent_config extends uvm_object;

    `uvm_object_utils(dut_agent_config)

    virtual dut_if vif;

    uvm_active_passive_enum is_active;

    bit has_coverage;
    bit has_scoreboard;

    function new(string name = "dut_agent_config");
        super.new(name);
    endfunction

endclass
