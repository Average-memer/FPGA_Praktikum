library verilog;
use verilog.vl_types.all;
entity vergleich_vlg_check_tst is
    port(
        out_ahdl        : in     vl_logic_vector(1 downto 0);
        out_block       : in     vl_logic_vector(1 downto 0);
        out_vhdl        : in     vl_logic_vector(1 downto 0);
        sampler_rx      : in     vl_logic
    );
end vergleich_vlg_check_tst;
