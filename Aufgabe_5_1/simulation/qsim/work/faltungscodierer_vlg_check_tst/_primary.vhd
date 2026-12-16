library verilog;
use verilog.vl_types.all;
entity faltungscodierer_vlg_check_tst is
    port(
        y               : in     vl_logic_vector(1 downto 0);
        y_0             : in     vl_logic;
        y_1             : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end faltungscodierer_vlg_check_tst;
