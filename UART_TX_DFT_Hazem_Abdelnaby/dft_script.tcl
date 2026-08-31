
########################### Define Top Module ############################
                                                   
set top_module Top_TX

##################### Define Working Library Directory ######################
                                                   
define_design_lib work -path ./work

################## Design Compiler Library Files #setup ######################

lappend search_path /home/ICer/Assigments/Ass_DFT_1.0/std_cells
lappend search_path /home/ICer/Assigments/Ass_DFT_1.0/rtl

set SSLIB "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

## Standard Cell libraries 
set target_library [list $SSLIB $TTLIB $FFLIB]

## Standard Cell & Hard Macros libraries 
set link_library [list * $SSLIB $TTLIB $FFLIB]  

#echo "###############################################"
#echo "############# Reading RTL Files  ##############"
#echo "###############################################"

#UART_TX Files
read_file -format verilog FSM_TX.v
read_file -format verilog MUX_TX.v
read_file -format verilog Parity_Calc_TX.v
read_file -format verilog serializer_TX.v
read_file -format verilog TOP_TX.v
read_file -format verilog MUX_2X1.v 


###################### Defining toplevel ###################################

current_design $top_module

#################### Liniking All The Design Parts #########################
puts "###############################################"
puts "######## Liniking All The Design Parts ########"
puts "###############################################"

link 

#################### Liniking All The Design Parts #########################
puts "###############################################"
puts "######## checking design consistency ##########"
puts "###############################################"

check_design

############################### Path groups ################################
puts "###############################################"
puts "################ Path groups ##################"
puts "###############################################"

group_path -name INREG -from [all_inputs]
group_path -name REGOUT -to [all_outputs]
group_path -name INOUT -from [all_inputs] -to [all_outputs]

#################### Define Design Constraints #########################
puts "###############################################"
puts "############ Design Constraints #### ##########"
puts "###############################################"

source -echo ./cons.tcl

###################### Mapping and optimization ########################
puts "###############################################"
puts "########## Mapping & Optimization #############"
puts "###############################################"

compile -scan -map_effort high

#############################################################################
# Write out Design after initial compile
#############################################################################
set_scan_configuration -max_length 100

set_dft_signal -view existing_dft -type ScanClock -port [get_ports scan_clk] -timing {45 55}
set_dft_signal -port [get_ports scan_rst] -type Reset  	   -view existing_dft -active_state 0
set_dft_signal -port [get_ports test_mode] -type Constant  -view existing_dft -active_state 1
set_dft_signal -port [get_ports test_mode] -type TestMode  -view spec 	      -active_state 1
set_dft_signal -port [get_ports SE] -type ScanEnable  	   -view spec         -active_state 1 -usage scan
set_dft_signal -port [get_ports SI] -type ScanDataIn       -view spec 
set_dft_signal -port [get_ports SO] -type ScanDataOut      -view spec


report_dft_signal > ports.rpt


create_test_protocol




dft_drc -verbose




preview_dft -show scan_summary




insert_dft



compile -scan -incremental

write_file -format verilog -hierarchy -output "Top_TX_netlist.v"



dft_drc -verbose -coverage_estimate




################# reporting #######################
report_area -hierarchy > area.rpt
report_power -hierarchy > power.rpt
report_timing -max_paths 100 -delay_type max > setup.rpt
report_timing -max_paths 100 -delay_type min > hold.rpt
report_clock -attributes > clocks.rpt	
dft_drc -coverage_estimate > dft_drc_post_dft.rpt






################# starting graphical user interface #######################

#gui_start

exit	
