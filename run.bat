vlib work
vdel -lib ./work -all
vlib work
 
vlog *.v ./TESTBENCH/*.v  
  
vsim -batch -do sim.cmd  work.DA_VINCI_TB_RST
 
FC .\OUTPUT\CS147_FL15_HW01_02_mem_dump.dat    .\GOLDEN\CS147_FL15_HW01_02_mem_dump.dat.golden
FC .\OUTPUT\CS147_SP15_HW01_02_mem_dump_01.dat .\GOLDEN\CS147_SP15_HW01_02_mem_dump_01.dat.golden 
FC .\OUTPUT\CS147_SP15_HW01_02_mem_dump_02.dat .\GOLDEN\CS147_SP15_HW01_02_mem_dump_02.dat.golden
FC .\OUTPUT\CS147_SP17_HW01_02_mem_dump.dat    .\GOLDEN\CS147_SP17_HW01_02_mem_dump.dat.golden
FC .\OUTPUT\fibonacci_mem_dump.dat             .\GOLDEN\fibonacci_mem_dump.dat.golden 
FC .\OUTPUT\RevFib_mem_dump.dat                .\GOLDEN\RevFib_mem_dump.dat.golden 

PAUSE