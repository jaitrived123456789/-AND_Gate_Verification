//does not prints output

/*class and_gen;
  rand and_txn txn;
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
*/
//Prints output

/*
class and_gen;
  mailbox #(and_txn) gen2driv;

  function new(mailbox #(and_txn) mb);
    gen2driv = mb;
  endfunction

  task run();
    and_txn txn;
    repeat (4) begin
      txn = new();
      assert(txn.randomize());
      txn.compute_expected();
      gen2driv.put(txn);
      #5;  // small delay between transactions
    end
  endtask
endclass
*/

//Checks All aspects for And gate

class and_gen;
  mailbox #(and_txn) gen2driv;

  function new(mailbox #(and_txn) mb);
    gen2driv = mb;
  endfunction

task run();
  and_txn txn;
  bit [1:0] vals;
  for (vals = 0; vals < 4; vals++) begin
    txn = new();
    txn.a = vals[1];
    txn.b = vals[0];
    txn.compute_expected();
    gen2driv.put(txn);
	 #5; 
  end
endtask

endclass


