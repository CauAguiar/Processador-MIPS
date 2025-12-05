transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/BancoRegistradores.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/resetar_registrador.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/Controle.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/ULA.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/Display7Segmentos.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/ROM.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/somador.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/mux6to4.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/PC.vhd}
vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/Processador.vhd}

vcom -93 -work work {D:/Arquivos HD/Documentos/GitHub/mips_arq1/arq2/tb_Processador.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cycloneii -L rtl_work -L work -voptargs="+acc"  tb_Processador

add wave *
view structure
view signals
run -all
