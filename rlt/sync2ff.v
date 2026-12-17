									 //-----------------------------------------------------------------------------
//
// Title       : sync2ff
// Design      : uart_spi
// Author      : bartekkozielec2@gmail.com
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description :synchronizator, linia rx przychodzi z komputera z innym zegarem niz ten na fpga, wiec moze trafic siê sytuacja gdzie
//przerzutnik D na wejciu trafi w stan metastabilny. Ten uklad zabezpiecza przed tym.
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps

module sync2ff 
(
input wire clk,
input wire rst,
input wire d_async,
output wire q_sync
); 		 

reg ff1;
reg ff2;

always @(posedge clk)
	if(rst) begin
		ff1<=1'b1;
		ff2<=1'b1; 
	end else begin
	ff1 <= d_async;  // na zboczu: ff1 zapamietuje biezaca wartosc wejscia
	ff2 <= ff1;      // na tym samym zboczu: ff2 dostaje STARA wartosc ff1 (sprzed zbocza)
                 // -> zmiana z wejscia dochodzi do ff2 dopiero na nastepnym zboczu,
                 //    razem opoznienie 2 taktow
	end
assign q_sync = ff2;		

endmodule