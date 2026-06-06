//--------------------------------------------------
// COVERAGE
//--------------------------------------------------

class dut_coverage extends uvm_subscriber #(dut_xtn);

    `uvm_component_utils(dut_coverage)

    dut_xtn xtn;

    covergroup watch_cg;

        cp_seconds : coverpoint xtn.seconds
        {
            bins zero = {0};
            bins max  = {59};
            bins mid[] = {[1:58]};
        }

        cp_minutes : coverpoint xtn.minutes
        {
            bins zero = {0};
            bins max  = {59};
            bins mid[] = {[1:58]};
        }

        cp_hours : coverpoint xtn.hours
        {
            bins zero = {0};
            bins max  = {23};
            bins mid[] = {[1:22]};
        }

        cp_reset : coverpoint xtn.reset
        {
            bins asserted   = {1};
            bins deasserted = {0};
        }

        cross_time : cross cp_hours,
                           cp_minutes,
                           cp_seconds;

    endgroup

    function new(string name = "dut_coverage",
                 uvm_component parent);
        super.new(name, parent);

        watch_cg = new();
    endfunction

    function void write(dut_xtn t);

        xtn = t;
        watch_cg.sample();

    endfunction

endclass
