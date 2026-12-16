library verilog;
use verilog.vl_types.all;
entity faltungscodierer is
    port(
        y_1             : out    vl_logic;
        y_0             : out    vl_logic;
        y               : out    vl_logic_vector(1 downto 0);
        x               : in     vl_logic;
        reset           : in     vl_logic;
        clk             : in     vl_logic
    );
end faltungscodierer;
