onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group {TB signals} -color White /UART_RX_tb/CLK_tb
add wave -noupdate -expand -group {TB signals} /UART_RX_tb/RST_tb
add wave -noupdate -expand -group {TB signals} -color Gold /UART_RX_tb/RX_IN_tb
add wave -noupdate -expand -group {TB signals} /UART_RX_tb/PAR_EN_tb
add wave -noupdate -expand -group {TB signals} /UART_RX_tb/PAR_TYP_tb
add wave -noupdate -expand -group {TB signals} /UART_RX_tb/prescale_tb
add wave -noupdate -expand -group {TB signals} /UART_RX_tb/stp_err_tb
add wave -noupdate -expand -group {TB signals} /UART_RX_tb/par_err_tb
add wave -noupdate -expand -group {TB signals} /UART_RX_tb/strt_glitch_tb
add wave -noupdate -expand -group {TB signals} -color {Midnight Blue} /UART_RX_tb/data_valid_tb
add wave -noupdate -expand -group {TB signals} -color Magenta /UART_RX_tb/P_DATA_tb
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/strt_glitch
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/stp_err
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/par_err
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/enable
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/stp_en
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/deser_en
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/strt_chk_en
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/par_chk_en
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/data_sample_en
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/cur_state
add wave -noupdate -expand -group {FSM signals} /UART_RX_tb/DUT/U1/nxt_state
add wave -noupdate -color {Midnight Blue} /UART_RX_tb/DUT/U5/sampled_data
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {124827968 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 1
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {132142112 ps}
