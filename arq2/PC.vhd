library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all; 

-- Declaração da entidade 'PC'
entity PC is
    Port (
        clk: in std_logic;  -- Sinal de clock de entrada
        reset: in std_logic;  -- Sinal de reset de entrada
        proxima_instrucao: buffer std_logic_vector(7 downto 0)  -- Sinal de saída e de entrada (buffer) de 8 bits
    );
end entity;

-- Arquitetura que define o funcionamento interno do PC (Program Counter)
architecture programcounter of PC is

    -- Declaração de sinais internos para conectar componentes
    signal entrada, somar : std_logic_vector(7 downto 0);

begin

    -- Conecta o sinal 'proxima_instrucao' ao sinal interno 'entrada'
    entrada <= proxima_instrucao;

    -- Instancia o componente 'somador'
    somador_inst: entity work.somador
        Port map(
            clk => clk,  -- Conecta o sinal de clock do componente 'somador' ao sinal de clock externo
            sinal_in => entrada,  -- Conecta o sinal de entrada do componente 'somador' ao sinal interno 'entrada'
            sinal_out => somar  -- Conecta o sinal de saída do componente 'somador' ao sinal interno 'somar'
        );
        
    -- Instancia o componente 'resetar_registrador'
    reg_inst: entity work.resetar_registrador
        Port map(
            clk => clk,  -- Conecta o sinal de clock do componente 'resetar_registrador' ao sinal de clock externo
            reset => reset,  -- Conecta o sinal de reset do componente 'resetar_registrador' ao sinal de reset externo
            sinal_in => somar,  -- Conecta o sinal de entrada do componente 'resetar_registrador' ao sinal interno 'somar'
            sinal_out => proxima_instrucao  -- Conecta o sinal de saída do componente 'resetar_registrador' ao sinal 'proxima_instrucao'
        );
      
end architecture;
