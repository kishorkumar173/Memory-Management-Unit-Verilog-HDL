module permission_checker(

    input [1:0] access_type,   // 00=Read, 01=Write

    input read_perm,
    input write_perm,

    output reg prot_fault

);

    always @(*) begin

        prot_fault = 0;

        case(access_type)

            // READ ACCESS
            2'b00:
            begin
                if(read_perm == 0)
                    prot_fault = 1;
            end

            // WRITE ACCESS
            2'b01:
            begin
                if(write_perm == 0)
                    prot_fault = 1;
            end

            default:
                prot_fault = 0;

        endcase

    end

endmodule