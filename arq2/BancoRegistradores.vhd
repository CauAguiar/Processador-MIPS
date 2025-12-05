library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Entidade BancoRegistradores
entity BancoRegistradores is
    port(
        clk         : in  std_logic;                   -- Sinal de clock
        enderecoA   : in  std_logic_vector(4 downto 0); -- Endereço para a saída A
        enderecoB   : in  std_logic_vector(4 downto 0); -- Endereço para a saída B
        enderecoEscrita : in  std_logic_vector(4 downto 0); -- Endereço para escrita
        dadoEscrito : in  std_logic_vector(4 downto 0); -- Dado a ser escrito
        habilitaEscrita : in  std_logic := '0';         -- Sinal de habilitação para escrita
        saidaA      : out std_logic_vector(4 downto 0); -- Dado de saída A
        saidaB      : out std_logic_vector(4 downto 0)  -- Dado de saída B
    );
end entity BancoRegistradores;

-- Arquitetura Comportamental dos BancoRegistradores
architecture Comportamental of BancoRegistradores is

    -- Tipo para palavras de 5 bits
    subtype Palavra5Bits is std_logic_vector(4 downto 0);
    
    -- Tipo para a memória
    type Memoria is array(31 downto 0) of Palavra5Bits;
    
    -- Função para inicializar a memória
    function InicializaMemoria return Memoria is
        variable memoria_inicial : Memoria := (others => (others => '0'));
    begin
        memoria_inicial(1) := "00001"; 
        memoria_inicial(2) := "00010"; 
        memoria_inicial(3) := "00011";
        memoria_inicial(4) := "00100";
        memoria_inicial(5) := "00101";
        memoria_inicial(6) := "00110";
        memoria_inicial(7) := "00111";
        return memoria_inicial;
    end InicializaMemoria;

    -- Sinal para a memória
    signal memoria_registradores : Memoria := InicializaMemoria;

begin

    -- Processo de escrita na memória
    process(clk) is
    begin
        if rising_edge(clk) then
            if habilitaEscrita = '1' then
                memoria_registradores(to_integer(unsigned(enderecoEscrita))) <= dadoEscrito;
            end if;
        end if;
    end process;

    -- Processo de leitura da memória
    process(enderecoA, enderecoB, memoria_registradores) is
    begin
        if unsigned(enderecoA) = 0 then
            saidaA <= (others => '0');
        else
            saidaA <= memoria_registradores(to_integer(unsigned(enderecoA)));
        end if;
        
        if unsigned(enderecoB) = 0 then
            saidaB <= (others => '0');
        else
            saidaB <= memoria_registradores(to_integer(unsigned(enderecoB)));
        end if;
    end process;

end architecture Comportamental;
