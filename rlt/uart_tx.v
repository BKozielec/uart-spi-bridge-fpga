			//-----------------------------------------------------------------------------
//
// Title       : uart_tx
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : Uart transmite module
//
//-----------------------------------------------------------------------------

`timescale 1ps / 1ps

module uart_tx 
#(
parameter CLK_FREQ = 100_000_000, 
parameter BAUD =115_200 
)(
input wire clk,
input wire rst,
input wire [7:0] in_data,
input wire in_valid,
output wire in_ready,
output wire tx
); 

localparam S_IDLE = 2'b00;
localparam S_START = 2'b01;
localparam S_DATA = 2'b10;
localparam S_STOP = 2'b11; 
reg [1:0] state;
reg [2:0] bit_cnt;

wire tick;
wire sout;
wire clr;
wire load;
wire shift_en;

baud_gen #(
.CLK_FREQ(CLK_FREQ),
.BAUD(BAUD)
) u_baud_gen (
.clk(clk),
.rst(rst),
.clr(clr),
.tick(tick),
.half_tick()
);

piso #(
.WIDTH(8),
.LSB_FIRST(1)
) u_piso (
.clk(clk),
.rst(rst),
.load(load),
.din(in_data),
.shift_en(shift_en),
.sout(sout)
);

always @(posedge clk) begin
    if (rst) begin
        state   <= S_IDLE;
        bit_cnt <= 3'd0;
    end else begin
        case (state)
            S_IDLE: begin
                if (in_valid)                  
                    state <= S_START;
            end

            S_START: begin
                if (tick) begin                
                    state   <= S_DATA;
                    bit_cnt <= 3'd0;
                end
            end

            S_DATA: begin
                if (tick) begin
                    if (bit_cnt == 3'd7)       
                        state <= S_STOP;
                    else                        
                        bit_cnt <= bit_cnt + 3'd1;
                end
            end

            S_STOP: begin
                if (tick)                      
                    state <= S_IDLE;
            end

            default: state <= S_IDLE;
        endcase
    end
end


assign in_ready = (state == S_IDLE);


assign load     = in_valid && in_ready;


assign clr      = (state == S_IDLE);


assign shift_en = tick && (state == S_DATA);


assign tx = (state == S_START) ? 1'b0 :
            (state == S_DATA)  ? sout :
                                 1'b1; 

endmodule