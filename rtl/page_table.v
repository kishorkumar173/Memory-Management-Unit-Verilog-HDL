module page_table(

    input [19:0] vpn,

    output reg valid,
    output reg read_perm,
    output reg write_perm,

    output reg [19:0] pfn

);

    always @(*) begin

        valid      = 0;
        read_perm  = 0;
        write_perm = 0;
        pfn        = 20'h00000;

        case(vpn)

            20'h00001:
            begin
                valid      = 1;
                read_perm  = 1;
                write_perm = 1;
                pfn        = 20'h10001;
            end

            20'h00002:
            begin
                valid      = 1;
                read_perm  = 1;
                write_perm = 0;
                pfn        = 20'h20002;
            end

            default:
            begin
                valid      = 0;
                read_perm  = 0;
                write_perm = 0;
                pfn        = 20'h00000;
            end

        endcase

    end

endmodule