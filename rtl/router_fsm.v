module router_fsm(clock,resetn,pkt_valid,busy,parity_done,data_in,soft_reset_0,soft_reset_1,soft_reset_2,fifo_full,low_pkt_valid,fifo_empty_0,fifo_empty_1,fifo_empty_2,detect_add,ld_state,laf_state,full_state,write_enb_reg,rst_int_reg,lfd_state);
input clock,resetn,pkt_valid,parity_done,soft_reset_0,soft_reset_1,soft_reset_2,fifo_full,low_pkt_valid,fifo_empty_0,fifo_empty_1,fifo_empty_2;
input [1:0]data_in;
output reg busy,detect_add,ld_state,laf_state,full_state,write_enb_reg,rst_int_reg,lfd_state;

parameter DECODE_ADDRESS=3'b000,LOAD_FIRST_DATA=3'b001,LOAD_DATA=3'b010,LOAD_PARITY=3'b011,FIFO_FULL_STATE=3'b100,LOAD_AFTER_FULL=3'b101,WAIT_TILL_EMPTY=3'b110,CHECK_PARITY_ERROR=3'b111;

reg [2:0]state,next_state;

always@(posedge clock)
begin
	if(!resetn)
			state<=DECODE_ADDRESS;
	else if(soft_reset_0 || soft_reset_1 || soft_reset_2)
		state<=DECODE_ADDRESS;
	else
		state<=next_state;
end

always@(*)
begin
	next_state=DECODE_ADDRESS;
	detect_add=1'b0;lfd_state=1'b0;ld_state=1'b0;full_state=1'b0;rst_int_reg=1'b0;write_enb_reg=1'b0;laf_state=1'b0;busy=1'b0;
	case(state)
		DECODE_ADDRESS:begin
								detect_add=1'b1;
								if(pkt_valid && data_in==2'b00)
									begin
										if(fifo_empty_0)
											next_state=LOAD_FIRST_DATA;
										else
											next_state=WAIT_TILL_EMPTY;
									end
								else if(pkt_valid && data_in==2'b01)
									begin
										if(fifo_empty_1)
											next_state=LOAD_FIRST_DATA;
										else
											next_state=WAIT_TILL_EMPTY;
									end
								else if(pkt_valid && data_in==2'b10)
									begin
										if(fifo_empty_2)
											next_state=LOAD_FIRST_DATA;
										else
											next_state=WAIT_TILL_EMPTY;
									end
								else	
										next_state=DECODE_ADDRESS;
							end
		LOAD_FIRST_DATA:begin
								lfd_state=1'b1;
								busy=1'b1;
								detect_add=1'b0;
								next_state=LOAD_DATA;
							 end
		LOAD_DATA:begin
							ld_state=1'b1;
							busy=1'b0;
					  	   write_enb_reg=1'b1;
							lfd_state=1'b0;
							if(fifo_full)
								next_state=FIFO_FULL_STATE;
							else if(!fifo_full && !pkt_valid)
								next_state=LOAD_PARITY;
							else
								next_state=LOAD_DATA;
						end
		LOAD_PARITY:begin
							busy=1'b1;
							ld_state=1'b1;
							write_enb_reg=1'b1;
							next_state=CHECK_PARITY_ERROR;
						end
		FIFO_FULL_STATE:begin
									busy=1'b1;
									write_enb_reg=1'b0;
									full_state=1'b1;
									if(!fifo_full)
										next_state=LOAD_AFTER_FULL;
									else
										next_state=FIFO_FULL_STATE;
							 end
								
		LOAD_AFTER_FULL:begin
									laf_state=1'b1;
									busy=1'b1;
									write_enb_reg=1'b1;
									if(!parity_done && low_pkt_valid)
										next_state=LOAD_PARITY;
									else if(!parity_done && !low_pkt_valid)
										next_state=LOAD_DATA;
									else if(parity_done)
										next_state=DECODE_ADDRESS;
									else
										next_state=LOAD_AFTER_FULL;
							end
		WAIT_TILL_EMPTY:begin
								busy=1'b1;
								write_enb_reg=1'b0;
								if((fifo_empty_0 && data_in==2'b00) || (fifo_empty_1 && data_in==2'b01) || (fifo_empty_2 && data_in==2'b10))
									next_state=LOAD_FIRST_DATA;
								else
									next_state=WAIT_TILL_EMPTY;
							 end
		CHECK_PARITY_ERROR:begin
									rst_int_reg=1'b1;
									busy=1'b1;
									if(fifo_full)
										next_state=FIFO_FULL_STATE;
									else
										next_state=DECODE_ADDRESS;
								 end
		default:next_state=DECODE_ADDRESS;
	endcase
end

//output logic
/*always@(posedge clock)
begin
		if(!resetn)
			begin
				busy<=1'b0;
				detect_add<=1'b0;
				ld_state<=1'b0;
				laf_state<=1'b0;
				full_state<=1'b0;
				write_enb_reg<=1'b0;
				rst_int_reg<=1'b0;
				lfd_state<=1'b0;
			end
		else
		begin
			busy<=1'b0;
			detect_add<=1'b0;
			ld_state<=1'b0;
			laf_state<=1'b0;
			full_state<=1'b0;
			write_enb_reg<=1'b0;
			rst_int_reg<=1'b0;
			lfd_state<=1'b0;
			case(state)
				DECODE_ADDRESS:detect_add<=1'b1;
				LOAD_FIRST_DATA:begin
										lfd_state<=1'b1;
										busy<=1'b1;
									 end
				LOAD_DATA:begin
								 ld_state<=1'b1;
								 busy<=1'b0;
								 write_enb_reg<=1'b1;
							  end
				LOAD_PARITY:begin
								 busy<=1'b1;
								 write_enb_reg<=1'b1;
							   end
				FIFO_FULL_STATE:begin
										busy<=1'b1;
										write_enb_reg<=1'b0;
										full_state<=1'b1;
									 end
				LOAD_AFTER_FULL:begin
										laf_state<=1'b1;
										busy<=1'b1;
										write_enb_reg<=1'b1;
									 end
				WAIT_TILL_EMPTY:begin
										busy<=1'b1;
										write_enb_reg<=1'b0;
									 end
				CHECK_PARITY_ERROR:begin
											rst_int_reg<=1'b1;
											busy<=1'b1;
										 end
				default:begin
							busy<=1'b0;
							detect_add<=1'b0;
							ld_state<=1'b0;
							laf_state<=1'b0;
							full_state<=1'b0;
							write_enb_reg<=1'b0;
							rst_int_reg<=1'b0;
							lfd_state<=1'b0;
						  end
			endcase
		end
end*/
endmodule
			
						 