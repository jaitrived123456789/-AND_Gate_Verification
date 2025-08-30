class and_driver;
  virtual and_if vif;
  mailbox #(and_txn) gen2driv;

  function new(virtual and_if vif_, mailbox #(and_txn) mb);
    vif = vif_;
    gen2driv = mb;
  endfunction

  task run();
    and_txn txn;
    forever begin
      gen2driv.get(txn);
      vif.a = txn.a;
      vif.b = txn.b;
      #1; // drive delay
    end
  endtask
endclass
