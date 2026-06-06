class dut_driver extends uvm_driver #(dut_xtn);

    `uvm_component_utils(dut_driver)

    virtual dut_if vif;
    dut_xtn req;

    function new(string name = "dut_driver",
                 uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(!uvm_config_db#(virtual dut_if)::get(this, "", "vif", vif))
        begin
            `uvm_fatal(get_type_name(),
                       "Failed to get virtual interface")
        end

    endfunction

    task run_phase(uvm_phase phase);

        forever
        begin

            seq_item_port.get_next_item(req);

            vif.reset <= req.reset;

            @(posedge vif.clk);

            seq_item_port.item_done();

        end

    endtask

endclass
