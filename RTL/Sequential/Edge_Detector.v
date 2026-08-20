    `timescale 1ns / 1ps
    
    
    module Edge_Detector(
            
            input  enb,
            input  clk,
            input  rst,
            output start_pulse
        );
        
            
            reg enb_prev;
            
            
            always@(posedge clk)
            begin
            if(rst)
                    enb_prev <= 1'b0;
                    
            else
                    enb_prev <= enb ;  // when enb is 1 then only we will proceed to the pulse generation
            end
            
            and A1(start_pulse, enb, ~enb_prev);
            
            
    endmodule
