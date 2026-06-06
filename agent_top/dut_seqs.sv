class base_seq extends uvm_sequence #(dut_xtn);

    `uvm_object_utils(base_seq)

    function new(string name = "base_seq");
        super.new(name);
    endfunction

endclass


//=====================================================
// POSITIVE SEQUENCE
//=====================================================

class positive_seq extends base_seq;

    `uvm_object_utils(positive_seq)

    dut_xtn req;

    function new(string name = "positive_seq");
        super.new(name);
    endfunction

    task body();

        req = dut_xtn::type_id::create("req");

        start_item(req);
        req.reset = 1'b1;
        finish_item(req);

        start_item(req);
        req.reset = 1'b0;
        finish_item(req);

    endtask

endclass


//=====================================================
// NEGATIVE SEQUENCE
//=====================================================

class negative_seq extends base_seq;

    `uvm_object_utils(negative_seq)

    dut_xtn req;

    function new(string name = "negative_seq");
        super.new(name);
    endfunction

    task body();

        req = dut_xtn::type_id::create("req");

        repeat(5)
        begin
            start_item(req);
            req.reset = 1'b1;
            finish_item(req);

            start_item(req);
            req.reset = 1'b0;
            finish_item(req);
        end

    endtask

endclass


//=====================================================
// CORNER SEQUENCE
//=====================================================

class corner_seq extends base_seq;

    `uvm_object_utils(corner_seq)

    dut_xtn req;

    function new(string name = "corner_seq");
        super.new(name);
    endfunction

    task body();

        req = dut_xtn::type_id::create("req");

        start_item(req);
        req.reset = 1'b1;
        finish_item(req);

        start_item(req);
        req.reset = 1'b0;
        finish_item(req);

    endtask

endclass
