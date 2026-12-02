@echo off
rem Supratheek-2025102064 : rebuild both FPGA projects and bitstreams (Vivado 2019.2), about 5 minutes
cd /d "%~dp0"
call C:\Xilinx\Vivado\2019.2\bin\vivado.bat -mode batch -nojournal -nolog -source build_fpga.tcl -tclargs cla4
call C:\Xilinx\Vivado\2019.2\bin\vivado.bat -mode batch -nojournal -nolog -source build_fpga.tcl -tclargs simd8
echo.
echo Projects are in this folder, bitstreams in ..\Bitstreams
pause
