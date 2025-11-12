vlog list.svh
vopt top +cover=fcbest -o 1WR_1RD
vsim -coverage 1WR_1RD +test_name=1WR_1RD 
coverage save -onexit 1WR_1RD.ucdb
do exclusion.do
add wave -position -insertpoint sim:/top/pif/*
run -all
