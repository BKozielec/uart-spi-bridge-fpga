 //-----------------------------------------------------------------------------
//
// Title       : reset_sync
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : poprawia b³êdy nierównoœci zegara PC i FPGA, wyklucza glitche
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps
`timescale 1ns / 1ps

module reset_sync #(
    parameter ACTIVE_LOW = 1          
)(
    input  wire clk,
    input  wire rst_btn,             
    output wire rst_out               
);

  
    wire rst_req = ACTIVE_LOW ? ~rst_btn : rst_btn;

    reg ff1 = 1'b1;                   
    reg ff2 = 1'b1;

    always @(posedge clk) begin
        ff1 <= rst_req;
        ff2 <= ff1;
    end

    assign rst_out = ff2;

endmodule