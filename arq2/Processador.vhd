library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Declaração da entidade Processador com suas portas de entrada e saída
entity Processador is
    Port (
        resultadoULA   : out STD_LOGIC_VECTOR(3 downto 0); -- Resultado da ULA
        sinalZero      : out STD_LOGIC; -- Sinal de zero da ULA
        clk            : in  STD_LOGIC; -- Sinal de clock
        reset          : in  STD_LOGIC; -- Sinal de reset
        confirmar       : in  STD_LOGIC; -- Sinal de confirmar
        display1        : out STD_LOGIC_VECTOR(6 downto 0); -- Segmentos do display 1
        display2        : out STD_LOGIC_VECTOR(6 downto 0); -- Segmentos do display 2
        display3        : out STD_LOGIC_VECTOR(6 downto 0); -- Segmentos do display 3
        display4        : out STD_LOGIC_VECTOR(6 downto 0); -- Segmentos do display 4
        habilitaEscrita : in  STD_LOGIC; -- Sinal para habilitar escrita
		  A_valor : out STD_LOGIC_VECTOR(3 downto 0); --Sinal para verificar o valor do primeiro registrador
		  B_valor : out STD_LOGIC_VECTOR(3 downto 0) --Sinal para verificar o valor do segundo registrador
    );
end Processador;

-- Arquitetura comportamental do processador
architecture Comportamental of Processador is
    -- Declaração de sinais internos
    signal seletor         : STD_LOGIC_VECTOR(1 downto 0); -- Sinal para seleção
    signal valorFuncao     : STD_LOGIC_VECTOR(3 downto 0); -- Valor da função
    signal sinalClock      : STD_LOGIC; -- Sinal de clock gerado pelo controle
    signal dadosULA        : STD_LOGIC_VECTOR(4 downto 0); -- Dados da ULA
    signal sinalReset      : STD_LOGIC; -- Sinal de reset

    signal enderecoPC      : STD_LOGIC_VECTOR(7 downto 0); -- Endereço da PC
    signal dadosROM        : STD_LOGIC_VECTOR(31 downto 0); -- Dados da ROM
    signal dadosRegA       : STD_LOGIC_VECTOR(4 downto 0); -- Dados do registrador A
    signal dadosRegB       : STD_LOGIC_VECTOR(4 downto 0); -- Dados do registrador B
    signal sinal_resultadoULA    : STD_LOGIC_VECTOR(4 downto 0); -- Resultado da ULA
	 signal confirmar_temp : STD_LOGIC;
    
begin
	confirmar_temp <= (not confirmar);
	
    -- Instância do módulo de controle
    controle_inst: entity work.Controle 
        Port map (
            clk => clk, 
            sinal_in => confirmar_temp, 
            sinal_out => sinalClock
        );

    -- Conexão do resultado da ULA
    resultadoULA <= dadosULA(3 downto 0);

    -- Instância do módulo de PC (Contador de Programa)
    pc_inst: entity work.PC
        Port map(
            clk => sinalClock,
            reset => reset,
            proxima_instrucao => enderecoPC
        );

    -- Instância do módulo ROM
    rom_inst: entity work.ROM 
        Port map(
            clk => sinalClock,
            endereco => enderecoPC,
            dado_saida => dadosROM
        );

    -- Instância do módulo Banco de Registradores
    banco_de_registradores_inst: entity work.BancoRegistradores
        Port map(
            clk => sinalClock,
            enderecoA => dadosROM(25 downto 21),
            enderecoB => dadosROM(20 downto 16),
            enderecoEscrita => dadosROM(15 downto 11),
            dadoEscrito => dadosULA,
            habilitaEscrita => habilitaEscrita,
            saidaA => dadosRegA,
            saidaB => dadosRegB
        );

    -- Instância da ULA (Unidade Lógica e Aritmética)
    ula_inst: entity work.ULA
        Port map (
            A => dadosRegA,
            B => dadosRegB,
            SEL => dadosROM(5 downto 0),
            RESULT => dadosULA,
            Zero => sinalZero
        );
		  
	 A_valor <= dadosRegA(3 downto 0);
	 B_valor <=dadosRegB(3 downto 0);

    -- Conexão dos dados da ULA para o sinal de 7 bits
    dadosULA <= dadosULA;

    -- Instância do módulo multiplexador 6 para 4
    mux_inst: entity work.mux6to4
        Port map (
            sel => dadosROM(5 downto 0),
            saida => valorFuncao
        );

    -- Instâncias dos Displays de 7 Segmentos
    display1_inst: entity work.Display7Segmentos
        Port map (
            clk => clk,
            reset => reset,
            value => dadosULA(3 downto 0),
            seg => display1
        ); -- Exibe o resultado da ULA

    display2_inst: entity work.Display7Segmentos
        Port map (
            clk => clk,
            reset => reset,
            value => valorFuncao,
            seg => display2
        ); -- Exibe o valor da função

    display3_inst: entity work.Display7Segmentos
        Port map (
            clk => clk,
            reset => reset,
            value => dadosROM(24 downto 21),
            seg => display3
        ); -- Exibe o conteúdo do registrador A

    display4_inst: entity work.Display7Segmentos
        Port map (
            clk => clk,
            reset => reset,
            value => dadosROM(19 downto 16),
            seg => display4
        ); -- Exibe o conteúdo do registrador B

end Comportamental;
