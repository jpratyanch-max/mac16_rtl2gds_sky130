#!/bin/bash
TOP=$1; ADDER=$2; D=$3
KS=""; [ "$ADDER" = "ks" ] && KS="synth -top $TOP -run :fine; techmap -map +/techmap.v -map ./kogge-stone.v; synth -top $TOP -run fine:;"
[ "$ADDER" = "rca" ] && KS="synth -top $TOP;"
ABC="abc -liberty sky130.lib"; [ "$D" != "0" ] && ABC="abc -D $D -liberty sky130.lib"
yosys -p "read_verilog $TOP.v; $KS dfflibmap -liberty sky130.lib; $ABC; opt_clean; stat -liberty sky130.lib; write_verilog -noattr ${TOP}_net.v" > ${TOP}_synth.log
AREA=$(grep "Chip area" ${TOP}_synth.log | tail -1 | awk '{print $NF}')
sed "s/mac_np/$TOP/g" sta_np.tcl > tmp.tcl; sta tmp.tcl > ${TOP}_sta.log
ARR=$(grep "data arrival time" ${TOP}_sta.log | head -1 | awk '{print $1}')
echo "$TOP  adder=$ADDER  D=$D  area=$AREA  arrival=$ARR ns"
