module tlb(

    input  [19:0] vpn,
    input  [7:0]  asid,

    output reg tlb_hit,
    output reg [19:0] pfn

);

    reg valid [0:3];

    reg [19:0] vpn_mem [0:3];
    reg [19:0] pfn_mem [0:3];

    reg [7:0] asid_mem [0:3];

    integer i;

    initial begin

        valid[0] = 1;
        vpn_mem[0] = 20'h00001;
        pfn_mem[0] = 20'h10001;
        asid_mem[0] = 8'h01;

        valid[1] = 1;
        vpn_mem[1] = 20'h00002;
        pfn_mem[1] = 20'h20002;
        asid_mem[1] = 8'h01;

        valid[2] = 0;
        valid[3] = 0;

    end

    always @(*) begin

        tlb_hit = 0;
        pfn = 20'h00000;

        for(i=0;i<4;i=i+1)
        begin

            if(valid[i] &&
               vpn_mem[i] == vpn &&
               asid_mem[i] == asid)
            begin

                tlb_hit = 1;
                pfn = pfn_mem[i];

            end

        end

    end

endmodule