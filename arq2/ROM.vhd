library IEEE;
use IEEE.std_logic_1164.all;
use ieee.numeric_std.all;

-- Entidade ROM
entity ROM IS
    Port ( 
        clk      : IN  STD_LOGIC;                    -- Clock
        endereco : IN  STD_LOGIC_VECTOR (7 DOWNTO 0); -- Endereço de 8 bits
        dado_saida : OUT STD_LOGIC_VECTOR (31 DOWNTO 0) -- Dado de saída de 32 bits
    );
end entity ROM;

-- Arquitetura assíncrona da ROM
architecture dados OF ROM IS
    -- Tipo para bloco de memória
    type bloco_memoria IS ARRAY(0 TO 63) OF std_logic_vector(31 DOWNTO 0);

    -- Sinal para a memória ROM
    signal memoria_ROM : bloco_memoria;

    -- Atributo para o arquivo de inicialização da ROM
    attribute ram_init_file : string;
    attribute ram_init_file of memoria_ROM : signal is "instrucoes.mif";

    -- Sinal para o endereço local
    signal endereco_local : std_logic_vector(5 downto 0);

begin
    -- Atribuição do endereço local
    endereco_local <= endereco(7 downto 2);

    -- Atribuição do dado de saída
    dado_saida <= memoria_ROM(to_integer(unsigned(endereco_local)));
end architecture dados;
