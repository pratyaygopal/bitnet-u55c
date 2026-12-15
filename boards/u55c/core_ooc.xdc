# The surrounding platform must supply this clock and synchronous reset.
# OOC timing does not establish board timing closure or shell timing.
create_clock -name core_clk -period 5.000 [get_ports clk]
