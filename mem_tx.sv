class mem_tx;
   rand bit wr_rd;
   randc bit[`ADDR_WIDTH-1:0]addr;//randc beacuse we dont want addr to repeat
   rand bit[`WIDTH-1:0]wdata;
        bit[`WIDTH-1:0]rdata;
          
		  constraint  c{
		   soft wdata !=0;
		   }
	      function void print(input string str="mem_tx");
		        $display("%0t : -------------------%0s--------------------",$time,str);
		        $display("wr_rd = %0s",wr_rd?"WRITE":"READ");
		        $display("addr = %0d",addr);
		        $display("wdata = %0d",wdata);
		        $display("rdata = %0d",rdata);
		  endfunction
endclass
