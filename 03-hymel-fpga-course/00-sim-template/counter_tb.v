`timescale 1ns/1ps

module counter_tb;
    localparam CLK_PERIOD = 10;

    reg        clk;
    reg        rst;
    reg        en;
    wire [3:0] count;

    integer i;
    integer errors;

    counter dut (
        .clk   (clk),
        .rst   (rst),
        .en    (en),
        .count (count)
    );

    // Generate 100 MHz clock (10 ns period)
    initial clk = 1'b0;
    always #(CLK_PERIOD / 2) clk = ~clk;

    // Configure VCD waveform output for GTKWave
    initial begin
        $dumpfile("counter_tb.vcd");
        $dumpvars(0, counter_tb);
    end

    task check_count;
        input [3:0] expected;
        begin
            if (count !== expected) begin
                $display("FAIL @ %0t ns: expected count = %0d, got %0d",
                         $time, expected, count);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        errors = 0;
        rst    = 1'b1;
        en     = 1'b0;

        // Verify synchronous reset clears count to 0
        repeat (2) @(posedge clk);
        #1;
        check_count(4'd0);

        // Enable counting across a full 4-bit rollover (0 -> 15 -> 0 -> 2)
        @(negedge clk);
        rst = 1'b0;
        en  = 1'b1;

        for (i = 1; i <= 18; i = i + 1) begin
            @(posedge clk);
            #1;
            check_count(i[3:0]);
        end

        // Disable enable and verify count holds at 2
        @(negedge clk);
        en = 1'b0;

        repeat (3) begin
            @(posedge clk);
            #1;
            check_count(4'd2);
        end

        // Assert reset while enabled and verify immediate reset on next posedge
        @(negedge clk);
        rst = 1'b1;
        en  = 1'b1;

        @(posedge clk);
        #1;
        check_count(4'd0);

        if (errors == 0) begin
            $display("PASS: All counter tests passed.");
        end else begin
            $display("FAIL: %0d error(s) detected.", errors);
        end

        $finish;
    end
endmodule
