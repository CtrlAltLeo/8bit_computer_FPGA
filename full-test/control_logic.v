module control_logic(
    input clock,
    //input reset,
    //control signals
    output reg [15:0] ctrl_wd,
    //HLT MI RI RO | IO II CO CI |
    //CE AO AI ALO | SUB BI DI unused
    
    //instruction input
    input [7:0] instruction
    );
    
    //control counter
    reg [2:0] count = 3'b0;
    //reg count_clear = 1'b0;

    always @(negedge clock) begin
        //if (count_clear || count == 3'b100 || reset)
		  /*if (count == 3'b100)
            count <= 3'b000;
        else*/
            count <= count + 1;
    end
    
    wire [6:0] address;
    assign address = {instruction[7:4], count};
    
    
    always @(*) begin
        case (address)
			//case to fetch after reset
			7'b0000000: ctrl_wd = 16'h4200;
			7'b0000001: ctrl_wd = 16'h1480;

            //LDA
            7'b0001000: ctrl_wd = 16'h4200;
            7'b0001001: ctrl_wd = 16'h1480;
            7'b0001010: ctrl_wd = 16'h4800;
            7'b0001011: ctrl_wd = 16'h1020;
            
            //ADD
            7'b0010000: ctrl_wd = 16'h4200;
            7'b0010001: ctrl_wd = 16'h1480;
            7'b0010010: ctrl_wd = 16'h4800;
            7'b0010011: ctrl_wd = 16'h1004;
            7'b0010100: ctrl_wd = 16'h0030;
            
            //OUT
            7'b0011000: ctrl_wd = 16'h4200;
            7'b0011001: ctrl_wd = 16'h1480;
            7'b0011010: ctrl_wd = 16'h0042;
            
            //HLT
            7'b1111000: ctrl_wd = 16'h4200;
            7'b1111001: ctrl_wd = 16'h1480;
            7'b1111010: ctrl_wd = 16'h8000;
            
            //SUB
            7'b0100000: ctrl_wd = 16'h4200;
            7'b0100001: ctrl_wd = 16'h1480;
            7'b0100010: ctrl_wd = 16'h4800;
            7'b0100011: ctrl_wd = 16'h1004;
            7'b0100100: ctrl_wd = 16'h0038;

            //ADDI
            7'b0101000: ctrl_wd = 16'h4200;
            7'b0101001: ctrl_wd = 16'h1480;
            7'b0101010: ctrl_wd = 16'h0804;
            7'b0101011: ctrl_wd = 16'h0030;
            
            //JUMPI
            7'b0110000: ctrl_wd = 16'h4200;
            7'b0110001: ctrl_wd = 16'h1480;
            7'b0110010: ctrl_wd = 16'h0900;
            
            //STO
            7'b0111000: ctrl_wd = 16'h4200;
            7'b0111001: ctrl_wd = 16'h1480;
            7'b0111010: ctrl_wd = 16'h4800;
            7'b0111011: ctrl_wd = 16'h2040;
            
            //CLR
            7'b1000000: ctrl_wd = 16'h4200;
            7'b1000001: ctrl_wd = 16'h1480;
            7'b1000010: ctrl_wd = 16'h0002;
            
            default: ctrl_wd = 16'h0000;
        endcase
    end
	 
	 //probes
	 
	 	test_probes instruction_v (
		.probe  (instruction)   //  probes.probe
	);
	
		test_probes address_v (
		.probe (address)
	);
	
		test_probes ctrl_v (
		.probe (ctrl_wd)
	);

    
endmodule
