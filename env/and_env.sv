class and_env;
  and_gen      gen;
  and_driver   drv;
  and_monitor  mon;
  and_scoreboard scb;

  mailbox #(and_txn) gen2driv, mon2scb;
  virtual and_if vif;

  function new(virtual and_if vif_);
    vif = vif_;
    gen2driv = new();
    mon2scb = new();
    gen = new(gen2driv);
    drv = new(vif, gen2driv);
    mon = new(vif, mon2scb);
    scb = new(vif, mon2scb);
  endfunction

  task run();
    fork
      gen.run();
      drv.run();
      mon.run();
      scb.run();
    join_none
  endtask
endclass
