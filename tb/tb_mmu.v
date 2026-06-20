`timescale 1ns/1ps

module tb_mmu;

reg [31:0] virt_addr;
reg [7:0]  asid;
reg [1:0]  access_type;

wire [31:0] phys_addr;
wire page_fault;
wire prot_fault;
wire trans_valid;
wire tlb_hit;

mmu_top DUT(

    .virt_addr(virt_addr),
    .asid(asid),
    .access_type(access_type),

    .phys_addr(phys_addr),
    .page_fault(page_fault),
    .prot_fault(prot_fault),
    .trans_valid(trans_valid),
    .tlb_hit(tlb_hit)

);

initial begin

    $dumpfile("mmu.vcd");
    $dumpvars(0,tb_mmu);

    $display("MMU PHASE-2 TEST");

    //------------------------------------------------
    // TLB HIT
    //------------------------------------------------

    virt_addr   = 32'h00001010;
    asid        = 8'h01;
    access_type = 2'b00;

    #20;

    //------------------------------------------------
    // WRITE PROTECTION
    //------------------------------------------------

    virt_addr   = 32'h00002010;
    asid        = 8'h01;
    access_type = 2'b01;

    #20;

    //------------------------------------------------
    // PAGE FAULT
    //------------------------------------------------

    virt_addr   = 32'h00003010;
    asid        = 8'h01;
    access_type = 2'b00;

    #20;

    $finish;

end

endmodule