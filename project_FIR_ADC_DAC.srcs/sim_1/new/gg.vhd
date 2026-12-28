
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

entity tb_fir_compare is
end tb_fir_compare;

architecture Behavioral of tb_fir_compare is

    signal clock : std_logic := '0';
    signal reset : std_logic := '0';

    signal FIR_in : std_logic_vector(7 downto 0) := (others => '0');
    signal FIR_out : std_logic_vector(7 downto 0);

    signal delay_line_address : std_logic_vector(4 downto 0) := (others => '0');
    signal rom_address : std_logic_vector(4 downto 0) := (others => '0');

    signal delay_line_sample_shift : std_logic := '0';
    signal accu_ctrl : std_logic := '0';
    signal buff_oe : std_logic := '0';

    constant CLK_PERIOD : time := 10 ns;

begin

    -- Tao clock 100 MHz
    clock <= not clock after CLK_PERIOD / 2;

    -- Khoi FIR can kiem tra
    UUT: entity work.FIR_base
        port map (
            FIR_in => FIR_in,
            clock => clock,
            delay_line_address => delay_line_address,
            rom_address => rom_address,
            delay_line_sample_shift => delay_line_sample_shift,
            accu_ctrl => accu_ctrl,
            buff_oe => buff_oe,
            reset => reset,
            FIR_out => FIR_out
        );

    stimulus: process

        file input_file : text;
        file output_file : text;

        variable input_line : line;
        variable output_line : line;

        variable sample_data : std_logic_vector(7 downto 0);
        variable sample_count : integer := 0;

    begin

        -- Mo file dau vao
        file_open(input_file, "input_samples.txt", read_mode);

        -- Tao file dau ra
        file_open(output_file, "output_samples.txt", write_mode);

        -- Reset
        reset <= '1';
        accu_ctrl <= '0';
        buff_oe <= '0';
        delay_line_sample_shift <= '0';

        wait for 5 * CLK_PERIOD;

        reset <= '0';

        wait until falling_edge(clock);

        -- Doc tung mau dau vao
        while not endfile(input_file) loop

            readline(input_file, input_line);
            hread(input_line, sample_data);

            sample_count := sample_count + 1;

            -- Dua mau moi vao delay_line
            FIR_in <= sample_data;
            delay_line_sample_shift <= '1';

            -- Chuan bi dia chi he so dau tien
            delay_line_address <= (others => '0');
            rom_address <= (others => '0');

            -- Xoa bo tich luy va nap he so dau tien vao ROM
            accu_ctrl <= '0';

            wait until rising_edge(clock);
            wait for 1 ns;

            delay_line_sample_shift <= '0';
            accu_ctrl <= '1';

            -- Xu ly 32 he so FIR
            for k in 0 to 31 loop

                wait until falling_edge(clock);

                -- Dia chi mau hien tai
                delay_line_address <= std_logic_vector(
                    to_unsigned(k, 5)
                );

                -- ROM doc truoc he so tiep theo
                if k < 31 then
                    rom_address <= std_logic_vector(
                        to_unsigned(k + 1, 5)
                    );
                else
                    rom_address <= std_logic_vector(
                        to_unsigned(31, 5)
                    );
                end if;

                -- Bo tich luy nhan ket qua cua he so hien tai
                wait until rising_edge(clock);
                wait for 1 ns;

            end loop;

            -- Luu ket qua vao buffer
            wait until falling_edge(clock);

            buff_oe <= '1';
            accu_ctrl <= '0';

            wait until rising_edge(clock);
            wait for 1 ns;

            -- Ghi ket qua ra file HEX
            hwrite(output_line, FIR_out);
            writeline(output_file, output_line);

            -- Ket thuc chu ky
            wait until falling_edge(clock);

            buff_oe <= '0';
            delay_line_sample_shift <= '0';

        end loop;

        file_close(input_file);
        file_close(output_file);

        report "MO PHONG FIR HOAN THANH";
        report "Tong so mau da xu ly: "
            & integer'image(sample_count);

        wait;

    end process;

end Behavioral;
