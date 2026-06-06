class dut_xtn extends uvm_sequence_item;

    `uvm_object_utils_begin(dut_xtn)

        `uvm_field_int(reset   , UVM_ALL_ON)
        `uvm_field_int(hours   , UVM_ALL_ON)
        `uvm_field_int(minutes , UVM_ALL_ON)
        `uvm_field_int(seconds , UVM_ALL_ON)

    `uvm_object_utils_end

    rand bit        reset;

         bit [5:0]  hours;
         bit [5:0]  minutes;
         bit [5:0]  seconds;

    function new(string name = "dut_xtn");
        super.new(name);
    endfunction

endclass
