#====================================================
# QuestaSim UVM Makefile
#====================================================

LIB = work

TOP = tb_top

VLOG = vlog
VSIM = vsim

UVM_TEST ?= positive_test


all: compile run

#----------------------------------------------------
# Library
#----------------------------------------------------

lib:
	vlib $(LIB)
	vmap work $(LIB)

#----------------------------------------------------
# Compile
#----------------------------------------------------

compile: lib

	$(VLOG) +incdir+../agent_top \
	        +incdir+../tb \
	        +incdir+../test \
	        ../rtl/digital_watch.v \
	        ../tb/dut_if.sv \
	        ../tb/dut_assertions.sv \
	        ../tb/dut_pkg.sv \
	        ../tb/tb_top.sv

#----------------------------------------------------
# Run
#----------------------------------------------------

run:
	$(VSIM) -c $(TOP) \
	        +UVM_TESTNAME=$(UVM_TEST) \
	        -do "run -all; quit"

#----------------------------------------------------
# Predefined Tests
#----------------------------------------------------

pos:
	$(MAKE) run UVM_TEST=positive_test

neg:
	$(MAKE) run UVM_TEST=negative_test

corner:
	$(MAKE) run UVM_TEST=corner_test

#----------------------------------------------------
# Clean
#----------------------------------------------------

clean:
	rm -rf work transcript vsim.wlf