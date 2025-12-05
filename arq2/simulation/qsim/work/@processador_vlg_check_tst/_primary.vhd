library verilog;
use verilog.vl_types.all;
entity Processador_vlg_check_tst is
    port(
        A_valor         : in     vl_logic_vector(3 downto 0);
        B_valor         : in     vl_logic_vector(3 downto 0);
        display1        : in     vl_logic_vector(6 downto 0);
        display2        : in     vl_logic_vector(6 downto 0);
        display3        : in     vl_logic_vector(6 downto 0);
        display4        : in     vl_logic_vector(6 downto 0);
        resultadoULA    : in     vl_logic_vector(3 downto 0);
        sinalZero       : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end Processador_vlg_check_tst;
