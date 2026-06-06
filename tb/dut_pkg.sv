package dut_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    // Transaction

    `include "dut_xtn.sv"

    // Sequences

    `include "dut_seqs.sv"

    // Agent Configuration

    `include "dut_agent_config.sv"

    // Driver

    `include "dut_driver.sv"

    // Monitor

    `include "dut_monitor.sv"

    // Agent

    `include "dut_agent.sv"

    // Scoreboard

    `include "dut_scoreboard.sv"

    // Coverage

    `include "dut_coverage.sv"

    // Environment Configuration

    `include "env_config.sv"

    // Environment

    `include "env.sv"

    // Tests

    `include "test.sv"

endpackage
