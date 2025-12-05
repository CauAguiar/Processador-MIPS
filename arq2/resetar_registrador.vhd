library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all; 

-- Declaração da entidade do registrador
entity resetar_registrador is
    Port (
        clk: in std_logic;  -- Sinal de clock de entrada
        reset: in std_logic;  -- Sinal de reset de entrada
        sinal_in : in std_logic_vector (7 downto 0);  -- Sinal de entrada de 8 bits
        sinal_out: out std_logic_vector(7 downto 0)  -- Sinal de saída de 8 bits
    );
end entity;

-- Arquitetura do registrador
architecture registrador of resetar_registrador is
begin

    -- Processo sensível aos sinais de clock e reset
    process (clk, reset)
    begin
        -- Se o sinal de reset estiver em nível baixo (ativo baixo)
        if (reset = '0') then
            -- Reseta a saída para zero
            sinal_out <= (others => '0');
        -- Caso contrário, se houver uma borda de subida no clock
        elsif (rising_edge(clk)) then
            -- Atualiza a saída com o valor da entrada
            sinal_out <= sinal_in;
        end if;
    end process;

end architecture;