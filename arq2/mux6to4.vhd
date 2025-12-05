library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Declaração da entidade 'mux6to4', que define o nome do componente e suas portas.
entity mux6to4 is
    Port (
        sel : in  STD_LOGIC_VECTOR (5 downto 0); -- Porta de entrada 'sel' de 6 bits.
        saida : out STD_LOGIC_VECTOR (3 downto 0) -- Porta de saída 'saida' de 4 bits.
    );
end mux6to4;

-- Arquitetura 'Behavioral' que define o comportamento do componente 'mux6to4'.
architecture Behavioral of mux6to4 is
begin
    -- Processo sensível ao sinal 'sel', ou seja, será executado sempre que 'sel' mudar.
    process(sel)
    begin
        -- Estrutura case para selecionar o valor de saída com base no valor de 'sel'.
        case sel is
            when "100000" => saida <= "0001"; -- Se 'sel' for "100000", a saída será "0001".
            when "100010" => saida <= "0010"; -- Se 'sel' for "100010", a saída será "0010".
            when "110000" => saida <= "0011"; -- Se 'sel' for "110000", a saída será "0011".
            when "000011" => saida <= "0100"; -- Se 'sel' for "000011", a saída será "0100".
            when others => saida <= "0000";  -- Para qualquer outro valor de 'sel', a saída será "0000".
        end case;
    end process;
end Behavioral;