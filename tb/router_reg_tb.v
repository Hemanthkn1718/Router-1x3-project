
/*module router_reg_tb();
reg clock,resetn,pkt_valid,fifo_full,rst_int_reg,detect_add,ld_state,laf_state,full_state,lfd_state;
reg [7:0]data_in;
wire parity_done,low_pkt_valid,err;
wire[7:0]dout;
integer i;

router_reg DUT(clock,resetn,pkt_valid,data_in,fifo_full,rst_int_reg,detect_add,ld_state,laf_state,full_state,lfd_state,parity_done,low_pkt_valid,err,dout);

initial
begin 
	clock=1'b0;
	forever #5 clock=~clock;
end

task reset_reg;
begin
	@(negedge clock);
	resetn=1'b0;
	@(negedge clock);
	resetn=1'b1;
end
endtask

task initailize;
begin
	{pkt_valid,fifo_full,rst_int_reg,detect_add,ld_state,laf_state,full_state,lfd_state,data_in}=10'b0;
end
endtask

task packet_generate;
reg [7:0]header,payload,parity;
reg [1:0]addr;
reg [5:0]payload_len;
begin
	@(negedge clock)
		addr=2'b01;
		payload_len=6'd14;
		header={payload_len,addr};
		data_in<=header;
		detect_add=1'b1;
		pkt_valid=1'b1;
		parity=8'h0^header;
	@(negedge clock)
		detect_add=1'b0;
		lfd_state=1'b1;
		fifo_full=1'b0;
		full_state=1'b0;
		laf_state=1'b0;
		for(i=0;i<=payload_len;i=i+1)
		begin	
			@(negedge clock)
				lfd_state=1'b0;
				ld_state=1'b1;
				payload={$random}%256;
				data_in=payload;
				parity=parity^payload;
		end
	@(negedge clock)
		pkt_valid=1'b0;
		data_in=parity;
	@(negedge clock)
		ld_state=1'b0;
end
endtask

task packet_generate_bad;
reg [7:0]header,payload,parity;
reg [1:0]addr;
reg [5:0]payload_len;
begin
	@(negedge clock)
		addr=2'b01;
		payload_len=6'd14;
		header={payload_len,addr};
		data_in<=header;
		detect_add=1'b1;
		pkt_valid=1'b1;
		parity=8'h12^header;//to generate error
	@(negedge clock)
		detect_add=1'b0;
		lfd_state=1'b1;
		fifo_full=1'b0;
		full_state=1'b0;
		laf_state=1'b0;
		for(i=0;i<=payload_len;i=i+1)
		begin	
			@(negedge clock)
				lfd_state=1'b0;
				ld_state=1'b1;
				payload={$random}%256;
				data_in=payload;
				parity=parity^payload;
		end
	@(negedge clock)
		pkt_valid=1'b0;
		data_in=parity;
	@(negedge clock)
		ld_state=1'b0;
end
endtask
initial
begin
	initailize;
	reset_reg;
	packet_generate;
	packet_generate_bad;
end


endmodule*/
