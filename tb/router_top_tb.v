module router_top_tb;
reg [7:0]data_in;
reg clock,resetn,read_enb_0,read_enb_1,read_enb_2,pkt_valid;
wire [7:0]data_out_0,data_out_1,data_out_2;
wire valid_out_0,valid_out_1,valid_out_2,busy,error;
integer i;
router_top DUT(clock,resetn,read_enb_0,read_enb_1,read_enb_2,pkt_valid,data_in,data_out_0,data_out_1,data_out_2,valid_out_0,valid_out_1,valid_out_2,error,busy);
initial
begin
	clock=1'b0;
	forever #5 clock=~clock;
end

task reset_top;
begin
	@(negedge clock)
		resetn=1'b0;
	@(negedge clock)
		resetn=1'b1;
end
endtask

task initailize;
begin
	data_in=8'b0;
	resetn=1'b1;
	{read_enb_0,read_enb_1,read_enb_2,pkt_valid}=4'b0;
end
endtask

task packet_8;
reg [7:0] header,payload,parity;
reg [1:0]addr;
reg [5:0]payload_len;
begin
	@(negedge clock)
		wait(!busy)
		pkt_valid=1'b1;
		addr=2'b00;
		payload_len=6'd8;
		header={payload_len,addr};
		data_in=header;
		parity=8'h0;
		parity=parity^header;
		$write("%d",parity);
	@(negedge clock)
		wait(!busy)
			for(i=0;i<payload_len;i=i+1)
			begin
				@(negedge clock)
				wait(!busy)
					payload={$random}%256;
					data_in=payload;
					parity=parity^data_in;
					$write("%d",parity);
			end
	@(negedge clock)
		wait(!busy)
		pkt_valid=1'b0;
		data_in=parity;
		//read_enb_0=1'b1;
		$write("parity=%d",parity);
end
endtask

task packet_14;
reg [7:0] header,payload,parity;
reg [1:0]addr;
reg [5:0]payload_len;
begin
	@(negedge clock)
		wait(!busy)
	//	read_enb_1=1'b1;
		pkt_valid=1'b1;
		addr=2'b01;
		payload_len=6'd14;
		header={payload_len,addr};
		data_in=header;
		parity=8'h0;
		parity=parity^header;
		$write("%d\t",parity);
		@(negedge clock)
		@(negedge clock)
			for(i=0;i<payload_len;i=i+1)
			begin
				@(negedge clock)
				wait(!busy)
					payload={$random}%256;
					data_in=payload;
					parity=parity^data_in;
					$write("%d\t",parity);
			end
	@(negedge clock)
		wait(!busy)
		pkt_valid=1'b0;
		data_in=parity;
		$monitor("parity=%d",parity);
		read_enb_1=1'b1;
end
endtask

task packet_20;
reg [7:0] header,payload,parity;
reg [1:0]addr;
reg [5:0]payload_len;
begin
	@(negedge clock)
		wait(!busy)
		//read_enb_2=1'b1;
		pkt_valid=1'b1;
		addr=2'b10;
		payload_len=6'd20;
		header={payload_len,addr};
		data_in=header;
		parity=8'h0;
		parity=parity^header;
		$write("%d",parity);
		@(negedge clock)
		@(negedge clock)
			for(i=0;i<payload_len;i=i+1)
			begin
				@(negedge clock)
				wait(!busy)
					payload={$random}%256;
					data_in=payload;
					parity=parity^data_in;
					/*if(i==4'd0)
					begin
						read_enb_2=1'b1;
					end*/
					$write("%d\t",parity);
			end
	@(negedge clock)
		wait(!busy)
		pkt_valid=1'b0;
		data_in=parity;
		$monitor("parity=%d",parity);
end
endtask

initial
begin
	initailize;
	reset_top;
//	packet_8;
//	read_enb_0=1'b1;
	packet_14;
//	read_enb_1=1'b1;
//   packet_20;
//	read_enb_2=1'b1;
end
/*initial
fork
#180 read_enb_2=1'b1;
#180 read_enb_1=1'b1;
#180 read_enb_0=1'b1;
join*/
endmodule
