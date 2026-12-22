read_liberty sky130.lib
read_verilog DESIGN_net.v
link_design DESIGN
create_clock -name clk -period 10 [get_ports clk]
set_input_delay 0 -clock clk [delete_from_list [all_inputs] [get_ports clk]]
set_output_delay 0 -clock clk [all_outputs]
report_worst_slack -max
report_worst_slack -min
set_power_activity -input -activity 0.5
report_power
exit
