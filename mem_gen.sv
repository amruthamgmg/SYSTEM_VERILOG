class mem_gen;
    mem_tx tx,temp,tempQ[$];
     task run();
	     //$display("gen is happened");
		 case(mem_common::test_name)
		    "1WR":begin
			     mem_common::gen_count = 1; 
                 tx=new();
				 assert(tx.randomize() with {tx.wr_rd==1;} );
				 tx.print("mem_gen_1wr");
				 mem_common::gen2bfm.put(tx);
			  end
			 "5WR":begin
			     mem_common::gen_count = 5; 
			     tx=new();
			     repeat(5)begin 
  					assert(tx.randomize() with { tx.wr_rd==1; });
					tx.print("mem_tx_5wr");
					temp=new tx;
					mem_common::gen2bfm.put(temp);
				 end
			  end
			 "1WR_1RD":begin 
			     mem_common::gen_count = 2; 
			      tx=new();
				  assert(tx.randomize() with {tx.wr_rd==1; }) ;
				  tx.print("mem_gen_1wr");
				  mem_common::gen2bfm.put(tx); 
				  //read
				  temp=tx;
				  tx=new();
				  assert(tx.randomize() with {tx.wr_rd==0; tx.addr==temp.addr; tx.wdata==0; }  );
				  tx.print("mem_gen_1rd");
				  mem_common::gen2bfm.put(tx);
			   end
			   "5WR_5RD":begin
			          mem_common::gen_count = 10; 
			          tx=new();
			        repeat(5)begin 
                      //tx=new();
					  assert(tx.randomize() with { tx.wr_rd==1; } );
					  tx.print("mem_gen_5WR");
                      temp=new tx;
                      //temp=tx;
					  tempQ.push_back(temp);
					  mem_common::gen2bfm.put(temp);
					end
					repeat(5)begin 
					   temp=tempQ.pop_front();
                       tx=new();
					   assert(tx.randomize() with {tx.wr_rd==0; tx.addr==temp.addr;  } );
					   tx.print("mem_gen_5RD");
					   mem_common::gen2bfm.put(tx);
					end
				 end
				"NWR_NRD":begin
			          mem_common::gen_count = 2*mem_common::N; 
				       tx=new();
				    repeat(mem_common::N)begin 
                       //tx=new();
					   assert(tx.randomize() with { tx.wr_rd==1;} );
					   tx.print("mem_gen_NWR");
					   //temp=tx;
					   temp=new tx;
					   tempQ.push_back(temp);
					   mem_common::gen2bfm.put(temp);
					end
					//read
					repeat(mem_common::N)begin 
					   temp=tempQ.pop_front();
                       tx=new();
					   assert(tx.randomize() with { tx.wr_rd==0; tx.addr==temp.addr; tx.wdata==0; } );
					   tx.print("mem_gen_NRD");
					   mem_common::gen2bfm.put(tx);
					end
				  end
				 default : $display("test_failed");
		 endcase
     endtask
endclass


