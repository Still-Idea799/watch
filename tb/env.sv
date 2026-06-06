class env extends uvm_env;

    `uvm_component_utils(env)

    dut_agent      agt;
    dut_scoreboard sb;
    dut_coverage   cov;

    env_config cfg;

    function new(string name = "env",
                 uvm_component parent);
        super.new(name, parent);
    endfunction


    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(!uvm_config_db #(env_config)::get
           (this, "", "env_config", cfg))
        begin
            `uvm_fatal(get_type_name(),
                       "Failed to get env config")
        end

        agt = dut_agent::type_id::create("agt", this);

        if(cfg.has_scoreboard)
        begin
            sb = dut_scoreboard::type_id::create("sb",
                                                 this);
        end

        if(cfg.has_coverage)
        begin
            cov = dut_coverage::type_id::create("cov",
                                                this);
        end

    endfunction


    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

        if(cfg.has_scoreboard)
        begin
            agt.mon.monitor_port.connect(
                sb.sb_port
            );
        end

        if(cfg.has_coverage)
        begin
            agt.mon.monitor_port.connect(
                cov.analysis_export
            );
        end

    endfunction

endclass
