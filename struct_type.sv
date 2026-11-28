module struct_type;

  // Declare a reusable struct type
  typedef struct {
    bit [7:0]  addr;     // 8-bit address
    bit [31:0] data;     // 32-bit payload
    bit        is_write; // 1 = write, 0 = read
  } packet_s;

  packet_s pkt1, pkt2;

  initial begin
    pkt1.addr     = 8'h10;
    pkt1.data     = 32'hABCD;
    pkt1.is_write = 1'b1;

    pkt2 = pkt1;
    pkt2.addr = 8'h20; // Update only pkt2

    $display("pkt1 -> addr=0x%0h data=0x%0h write=%0b", pkt1.addr, pkt1.data, pkt1.is_write);
    $display("pkt2 -> addr=0x%0h data=0x%0h write=%0b", pkt2.addr, pkt2.data, pkt2.is_write);
  end

endmodule
