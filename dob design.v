module tb_birthday_detector_fsm;

    reg clk;
    reg rst;
    reg serial_in;

    wire detected;

    birthday_detector_fsm uut (
        .clk(clk),
        .rst(rst),
        .serial_in(serial_in),
        .detected(detected)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Task to send one bit
    task send_bit;
        input value;
        begin
            @(negedge clk);
            serial_in = value;

            @(posedge clk);
            #1;

            $display("Time=%0t Input=%b Detected=%b",
                     $time, serial_in, detected);
        end
    endtask

    // Generate waveform
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_birthday_detector_fsm);
    end

    initial begin

        clk = 0;
        rst = 1;
        serial_in = 0;

        // Reset
        #12;
        rst = 0;

        // Unwanted bits
        send_bit(1);
        send_bit(0);
        send_bit(1);
        send_bit(1);
        send_bit(0);

        // Birthday sequence: 100001101

        send_bit(1);
        send_bit(0);
        send_bit(0);
        send_bit(0);
        send_bit(0);
        send_bit(1);
        send_bit(1);
        send_bit(0);
        send_bit(1);

        if (detected)
            $display("SUCCESS: BIRTHDAY DETECTED!");
        else
            $display("ERROR: BIRTHDAY NOT DETECTED!");

        #20;
        $finish;

    end

endmodule
