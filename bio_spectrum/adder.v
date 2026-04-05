# Compile the design into a simulation file
iverilog -o sim_result adder.v adder_tb.v

# Run the simulation (this creates a .vcd file with your waveforms)
vvp sim_result

