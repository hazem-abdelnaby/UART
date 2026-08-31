
# Constraints
# ----------------------------------------------------------------------------
#
# 1. Master Clock Definitions
#
# 2. Generated Clock Definitions
#
# 3. Clock Uncertainties
#
# 4. Clock Latencies 
#
# 5. Clock Relationships
#
# 6. set input/output delay on ports
#
# 7. Driving cells
#
# 8. Output load

####################################################################################
           #########################################################
                  #### Section 1 : Clock Definition ####
           #########################################################
#################################################################################### 
# 1. Master Clock Definitions 
# 2. Generated Clock Definitions
# 3. Clock Latencies
# 4. Clock Uncertainties
# 4. Clock Transitions
####################################################################################



set CLK_NAME CLK
set CLK_PER [expr (1/(115.2*pow(10,3)))*pow(10,9)]
set CLK_SETUP_SKEW 0.25
set CLK_HOLD_SKEW 0.05
set CLK_LAT 0
set CLK_Transition 0.1


create_clock -period "$CLK_PER" -name "$CLK_NAME" [get_ports CLK]

set_clock_uncertainty -setup "$CLK_SETUP_SKEW" [get_clock "$CLK_NAME"]

set_clock_uncertainty -hold "$CLK_HOLD_SKEW" [get_clock "$CLK_NAME"]

set_clock_transition "$CLK_Transition" [get_clock "$CLK_NAME"]




set_dont_touch_network [get_ports CLK]


#scan_clk
set scan_clk_NAME scan_clk
set scan_clk_PER 1000
set scan_clk_SETUP_SKEW 0.025
set scan_clk_HOLD_SKEW 0.01
set scan_clk_LAT 0
set scan_clk_RISE 0.05
set scan_clk_FALL 0.05
set scan_clk_Transition 0.1





create_clock -period "$scan_clk_PER" -name "$scan_clk_NAME" [get_ports scan_clk]

set_clock_uncertainty -setup "$scan_clk_SETUP_SKEW" [get_clock "$scan_clk_NAME"]

set_clock_uncertainty -hold "$scan_clk_HOLD_SKEW" [get_clock "$scan_clk_NAME"]

set_clock_transition "$scan_clk_Transition" [get_clock "$scan_clk_NAME"]




set_dont_touch_network [get_ports scan_clk]
		   




		   
					  

####################################################################################
           #########################################################
                  #### Section 2 : Clocks Relationships ####
           #########################################################
####################################################################################


set_clock_groups -physically_exclusive -group {CLK} -group {scan_clk}

set_case_analysis 1 [get_ports test_mode]


####################################################################################
           #########################################################
             #### Section 3 : set input/output delay on ports ####
           #########################################################
####################################################################################
#functional mode 
set in_delay  [expr 0.3*$CLK_PER]
set out_delay [expr 0.3*$CLK_PER]
#Constrain Input Paths
set_input_delay "$in_delay" -clock "$CLK_NAME" [get_ports Data_Valid]
set_input_delay "$in_delay" -clock "$CLK_NAME" [get_ports P_DATA]
set_input_delay "$in_delay" -clock "$CLK_NAME" [get_ports PAR_EN]
set_input_delay "$in_delay" -clock "$CLK_NAME" [get_ports PAR_TYP]


#Constrain Output Paths
set_output_delay "$out_delay" -clock "$CLK_NAME" [get_ports TX_OUT]
set_output_delay "$out_delay" -clock "$CLK_NAME" [get_ports busy]




#DFT mode


set in_delay  [expr 0.3*$scan_clk_PER]
set out_delay [expr 0.3*$scan_clk_PER]


#Constrain Input Paths
set_input_delay "$in_delay" -clock "$scan_clk_NAME" [get_ports SI]
set_input_delay "$in_delay" -clock "$scan_clk_NAME" [get_ports SE]
set_input_delay "$in_delay" -clock "$CLK_NAME" [get_ports test_mode]


#Constrain Output Paths
set_output_delay "$out_delay" -clock "$scan_clk_NAME" [get_ports SO]

####################################################################################
           #########################################################
                  #### Section 4 : Driving cells ####
           #########################################################
####################################################################################

set_driving_cell -lib_cell BUFX2M -library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" [get_ports Data_Valid]
set_driving_cell -lib_cell BUFX2M -library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" [get_ports P_DATA]
set_driving_cell -lib_cell BUFX2M -library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" [get_ports PAR_EN]
set_driving_cell -lib_cell BUFX2M -library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" [get_ports PAR_TYP]

set_driving_cell -lib_cell BUFX2M -library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" [get_ports SI]
set_driving_cell -lib_cell BUFX2M -library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" [get_ports SE]
set_driving_cell -lib_cell BUFX2M -library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" [get_ports test_mode]



####################################################################################
           #########################################################
                  #### Section 5 : Output load ####
           #########################################################
####################################################################################

set_load 0.5 [get_ports TX_OUT]
set_load 0.5 [get_ports busy]


set_load 0.1 [get_ports SO]

####################################################################################
           #########################################################
                 #### Section 6 : Operating Condition ####
           #########################################################
####################################################################################

# Define the Worst Library for Max(#setup) analysis
# Define the Best Library for Min(hold) analysis


set_operating_conditions -max_library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" -max "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" \
			 -min_library "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" -min "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c"

####################################################################################
           #########################################################
                  #### Section 7 : wireload Model ####
           #########################################################
####################################################################################


####################################################################################
           #########################################################
                  #### Section 8 : multicycle path ####
           #########################################################
####################################################################################


