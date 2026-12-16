library ieee;
use ieee.std_logic_1164.all;

entity multiplex4to1 is
    port (
        in0, in1, in2, in3 : in  std_logic_vector(13 downto 0);
        selector            : in  std_logic_vector(1 downto 0);
        y              : out std_logic_vector(13 downto 0)
    );
end entity;

architecture impl of multiplex4to1 is
begin
    with selector select
        y <= in0 when "00",
             in1 when "01",
             in2 when "10",
             in3 when "11",
             (others => '0') when others; --should be unreachable
end impl;