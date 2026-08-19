// Testbench for 2-to-4 Decoder

module decoder_2to4_tb;

reg A;
reg B;

wire Y0;
wire Y1;
wire Y2;
wire Y3;

// Instantiate the decoder
decoder_2to4 uut (
    .A(A),
    .B(B),
    .Y0(Y0),
    .Y1(Y1),
    .Y2(Y2),
    .Y3(Y3)
);

initial begin

    // Create waveform file
    $dumpfile("decoder.vcd");
    $dumpvars(0, decoder_2to4_tb);

    $display("A B | Y0 Y1 Y2 Y3");
    $display("-----------------");

    // Test Case 1
    A = 0; B = 0;
    #10;
    $display("%b %b |  %b  %b  %b  %b", A, B, Y0, Y1, Y2, Y3);

    // Test Case 2
    A = 0; B = 1;
    #10;
    $display("%b %b |  %b  %b  %b  %b", A, B, Y0, Y1, Y2, Y3);

    // Test Case 3
    A = 1; B = 0;
    #10;
    $display("%b %b |  %b  %b  %b  %b", A, B, Y0, Y1, Y2, Y3);

    // Test Case 4
    A = 1; B = 1;
    #10;
    $display("%b %b |  %b  %b  %b  %b", A, B, Y0, Y1, Y2, Y3);

    $finish;

end

endmodule