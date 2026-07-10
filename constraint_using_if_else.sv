//using_if_else_constraint//
class packet;
  rand bit [3:0] addr;
  string addr_range;
  
  constraint packs{if(addr_range=="small")
                      addr<8;
                    else
                      addr>8;
                  }
endclass
  
  module constrain_if_else;
    initial begin
      packet pkt;
      pkt=new();
      pkt.addr_range="small";
      $display("-----------------");
      repeat(5)begin
        pkt.randomize();
        $display("\t addr=%0d,addr_range=%0d",pkt.addr,pkt.addr_range);
        $display("------------------");
                 end
                pkt.addr_range="high";
                 $display("-----------------");
                 repeat(5)begin
                   pkt.randomize();
                   $display("\t addr=%0d,addr_range=%0d",pkt.addr,pkt.addr_range);
                   $display("---------------");
                 end
    end
      
   
  endmodule
  
              
                 

