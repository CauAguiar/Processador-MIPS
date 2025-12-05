library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Declaração da entidade Controle com portas de entrada e saída
entity Controle is
     Port ( 
          clk : in  STD_LOGIC;       -- Porta de entrada para o sinal de clock
          sinal_in : in  STD_LOGIC;  -- Porta de entrada para o sinal de controle
          sinal_out : out STD_LOGIC  -- Porta de saída para o sinal de saída processado
      );
end entity;

-- Arquitetura 'subida' da entidade Controle
architecture subida of Controle is
    signal sinalQ : STD_LOGIC;  -- Sinal interno para armazenar o valor de sinal_in na borda de subida do clock
begin
  -- Processo sensível ao sinal de clock
  process(clk)
  begin
        -- Verifica se há uma borda de subida no sinal de clock
        if rising_edge(clk) then
            sinalQ <= sinal_in;  -- Armazena o valor de sinal_in em sinalQ na borda de subida do clock
        end if;
  end process;

  -- Atribuição do sinal de saída
  -- sinal_out é o resultado da operação lógica (not sinal_in) and sinalQ
  sinal_out <= (not sinal_in) and sinalQ;            
end architecture subida;