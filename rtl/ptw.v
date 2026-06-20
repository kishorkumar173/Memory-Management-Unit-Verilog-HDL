module ptw(

    input [19:0] vpn,

    output reg ptw_valid,
    output reg [19:0] ptw_pfn

);

    always @(*) begin

        ptw_valid = 0;
        ptw_pfn   = 20'h00000;

        case(vpn)

            20'h00001:
            begin
                ptw_valid = 1;
                ptw_pfn   = 20'h10001;
            end

            20'h00002:
            begin
                ptw_valid = 1;
                ptw_pfn   = 20'h20002;
            end

            default:
            begin
                ptw_valid = 0;
                ptw_pfn   = 20'h00000;
            end

        endcase

    end

endmodule