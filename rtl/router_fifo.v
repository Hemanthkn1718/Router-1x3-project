module router_fifo(clock,resetn,write_enb,soft_reset,read_enb,data_in,lfd_state,empty,data_out,full);
input clock,resetn,write_enb,soft_reset,read_enb,lfd_state;
input [7:0]data_in;
output reg [7:0]data_out;
output empty,full;

reg temp;
reg [4:0]w_ptr;
reg [4:0]r_ptr;
integer i;
reg [5:0]count_zero; 
//wire count_zero=(count==6'b0)?1'b1:1'b0;
reg [8:0]mem[15:0];


always@(posedge clock)
begin
	if(!resetn)
		temp<=1'b0;
	else
		temp<=lfd_state;
end

always@(posedge clock)
begin
	if(!resetn)
		begin
			
			for(i=0;i<16;i=i+1)
				begin
					mem[i]<=9'b0;
					w_ptr<=5'b0;
				end
		end
	else if(soft_reset)
		begin
			
			for(i=0;i<16;i=i+1)
				begin
					mem[i]<=9'b0;
					w_ptr<=5'b0;
				end
		end
	else 
		begin
			if (write_enb && !full)
				begin
					{mem[w_ptr[3:0]][8],mem[w_ptr[3:0]][7:0]}<={temp,data_in};
					 w_ptr<=w_ptr+1'b1;
				end
		end

end

always@(posedge clock)
begin
	if(!resetn)
		begin
			r_ptr<=5'b0;
			data_out<=8'b0;
		end
	else if(soft_reset)
		begin
			data_out<=8'bz;
			r_ptr<=5'b0;
		end
	else if(read_enb && !empty)
		begin
			data_out<=mem[r_ptr[3:0]][7:0];
			r_ptr<=r_ptr+1'b1;
		end
	else 
		begin
			if(count_zero==6'b0)
				begin
					data_out<=8'bz;
					//r_ptr<=5'b0;
				end
		end
end

always@(posedge clock)
begin
	if(!resetn)
		begin
			count_zero<=6'b0;
		end
	else if(soft_reset)
		begin
			count_zero<=6'b0;
		end
	else if(mem[r_ptr[3:0]][8]==1'b1)
		begin
			count_zero<=mem[r_ptr[3:0]][7:2]+1'b1;
		end
	else if(read_enb && !empty)
		begin
			count_zero<=count_zero-1'b1;
		end
	else
		count_zero<=6'b0;
	
	
end

assign full=((w_ptr[3:0]==r_ptr[3:0]) && (w_ptr[4] != r_ptr[4]))?1'b1:1'b0;
assign empty=(w_ptr==r_ptr)?1'b1:1'b0;

endmodule
