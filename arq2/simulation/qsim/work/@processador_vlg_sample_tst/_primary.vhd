library verilog;
use verilog.vl_types.all;
entity Processador_vlg_sample_tst is
    port(
        clk             : in     vl_logic;
        confirmar       : in     vl_logic;
        habilitaEscrita : in     vl_logic;
        reset           : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end Processador_vlg_sample_tst;
