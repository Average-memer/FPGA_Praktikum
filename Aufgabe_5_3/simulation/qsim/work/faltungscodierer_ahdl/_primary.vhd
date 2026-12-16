library verilog;
use verilog.vl_types.all;
entity faltungscodierer_ahdl is
    port(
        clk             : in     vl_logic;
        reset           : in     vl_logic;
        x_in            : in     vl_logic;
        y               : out    vl_logic_vector(1 downto 0)
    );
end faltungscodierer_ahdl;
