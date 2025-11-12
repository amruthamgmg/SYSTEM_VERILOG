`define WIDTH 4
`define DEPTH 32
`define ADDR_WIDTH $clog2(`DEPTH)
class mem_common;
  static mailbox gen2bfm=new();
  static mailbox mon2cov=new();
  static mailbox mon2sbd=new();
  //static string test_name="NWR_NRD";  
  static string test_name;  
  static int N;
  static int gen_count;
  static int bfm_count;
  static int num_matches;
  static int num_mismatches;
endclass
