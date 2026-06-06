class dut_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(dut_scoreboard)

    uvm_analysis_imp #(dut_xtn, dut_scoreboard) sb_port;

    int unsigned exp_hours;
    int unsigned exp_minutes;
    int unsigned exp_seconds;

    function new(string name = "dut_scoreboard",
                 uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        sb_port = new("sb_port", this);

        exp_hours   = 0;
        exp_minutes = 0;
        exp_seconds = 0;

    endfunction

    function void write(dut_xtn xtn);

        // Compare current expected state with DUT state

        if ((exp_hours   == xtn.hours)   &&
            (exp_minutes == xtn.minutes) &&
            (exp_seconds == xtn.seconds))
        begin

            `uvm_info(get_type_name(),
                      $sformatf("PASS EXP=%0d:%0d:%0d ACT=%0d:%0d:%0d",
                                exp_hours,
                                exp_minutes,
                                exp_seconds,
                                xtn.hours,
                                xtn.minutes,
                                xtn.seconds),
                      UVM_LOW)

        end
        else
        begin

            `uvm_error(get_type_name(),
                       $sformatf("FAIL EXP=%0d:%0d:%0d ACT=%0d:%0d:%0d",
                                 exp_hours,
                                 exp_minutes,
                                 exp_seconds,
                                 xtn.hours,
                                 xtn.minutes,
                                 xtn.seconds))

        end

        // Update reference model for next cycle

        if (xtn.reset)
        begin

            exp_hours   = 0;
            exp_minutes = 0;
            exp_seconds = 0;

        end
        else
        begin

            exp_seconds++;

            if (exp_seconds == 60)
            begin
                exp_seconds = 0;
                exp_minutes++;
            end

            if (exp_minutes == 60)
            begin
                exp_minutes = 0;
                exp_hours++;
            end

            if (exp_hours == 24)
            begin
                exp_hours = 0;
            end

        end

    endfunction

endclass
