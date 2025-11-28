vlib work
vdel -lib ./work -all
vlib work
 
vlog *.v ./TESTBENCH/*.v  
  

vsim -batch -do sim.cmd  work.DA_VINCI_TB -GTB_NAME="fibonacci.dat"             -GMEM_DUMP="fibonacci_mem_dump.dat"                -GMEM_HI="'h0100000f" -GMEM_LO="'h01000000"
vsim -batch -do sim.cmd  work.DA_VINCI_TB -GTB_NAME="RevFib.dat"                -GMEM_DUMP="RevFib_mem_dump.dat"                   -GMEM_HI="'h03ffffff" -GMEM_LO="'h03fffff0"
vsim -batch -do sim.cmd  work.DA_VINCI_TB -GTB_NAME="CS147_SP17_HW01_02.dat"    -GMEM_DUMP="CS147_SP17_HW01_02_mem_dump.dat"       -GMEM_HI="'h0100800A" -GMEM_LO="'h01008000"
vsim -batch -do sim.cmd  work.DA_VINCI_TB -GTB_NAME="CS147_FL15_HW01_02.dat"    -GMEM_DUMP="CS147_FL15_HW01_02_mem_dump.dat"       -GMEM_HI="'h03ffffff" -GMEM_LO="'h03fffff6"
vsim -batch -do sim.cmd  work.DA_VINCI_TB -GTB_NAME="CS147_SP15_HW01_02.dat"    -GMEM_DUMP="CS147_SP15_HW01_02_mem_dump_01.dat"    -GMEM_HI="'h01008005" -GMEM_LO="'h01008000"
vsim -batch -do sim.cmd  work.DA_VINCI_TB -GTB_NAME="CS147_SP15_HW01_02.dat"    -GMEM_DUMP="CS147_SP15_HW01_02_mem_dump_02.dat"    -GMEM_HI="'h03ffffff" -GMEM_LO="'h03fffffA"

FC .\OUTPUT\CS147_FL15_HW01_02_mem_dump.dat    .\GOLDEN\CS147_FL15_HW01_02_mem_dump.dat.golden
FC .\OUTPUT\CS147_SP15_HW01_02_mem_dump_01.dat .\GOLDEN\CS147_SP15_HW01_02_mem_dump_01.dat.golden 
FC .\OUTPUT\CS147_SP15_HW01_02_mem_dump_02.dat .\GOLDEN\CS147_SP15_HW01_02_mem_dump_02.dat.golden
FC .\OUTPUT\CS147_SP17_HW01_02_mem_dump.dat    .\GOLDEN\CS147_SP17_HW01_02_mem_dump.dat.golden
FC .\OUTPUT\fibonacci_mem_dump.dat             .\GOLDEN\fibonacci_mem_dump.dat.golden 
FC .\OUTPUT\RevFib_mem_dump.dat                .\GOLDEN\RevFib_mem_dump.dat.golden 


PAUSE