library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Declaração da entidade Display7Segmentos com suas portas de entrada e saí­da
entity Display7Segmentos is
    Port (
        clk : in STD_LOGIC; -- Sinal de clock
        reset : in STD_LOGIC; -- Sinal de reset
        value : in STD_LOGIC_VECTOR(3 downto 0); -- Valor de 4 bits a ser exibido
        seg : out STD_LOGIC_VECTOR(6 downto 0) -- Sinais para os segmentos do display
    );
end Display7Segmentos;

-- Arquitetura comportamental da entidade Display7Segmentos
architecture Behavioral of Display7Segmentos is
begin
    -- Processo sensí­vel ao clock e reset
    process(clk, reset)
    begin
        if reset = '0' then
            seg <= "1000000"; -- Se reset for ativado, exibir '0' no display
        elsif rising_edge(clk) then
            -- Seleção do valor a ser exibido com base no valor de entrada
            case value is
                when "0000" => seg <= "1000000"; -- 0
                when "0001" => seg <= "1111001"; -- 1
                when "0010" => seg <= "0100100"; -- 2
                when "0011" => seg <= "0110000"; -- 3
                when "0100" => seg <= "0011001"; -- 4
                when "0101" => seg <= "0010010"; -- 5
                when "0110" => seg <= "0000010"; -- 6
                when "0111" => seg <= "1111000"; -- 7
                when "1000" => seg <= "0000000"; -- 8
                when "1001" => seg <= "0010000"; -- 9 
                when "1010" => seg <= "0001000"; -- A
                when "1011" => seg <= "0000011"; -- B
                when "1100" => seg <= "1000110"; -- C
                when "1101" => seg <= "0100001"; -- D
                when "1110" => seg <= "0000110"; -- E
                when "1111" => seg <= "0001110"; -- F
                when others => seg <= (others => 'X'); -- Caso não esperado
            end case;
        end if;
    end process;
end Behavioral;
