###############################################################################
########################### Setup #############################################
###############################################################################

set synopsys_auto_setup true

# SVF generated from Design Compiler
set_svf "/home/ICer/Project/UART_TX/syn/Top_TX.svf"

###############################################################################
################# Refrence container ##########################################
###############################################################################

# Read RTL files
read_verilog -container Ref "/home/ICer/Project/UART_TX/rtl/FSM_TX.v"
read_verilog -container Ref "/home/ICer/Project/UART_TX/rtl/MUX_TX.v"
read_verilog -container Ref "/home/ICer/Project/UART_TX/rtl/serializer_TX.v"
read_verilog -container Ref "/home/ICer/Project/UART_TX/rtl/TOP_TX.v"
read_verilog -container Ref "/home/ICer/Project/UART_TX/rtl/Parity_Calc_TX.v"

# Read std cells library
read_db -container Ref "/home/ICer/Project/UART_TX/std_cells/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"

# Set top design
set_top Top_TX

# Check loaded designs
report_designs

# Set reference design
set_reference_design Top_TX

###############################################################################
################# Implemintation container ####################################
###############################################################################

# Read synthesized netlist
read_verilog -netlist -container Imp "/home/ICer/Project/UART_TX/syn/Top_TX_netlist.v"

# Read std cells library
read_db -container Imp "/home/ICer/Project/UART_TX/std_cells/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"

# Set top design
set_top Top_TX

# Check loaded designs
report_designs

# Set implementation design
set_implementation_design Top_TX

###############################################################################
############################ Matching #########################################
###############################################################################

match

###############################################################################
######################### Run Verification ####################################
###############################################################################

set successful [verify]

if {!$successful} {
    diagnose
    analyze_points -failing
}

###############################################################################
########################### Reporting #########################################
###############################################################################

report_unmatched_points > "unmatched_points.rpt"
report_failing_points   > "failing_points.rpt"
report_passing_points   > "passing_points.rpt"
report_aborted_points   > "aborted_points.rpt"

exit
