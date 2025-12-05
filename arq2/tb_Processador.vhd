library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Processador is
end tb_Processador;

architecture Behavioral of tb_Processador is
    signal resultadoULA   : STD_LOGIC_VECTOR(3 downto 0);
    signal sinalZero      : STD_LOGIC;
    signal clk            : STD_LOGIC := '0';
    signal reset          : STD_LOGIC := '1';
    signal confirmar       : STD_LOGIC := '0';
    signal display1        : STD_LOGIC_VECTOR(6 downto 0);
    signal display2        : STD_LOGIC_VECTOR(6 downto 0);
    signal display3        : STD_LOGIC_VECTOR(6 downto 0);
    signal display4        : STD_LOGIC_VECTOR(6 downto 0);
    signal habilitaEscrita : STD_LOGIC := '0';
    constant clk_period : time := 10 ns;

begin
    -- Instância do DUT
    uut: entity work.Processador
        Port map (
            resultadoULA   => resultadoULA,
            sinalZero      => sinalZero,
            clk            => clk,
            reset          => reset,
            confirmar       => confirmar,
            display1        => display1,
            display2        => display2,
            display3        => display3,
            display4        => display4,
            habilitaEscrita => habilitaEscrita
        );

    -- Gerador de clock
    clk_process : process
    begin
        clk <= '0';
        wait for clk_period / 2;
        clk <= '1';
        wait for clk_period / 2;
    end process;

    -- Processo de estímulo
    stimulus_process : process
    begin
        reset <= '1';
        wait for clk_period * 2;

        confirmar <= '1';
        habilitaEscrita <= '1';
        wait for clk_period * 4;


        wait;
    end process;

end Behavioral;
