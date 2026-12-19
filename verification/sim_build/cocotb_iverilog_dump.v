module cocotb_iverilog_dump();
initial begin
    string dumpfile_path;    if ($value$plusargs("dumpfile_path=%s", dumpfile_path)) begin
        $dumpfile(dumpfile_path);
    end else begin
        $dumpfile("/home/egoncha/Projects/CPU/verification/sim_build/shift.fst");
    end
    $dumpvars(0, shift);
end
endmodule
