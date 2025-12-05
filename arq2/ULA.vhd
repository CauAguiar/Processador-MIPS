library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Declaração da entidade ULA, definindo a interface da unidade lógica e aritmética
entity ULA is
    Port (
        A : in STD_LOGIC_VECTOR(4 downto 0);   -- Entrada A, vetor de 4 bits
        B : in STD_LOGIC_VECTOR(4 downto 0);   -- Entrada B, vetor de 4 bits
        SEL : in STD_LOGIC_VECTOR(5 downto 0); -- Sinal de seleção, vetor de 2 bits
        RESULT : out STD_LOGIC_VECTOR(4 downto 0); -- Saída RESULT, vetor de 4 bits
        Zero : out STD_LOGIC                  -- Sinal de saída Zero, 1 bit
    );
end ULA;

-- Arquitetura comportamental da ULA
architecture Behavioral of ULA is
begin
    -- Processo sensível às entradas A, B e SEL
    process(A, B, SEL)
        variable temp_result : STD_LOGIC_VECTOR(4 downto 0); -- Variável temporária para armazenar o resultado
        constant zero_value : STD_LOGIC_VECTOR(3 downto 0) := (others => '0'); -- Constante zero_value para comparação
    begin
        -- Estrutura de seleção para determinar a operação com base em SEL
        case SEL is
            when "100000" => -- Operação de adição (ADD)
                temp_result := (A) + (B); -- Soma A e B
                RESULT <= std_logic_vector(temp_result); -- Atualiza RESULT com o resultado da operação
            when "100010" => -- Operação de subtração (SUB)
                temp_result := (A) - (B); -- Subtrai B de A
                RESULT <= std_logic_vector(temp_result); -- Atualiza RESULT com o resultado da operação
            when "110000" => -- Operação lógica AND
                temp_result := (A) and (B); -- Realiza AND bit a bit entre A e B
                RESULT <= (A) and (B); -- Atualiza RESULT com o resultado da operação
            when "000011" => -- Operação lógica OR
                temp_result := (A) or (B); -- Realiza OR bit a bit entre A e B
                RESULT <= (A) or (B); -- Atualiza RESULT com o resultado da operação
            when others =>
                temp_result := (others => '0'); -- Em caso de seleção inválida, define temp_result como zero
        end case;

        -- Atualiza a saída RESULT com o valor de temp_result
        RESULT <= temp_result;

        -- Atualiza o sinal Zero
        if temp_result = zero_value then
            Zero <= '1'; -- Define Zero como '1' se temp_result for igual a zero_value
        else
            Zero <= '0'; -- Define Zero como '0' caso contrário
        end if;

    end process;
end Behavioral;

