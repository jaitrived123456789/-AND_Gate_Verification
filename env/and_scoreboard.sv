class and_scoreboard;
  virtual and_if vif;
  mailbox #(and_txn) mon2scb;

  function new(virtual and_if vif_, mailbox #(and_txn) mb);
    vif = vif_;
    mon2scb = mb;
  endfunction

  task run();
    and_txn txn;
    forever begin
      mon2scb.get(txn);
      if (vif.y !== txn.expected_y) begin
        $error("Mismatch! Got y=%0b, Expected=%0b", vif.y, txn.expected_y);
      end else begin
        $display("PASS: a=%0b b=%0b => y=%0b", txn.a, txn.b, vif.y);
      end
    end
  endtask
endclass
