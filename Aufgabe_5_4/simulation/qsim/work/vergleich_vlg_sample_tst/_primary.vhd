library verilog;
use verilog.vl_types.all;
entity vergleich_vlg_sample_tst is
    port(
        clk             : in     vl_logic;
        rst             : in     vl_logic;
        x               : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end vergleich_vlg_sample_tst;
