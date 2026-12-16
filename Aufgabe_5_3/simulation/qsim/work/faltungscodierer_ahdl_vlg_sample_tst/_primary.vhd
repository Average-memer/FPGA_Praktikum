library verilog;
use verilog.vl_types.all;
entity faltungscodierer_ahdl_vlg_sample_tst is
    port(
        clk             : in     vl_logic;
        reset           : in     vl_logic;
        x_in            : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end faltungscodierer_ahdl_vlg_sample_tst;
