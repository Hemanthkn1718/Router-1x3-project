/*module router_fifo_tb();
reg clock,resetn,write_enb,soft_reset,read_enb,lfd_state;
reg [7:0]data_in;
wire [7:0]data_out;
wire empty,full;

integer k;

router_fifo DUT(
    .clock(clock), 
    .resetn(resetn), 
    .write_enb(write_enb), 
    .soft_reset(soft_reset), 
    .read_enb(read_enb), 
    .data_in(data_in), 
    .lfd_state(lfd_state), 
    .empty(empty), 
    .data_out(data_out), 
    .full(full)
    );

initial
begin
	clock=1'b0;
	forever #5 clock=~clock;
end

task initailize;
begin
	{clock,write_enb,soft_reset,read_enb,lfd_state,data_in}=0;
end
endtask

task reset_fifo;
begin
	@(negedge clock);
		resetn=1'b0;
	@(negedge clock);
		resetn=1'b1;
end
endtask

task soft_reset_fifo;
begin
	@(negedge clock);
		soft_reset=1'b1;
	@(negedge clock);
		soft_reset=1'b0;
end
endtask
	
task write;
reg [7:0]payload_data,parity,header;
reg [5:0]payload_len;
reg [1:0]addr;
begin
		@(negedge clock);
		payload_len=6'd14;
		addr=2'b01;
		header={payload_len,addr};
		data_in=header;
		lfd_state=1'b1;
		write_enb=1'b1;
		read_enb=1'b0;
		for(k=0;k<payload_len;k=k+1)
		begin	
			@(negedge clock)
			lfd_state=1'b0;
			payload_data={$random}%256;
			data_in=payload_data;
		end
		@(negedge clock)
		parity={$random}%256;
		data_in=parity;
end
endtask

task read(input a);
begin
	@(negedge clock);
		read_enb=a;
		write_enb=1'b0;
end
endtask
	
initial
begin
initailize;
reset_fifo;
soft_reset_fifo;
write;
read(1'b1);
write;
read(1'b1);
end
endmodule*/
