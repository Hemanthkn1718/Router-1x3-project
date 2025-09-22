/*module router_sync_tb();
reg [1:0]data_in;
reg detect_add,write_enb_reg,clock,resetn,read_enb_0,read_enb_1,read_enb_2,empty_0,empty_1,empty_2,full_0,full_1,full_2;
wire [2:0]write_enb;
wire vld_out_0,vld_out_1,vld_out_2;
wire  soft_reset_0,soft_reset_1,soft_reset_2,fifo_full;

router_sync DUT(clock,resetn,detect_add,data_in,write_enb_reg,vld_out_0,vld_out_1,vld_out_2,read_enb_0,read_enb_1,read_enb_2,write_enb,fifo_full,empty_0,empty_1,empty_2,soft_reset_0,soft_reset_1,soft_reset_2,full_0,full_1,full_2);

initial
begin
	clock=1'b0;
	forever #5 clock=~clock;
end

task initailize;
begin
	{detect_add,write_enb_reg,clock,resetn,read_enb_0,read_enb_1,read_enb_2,full_0,full_1,full_2}=1'b0;
	{empty_0,empty_1,empty_2}=3'b111;
	data_in=2'b11;
end
endtask

task reset;
begin
	@(negedge clock)
		resetn=1'b0;
	@(negedge clock)
		resetn=1'b1;
end
endtask

/*task t1;
begin
	@(negedge clock)
		data_in=2'b00;
		detect_add=1'b1;
		write_enb_reg=1'b1;
		empty_0=1'b0;
		empty_1=1'b1;
		empty_2=1'b1;
		read_enb_0=1'b0;
		full_0=1'b0;
		//repeat(30)
			//	@(negedge clock)
		//#100 read_enb_0=1'b0;	
		
end
endtask

task t2;
begin
	@(negedge clock)
		data_in=2'b01;
		detect_add=1'b1;
		write_enb_reg=1'b1;
		empty_0=1'b1;
		empty_1=1'b0;
		empty_2=1'b1;
		read_enb_1=1'b0;
		full_1=1'b1;
end
endtask

task t3;
begin
	@(negedge clock)
		data_in=2'b10;
		detect_add=1'b1;
		write_enb_reg=1'b1;
		empty_0=1'b1;
		empty_1=1'b1;
		empty_2=1'b0;
		read_enb_2=1'b0;
		full_2=1'b0;
		//repeat(30)
			//	@(negedge clock)
				
		//read_enb_2=1'b0;
			//full_2=1'b1;
end
endtask*/

/*
task stimulus(input [1:0]d_in);
begin
data_in=d_in;
	@(negedge clock);
	if(data_in==2'b00)
		begin
			detect_add=1'b1;
			write_enb_reg=1'b1;
			read_enb_0=1'b0;
			full_0=1'b1;
			empty_0=1'b0;
			
		end
	else if(data_in==2'b01)
		begin
			detect_add=1'b1;
			write_enb_reg=1'b1;
			empty_1=1'b0;
			read_enb_1=1'b0;
			full_1=1'b1;
		end
	else
		begin
			detect_add=1'b1;
			write_enb_reg=1'b1;
			empty_2=1'b0;
			read_enb_2=1'b0;
			full_2=1'b1;
		end
end
endtask


initial
begin
	initailize;
	reset;
	stimulus(2'b00);
#400 stimulus(2'b01);
//#800 stimulus(2'b10);
end
endmodule*/
				
				
	