class base_test extends uvm_test;

    `uvm_component_utils(base_test)

    env env_h;

    env_config       env_cfg;
    dut_agent_config agt_cfg;

    function new(string name = "base_test",
                 uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        agt_cfg = dut_agent_config::type_id::create("agt_cfg");
        env_cfg = env_config::type_id::create("env_cfg");

        if(!uvm_config_db #(virtual dut_if)::get
           (this, "", "vif", agt_cfg.vif))
        begin
            `uvm_fatal(get_type_name(),
                       "Failed to get virtual interface")
        end

        agt_cfg.is_active = UVM_ACTIVE;

        env_cfg.agt_cfg = agt_cfg;

        env_cfg.has_scoreboard = 1;
        env_cfg.has_coverage   = 1;

        uvm_config_db #(dut_agent_config)::set(
            this,
            "*",
            "dut_agent_config",
            agt_cfg
        );

        uvm_config_db #(env_config)::set(
            this,
            "*",
            "env_config",
            env_cfg
        );

        env_h = env::type_id::create("env_h", this);

    endfunction

endclass


//--------------------------------------------------
// POSITIVE TEST
//--------------------------------------------------

class positive_test extends base_test;

    `uvm_component_utils(positive_test)

    positive_seq seq;

    function new(string name = "positive_test",
                 uvm_component parent);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);

        phase.raise_objection(this);

        seq = positive_seq::type_id::create("seq");

        seq.start(env_h.agt.seqr);

        phase.drop_objection(this);

    endtask

endclass


//--------------------------------------------------
// NEGATIVE TEST
//--------------------------------------------------

class negative_test extends base_test;

    `uvm_component_utils(negative_test)

    negative_seq seq;

    function new(string name = "negative_test",
                 uvm_component parent);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);

        phase.raise_objection(this);

        seq = negative_seq::type_id::create("seq");

        seq.start(env_h.agt.seqr);

        phase.drop_objection(this);

    endtask

endclass


//--------------------------------------------------
// CORNER TEST
//--------------------------------------------------

class corner_test extends base_test;

    `uvm_component_utils(corner_test)

    corner_seq seq;

    function new(string name = "corner_test",
                 uvm_component parent);
        super.new(name, parent);
    endfunction

    task run_phase(uvm_phase phase);

        phase.raise_objection(this);

        seq = corner_seq::type_id::create("seq");

        seq.start(env_h.agt.seqr);

        phase.drop_objection(this);

    endtask

endclass
