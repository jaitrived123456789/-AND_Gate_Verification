package and_pkg;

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

  class and_gen;
    and_txn txn;
    mailbox #(and_txn) gen2driv;

    function new(mailbox #(and_txn) mb);
      gen2driv = mb;
    endfunction

    task run();
      repeat (4) begin
        txn = new();
        assert(txn.randomize());
        txn.compute_expected();
        gen2driv.put(txn);
      end
    endtask
  endclass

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
        #1;
      end
    endtask
  endclass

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
        #1;
        txn = new();
        txn.a = vif.a;
        txn.b = vif.b;
        txn.compute_expected();
        txn.display("MON:");
        mon2scb.put(txn);
      end
    endtask
  endclass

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

  class and_env;
    and_gen gen;
    and_driver drv;
    and_monitor mon;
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
      join_any
    endtask
  endclass

endpackage
