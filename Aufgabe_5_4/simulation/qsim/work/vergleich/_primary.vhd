library verilog;
use verilog.vl_types.all;
entity vergleich is
    port(
        out_ahdl        : out    vl_logic_vector(1 downto 0);
        clk             : in     vl_logic;
        rst             : in     vl_logic;
        x               : in     vl_logic;
        out_block       : out    vl_logic_vector(1 downto 0);
        out_vhdl        : out    vl_logic_vector(1 downto 0)
    );
end vergleich;
