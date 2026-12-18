//! @title FPGA Files List
//! @author Advance Digital Design - Ariel Pola
//! @date 10-10-2021
//! @version Unit03 - Mapeo de Arquitecturas Dedicadas
//! @brief Transmitter filter 
//! - PRBS generator with polyphase filters and block memory for save samples
//! - PRBS generator generates a bit per 8 clock cycles

`include "C:/Users/cruzt/Desktop/Facultad/Investigacion y Proyectos/Curso DDA/HDL/rtl2026/include/artyc_include.v"

`include "C:/Users/cruzt/Desktop/Facultad/Investigacion y Proyectos/Curso DDA/HDL/rtl2026/parallel_prbs_gen/prbsx.v"

`include "C:/Users/cruzt/Desktop/Facultad/Investigacion y Proyectos/Curso DDA/HDL/rtl2026/debug/bram.v"
`include "C:/Users/cruzt/Desktop/Facultad/Investigacion y Proyectos/Curso DDA/HDL/rtl2026/debug/ram_fsm.v"
`include "C:/Users/cruzt/Desktop/Facultad/Investigacion y Proyectos/Curso DDA/HDL/rtl2026/debug/ram_save.v"

`include "C:/Users/cruzt/Desktop/Facultad/Investigacion y Proyectos/Curso DDA/HDL/rtl2026/srrc/tx_fcsg.v"
`include "C:/Users/cruzt/Desktop/Facultad/Investigacion y Proyectos/Curso DDA/HDL/rtl2026/srrc/tx_srrc.v"
