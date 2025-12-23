vlib work
vlog ../rtl/async_fifo_8x8.v
vlog sim.v
vsim sim
add wave *
run -all
