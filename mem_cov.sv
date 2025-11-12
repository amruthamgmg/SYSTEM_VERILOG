class mem_cov;
    mem_tx tx;
	covergroup cg;
       option.per_instance=1;
	   option.name="inst";
	      WR_RD: coverpoint tx.wr_rd{
		         //option.per_instance= 1; for covergroup only
				 option.comment="write and read";
				 //option.goal=1;
				 //option.at_least=5;
                 bins WRITE1 = {1'b1}; 
                 bins WRITE2 = {1'b1}; 
                 bins READ = {1'b0}; 
	      }  
	      ADDRESS: coverpoint tx.addr{
		         option.comment ="address";
				 //option.at_least=5;
				 //option.goal =1;
				 option.detect_overlap=1; //to avoid unnecessary bins
		          bins ADDR_OVERLOAP = {[0:3]};
		          bins ADDR_25 = {[0:4]};
				// bins ADDR ={[0:15]}; //ONE bin  
		        // bins ADDR8[8] ={[0:15]};  //8 bins created
				//bins dyaddr1[ ] ={[16:30]}; //15 bins 

				//bins ADDR[] = {[16:30]} with (item%2 ==0); 
				//bins OTHERS =  default;   //remaining 31 
                 
               // option.auto_bin_max=32;


                bins ADDR0 = {5'b00000}; //only one bin 
                bins ADDR1 = {5'b00001};
                bins ADDR2 = {5'b00010};
                bins ADDR3 = {5'b00011};
                bins ADDR4 = {5'b00100};
                bins ADDR5 = {5'b00101};
                bins ADDR6 = {5'b00110};
                bins ADDR7 = {5'b00111};
                bins ADDR8 = {5'b01000};
                bins ADDR9 = {5'b01001};
                bins ADDR10 = {5'b01010};
                bins ADDR11 = {5'b01011};
                bins ADDR12 = {5'b01100};
                bins ADDR13 = {5'b01101};
                bins ADDR14 = {5'b01110};
                bins ADDR15 = {5'b01111};
                bins ADDR16 = {5'b10000};
                bins ADDR17 = {5'b10001};
                bins ADDR18 = {5'b10010};
                bins ADDR19 = {5'b10011};
                bins ADDR20 = {5'b10100};
        //illegal_bins ADDR21 = {5'b10101};//if illegal bit is hit it throws error
                bins ADDR21 = {5'b10101};
	            bins ADDR22 = {5'b10110};
                bins ADDR23 = {5'b10111};
                bins ADDR24 = {5'b11000};
         ignore_bins ADDR25 = {5'b11001};
                bins ADDR26 = {5'b11010};
                bins ADDR27 = {5'b11011};
                bins ADDR28 = {5'b11100};
                bins ADDR29 = {5'b11101};
                bins ADDR30 = {5'b11110};
                bins ADDR31 = {5'b11111};
	      }

		 CROSS_COV: cross WR_RD,ADDRESS{
              //option.detect_overlap=1; wrong
		 //CROSS_COV: cross tx.wr_rd,tx.addr;
              //bins writeall1=binsof (WR_RD.WRITE);
              //bins writeall2=binsof (tx.wr_rd.WRITE); wrong
             // bins w_r=binsof (WR_RD.WRITE) || binsof (WR_RD.READ);
              //bins w_addr=binsof (WR_RD.WRITE) && binsof (ADDRESS.ADDR21);  
			  // bins L = binsof (ADDRESS) intersect {[0:20]};
		  }
	endgroup

	function new();
	    cg=new();
	endfunction

	task run(); 
        forever begin 
           mem_common::mon2cov.get(tx);
		   tx.print("mem_cov_tx");
		   cg.sample();
		end
   endtask  
endclass
