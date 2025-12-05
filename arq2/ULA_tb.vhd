library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ULA_tb is
end ULA_tb;

architecture Behavioral of ULA_tb is
    signal A : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal B : STD_LOGIC_VECTOR(4 downto 0) := (others => '0');
    signal SEL : STD_LOGIC_VECTOR(5 downto 0) := (others => '0');
    signal RESULT : STD_LOGIC_VECTOR(5 downto 0);
    signal Zero : STD_LOGIC;
begin
    -- Instância da ULA
    uut: entity work.ULA
        port map (
            A => A,
            B => B,
            SEL => SEL,
            RESULT => RESULT,
            Zero => Zero
        );

    -- Processo de estímulo
    stim_proc: process
    begin
        -- Teste da operação ADD
        A <= "00101"; -- 5
        B <= "00011"; -- 3
        SEL <= "100000"; -- ADD
        wait for 10 ns;

        -- Teste da operação SUB
        SEL <= "100010"; -- SUB
        wait for 10 ns;

        -- Teste da operação AND
        SEL <= "110000"; -- AND
        wait for 10 ns;

        -- Teste da operação OR
        SEL <= "000011"; -- OR
        wait for 10 ns;

        -- Fim do teste
        wait;
    end process;
end Behavioral;
