class env_config extends uvm_object;

    `uvm_object_utils(env_config)

    dut_agent_config agt_cfg;

    bit has_coverage;
    bit has_scoreboard;

    function new(string name = "env_config");
        super.new(name);
    endfunction

endclass
