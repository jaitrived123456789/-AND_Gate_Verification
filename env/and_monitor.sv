class and_monitor;
  virtual and_if vif;
  mailbox #(and_txn) mon2scb;

  function new(virtual and_if vif_, mailbox #(and_txn) mb);
    vif = vif_;
    mon2scb = mb;
  endfunction

  task run();
    and_txn txn;
    forever begin
      #1; // sample delay
      txn = new();
      txn.a = vif.a;
      txn.b = vif.b;
      txn.compute_expected();
      txn.display("MON:");
      mon2scb.put(txn);
    end
  endtask
endclass
