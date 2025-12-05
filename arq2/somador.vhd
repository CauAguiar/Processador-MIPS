library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all; 

-- Declaração da entidade 'somador'
entity somador is
    Port (
        clk : in std_logic;  -- Sinal de clock de entrada (não está sendo utilizado no código atual)
        sinal_in : in std_logic_vector (7 downto 0);  -- Sinal de entrada de 8 bits
        sinal_out : out std_logic_vector (7 downto 0)  -- Sinal de saída de 8 bits
    );
end entity;

-- Arquitetura que define o funcionamento interno do somador
architecture soma of somador is
	begin
		 -- A operação a seguir converte o sinal de entrada para tipo 'unsigned', soma 4 a esse valor,
		 -- e depois converte o resultado de volta para tipo 'std_logic_vector' para atribuição a 'sinal_out'
		 sinal_out <= std_logic_vector(unsigned(sinal_in) + 4);
end architecture;
