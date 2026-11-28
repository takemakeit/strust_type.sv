module struct_type;

  // Declare struct variables directly without a typedef name
  struct {
    bit [7:0]  addr;     // 8-bit address
    bit [31:0] data;     // 32-bit payload
    bit        is_write; // 1 = write, 0 = read
  } pkt1, pkt2;

  initial begin
    // Assign values to each field using a dot (.)
    pkt1.addr     = 8'h10;
    pkt1.data     = 32'hABCD;
    pkt1.is_write = 1'b1;

    // Copy the whole struct at once
    pkt2 = pkt1;
    pkt2.addr = 8'h20; // Change only pkt2's address

    $display("pkt1 -> addr=0x%0h data=0x%0h write=%0b", pkt1.addr, pkt1.data, pkt1.is_write);
    $display("pkt2 -> addr=0x%0h data=0x%0h write=%0b", pkt2.addr, pkt2.data, pkt2.is_write);
  end

endmodule es that corec and give out put
