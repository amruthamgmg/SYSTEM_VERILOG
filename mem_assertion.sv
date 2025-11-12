//all are inputs
module mem_assertion(clk,res,wr_rd,addr,wdata,rdata,valid,ready);
  input clk,res,wr_rd,valid,ready;
  input [`ADDR_WIDTH-1:0]addr;
  input [`WIDTH-1:0]wdata,rdata;

  property reset;
    @(posedge clk) 
	  res |-> ##0 (wr_rd ==0 && valid==0 && addr==0 && wdata==0 && rdata==0 && ready==0);
  endproperty
  assert property(reset);
  property p_reset;
     @(posedge clk) !(res) |-> ##0 ( !($isunknown(wr_rd)) && !($isunknown(valid)) && !($isunknown(ready)) && !($isunknown(addr)) && !($isunknown(wdata)) && !($isunknown(rdata)));
  endproperty
  assert property(p_reset);
  property handshaking;
     @(posedge clk) !(valid)   |=> ##0 !(ready);
  endproperty
  assert property(handshaking);
  property writes;
     @(posedge clk) (!(res) && wr_rd) |-> ##0 ( !($isunknown(addr)) && !($isunknown(wdata)) );
  endproperty
  assert property(writes); 
  property reads;
     @(posedge clk) (!(res) && !(wr_rd)) |-> ##0 ( !($isunknown(addr)) && !($isunknown(rdata)) );
  endproperty
  assert property(reads); 
endmodule
