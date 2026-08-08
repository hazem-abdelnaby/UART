onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group {TB Sgnals} -color Magenta /UART_TX_tb/CLK_tb
add wave -noupdate -expand -group {TB Sgnals} -color {Medium Blue} /UART_TX_tb/RST_tb
add wave -noupdate -expand -group {TB Sgnals} -color Yellow /UART_TX_tb/Data_Valid_tb
add wave -noupdate -expand -group {TB Sgnals} /UART_TX_tb/PAR_TYP_tb
add wave -noupdate -expand -group {TB Sgnals} /UART_TX_tb/PAR_EN_tb
add wave -noupdate -expand -group {TB Sgnals} /UART_TX_tb/P_DATA_tb
add wave -noupdate -expand -group {TB Sgnals} /UART_TX_tb/TX_OUT_tb
add wave -noupdate -expand -group {TB Sgnals} /UART_TX_tb/busy_tb
add wave -noupdate -expand -group {Signals} -color Yellow /UART_TX_tb/DUT/U1/Data_Valid
add wave -noupdate -expand -group {Signals} /UART_TX_tb/DUT/U1/ser_en
add wave -noupdate -expand -group {Signals} /UART_TX_tb/DUT/U1/ser_done
add wave -noupdate -expand -group {Signals} -color Cyan /UART_TX_tb/DUT/U1/busy
add wave -noupdate -expand -group {Signals} -color Red /UART_TX_tb/DUT/U3/TX_OUT
add wave -noupdate -expand -group {Signals} -color Magenta /UART_TX_tb/DUT/U1/CLK
add wave -noupdate -expand -group {Signals} -color {Medium Blue} /UART_TX_tb/DUT/U1/RST
add wave -noupdate -expand -group {Signals} /UART_TX_tb/DUT/U4/PAR_TYP
add wave -noupdate -expand -group {Signals} /UART_TX_tb/DUT/U1/PAR_EN
add wave -noupdate -expand -group {Signals} -radix symbolic /UART_TX_tb/DUT/U1/cur_state
add wave -noupdate -expand -group {Signals} /UART_TX_tb/DUT/U1/next_state
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {340214 ps} 0}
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
WaveRestoreZoom {0 ps} {811125 ps}
