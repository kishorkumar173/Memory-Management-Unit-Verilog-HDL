module mmu_top(

    input [31:0] virt_addr,
    input [7:0]  asid,
    input [1:0]  access_type,

    output [31:0] phys_addr,
    output page_fault,
    output prot_fault,
    output trans_valid,
    output tlb_hit

);

    wire [19:0] vpn;
    wire [11:0] offset;

    assign vpn    = virt_addr[31:12];
    assign offset = virt_addr[11:0];

    // TLB Signals
    wire [19:0] tlb_pfn;

    // Page Table Signals
    wire pt_valid;
    wire pt_read;
    wire pt_write;
    wire [19:0] pt_pfn;

    // PTW Signals
    wire ptw_valid;
    wire [19:0] ptw_pfn;

    //---------------------------------------
    // TLB
    //---------------------------------------

    tlb TLB_INST(
        .vpn(vpn),
        .asid(asid),
        .tlb_hit(tlb_hit),
        .pfn(tlb_pfn)
    );

    //---------------------------------------
    // PAGE TABLE
    //---------------------------------------

    page_table PT_INST(
        .vpn(vpn),
        .valid(pt_valid),
        .read_perm(pt_read),
        .write_perm(pt_write),
        .pfn(pt_pfn)
    );

    //---------------------------------------
    // PTW
    //---------------------------------------

    ptw PTW_INST(
        .vpn(vpn),
        .ptw_valid(ptw_valid),
        .ptw_pfn(ptw_pfn)
    );

    //---------------------------------------
    // PERMISSION CHECK
    //---------------------------------------

    permission_checker PERM_INST(
        .access_type(access_type),
        .read_perm(pt_read),
        .write_perm(pt_write),
        .prot_fault(prot_fault)
    );

    //---------------------------------------
    // ADDRESS TRANSLATION
    //---------------------------------------

    assign page_fault =
           (~tlb_hit) &
           (~ptw_valid);

    assign trans_valid =
           (tlb_hit | ptw_valid) &
           (~prot_fault);

    wire [19:0] final_pfn;

    assign final_pfn =
           (tlb_hit) ? tlb_pfn :
                       ptw_pfn;

    assign phys_addr =
           {final_pfn, offset};

endmodule