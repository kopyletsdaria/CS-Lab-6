module test_sum;
  reg [7:0] Ain_r, Bin_r;
  reg Ci_r;
  wire [7:0] Ain, Bin;
  wire Ci;
  wire [7:0] res_my, res_ref;
  wire cm, cr;

  assign Ain = Ain_r;
  assign Bin = Bin_r;
  assign Ci = Ci_r;

  my_sum my_block (Ain, Bin, Ci, res_my, cm);  
  ref_sum ref_block (Ain, Bin, Ci, res_ref, cr); 

  initial begin
    $display("Time\tAin \tBin \tCi\tres_my \tcm\tres_ref \tcr");
    $monitor("%4d\t%08b\t%08b\t%08b\t%08b\t%b\t%08b\t%b",
             $time, Ain, Bin, Ci, res_my, cm, res_ref, cr);
    #500 $finish;
  end
  initial begin
    Ain_r = 8'b00000001; // 1
    #50 Ain_r = 8'b00001010; // 10
    #50 Ain_r = 8'b00101010; // 42
    #50 Ain_r = 8'b10101010; // 170
    #50 Ain_r = 8'b11111111; // 255
    #50 Ain_r = 8'b00000000; // 0
    #50 Ain_r = 8'b10000000; // 128
    #50 Ain_r = 8'b01111111; // 127
  end

  initial begin
    Bin_r = 8'b00000010; // 2
    #100 Bin_r = 8'b00001100; // 12
    #100 Bin_r = 8'b01010101; // 85
    #100 Bin_r = 8'b11110000; // 240
    #100 Bin_r = 8'b00000001; // 1
    #100 Bin_r = 8'b11111111; // 255
  end

  initial begin
    Ci_r = 1'b0;
    #250 Ci_r = 1'b1;
  end
endmodule
