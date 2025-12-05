library verilog;
use verilog.vl_types.all;
entity Processador is
    port(
        resultadoULA    : out    vl_logic_vector(3 downto 0);
        sinalZero       : out    vl_logic;
        clk             : in     vl_logic;
        reset           : in     vl_logic;
        confirmar       : in     vl_logic;
        display1        : out    vl_logic_vector(6 downto 0);
        display2        : out    vl_logic_vector(6 downto 0);
        display3        : out    vl_logic_vector(6 downto 0);
        display4        : out    vl_logic_vector(6 downto 0);
        habilitaEscrita : in     vl_logic;
        A_valor         : out    vl_logic_vector(3 downto 0);
        B_valor         : out    vl_logic_vector(3 downto 0)
    );
end Processador;
