`include "../rtl/and_if.sv"
`include "../rtl/my_and.sv"

import and_pkg::*;

module tb_my_and;
  and_if if0();
  my_and dut (.a(if0.a), .b(if0.b), .y(if0.y));

  initial begin
    and_env env = new(if0);
    env.run();
  #100;  // wait enough time for test to complete
  //$finish;
$stop;
  end
endmodule
