
module router_sync(clock,resetn,detect_add,data_in,write_enb_reg,vld_out_0,vld_out_1,vld_out_2,read_enb_0,read_enb_1,read_enb_2,write_enb,fifo_full,empty_0,empty_1,empty_2,soft_reset_0,soft_reset_1,soft_reset_2,full_0,full_1,full_2);
input [1:0]data_in;
input detect_add,write_enb_reg,clock,resetn,read_enb_0,read_enb_1,read_enb_2,empty_0,empty_1,empty_2,full_0,full_1,full_2;
output reg [2:0]write_enb;
output vld_out_0,vld_out_1,vld_out_2;
output reg soft_reset_0,soft_reset_1,soft_reset_2,fifo_full;

reg [1:0]temp_reg;
wire w1,w2,w3;
reg [4:0]count_0,count_1,count_2;

assign vld_out_0=~empty_0;
assign vld_out_1=~empty_1;
assign vld_out_2=~empty_2;

assign w1=(count_0==5'd29)?1'b1:1'b0;
assign w2=(count_1==5'd29)?1'b1:1'b0;
assign w3=(count_2==5'd29)?1'b1:1'b0;

always@(posedge clock)
begin
	if(!resetn)
	begin
		temp_reg<=2'b11;
	end
	else
	begin
		if(detect_add)
			temp_reg<=data_in;
	end
end

always@(*)
begin
	if(write_enb_reg)
	begin
		case(temp_reg)
			2'b00:write_enb=3'b001;
			2'b01:write_enb=3'b010;
			2'b10:write_enb=3'b100;
			2'b11:write_enb=3'b000;
		endcase
	end
	else
		write_enb=3'b000;
end


always@(*)
begin
	case(temp_reg)
		2'b00:fifo_full=full_0;
		2'b01:fifo_full=full_1;
		2'b10:fifo_full=full_2;
		2'b11:fifo_full=1'b0;
	endcase
end

always@(posedge clock)
begin
	if(!resetn)
	begin
		count_0<=5'b0;
		soft_reset_0<=1'b0;
	end
	else if(vld_out_0)
		begin
			if(!read_enb_0)
				begin
					if(w1)
						begin
							soft_reset_0<=1'b1;
							count_0<=1'b0;
						end
					else
						begin
							soft_reset_0<=1'b0;
							count_0<=count_0+5'b1;
						end
				end
			else
				count_0<=5'b0;
		end
	else
		count_0<=5'b0;
end

always@(posedge clock)
begin
	if(!resetn)
	begin
		soft_reset_1<=1'b0;
		count_1<=5'b0;
	end
	else if(vld_out_1)
		begin
			if(!read_enb_1)
				begin
					if(w2)
						begin
							soft_reset_1<=1'b1;
							count_1<=1'b0;
						end
					else
						begin
							soft_reset_1<=1'b0;
							count_1<=count_1+5'b1;
						end
				end
			else
				count_1<=5'b0;
		end
	else
		count_1<=5'b0;
end

always@(posedge clock)
begin
	if(!resetn)
	begin
		count_2<=5'b0;
		soft_reset_2<=1'b0;
	end
	else if(vld_out_2)
		begin
			if(!read_enb_2)
				begin
					if(w3)
						begin
							soft_reset_2<=1'b1;
							count_2<=1'b0;
						end
					else
						begin
							soft_reset_2<=1'b0;
							count_2<=count_2+5'b1;
						end
				end
			else
				count_2<=5'b0;
		end
	else
		count_2<=5'b0;
end

endmodule
				


