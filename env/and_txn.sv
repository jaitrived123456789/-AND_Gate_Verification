class and_txn;
  rand logic a, b;
  logic expected_y;

  function void compute_expected();
    expected_y = a & b;
  endfunction

  function void display(string msg="");
    $display("%s a=%0b b=%0b => expected_y=%0b", msg, a, b, expected_y);
  endfunction
endclass
