`timescale 1ms/1us

module traffic_light_controller (
    input clk,        
    input reset,      
    output reg [1:0] NS, 
    output reg [1:0] EW  
);

    localparam RED    = 2'b00;
    localparam YELLOW = 2'b01;
    localparam GREEN  = 2'b10;

    localparam S0 = 3'd0;  
    localparam S1 = 3'd1;  
    localparam S2 = 3'd2;  
    localparam S3 = 3'd3;  
    localparam S4 = 3'd4;  
    localparam S5 = 3'd5;  

    reg [2:0] state;
    reg [4:0] timer;

    always @(posedge clk) begin
        if (reset) begin
            state <= S0;
            timer <= 0; 
        end else begin
            timer <= timer + 1;

            case (state)
                S0: if (timer == 14) begin state <= S1; timer <= 0; end
                S1: if (timer == 0)  begin state <= S2; timer <= 0; end
                S2: if (timer == 0)  begin state <= S3; timer <= 0; end
                S3: if (timer == 14) begin state <= S4; timer <= 0; end
                S4: if (timer == 0)  begin state <= S5; timer <= 0; end
                S5: if (timer == 0)  begin state <= S0; timer <= 0; end
                default: begin state <= S0; timer <= 0; end
            endcase
        end
    end

    always @(*) begin
        case (state)
            S0: begin NS = GREEN;  EW = RED;    end
            S1: begin NS = YELLOW; EW = RED;    end
            S2: begin NS = RED;    EW = RED;    end
            S3: begin NS = RED;    EW = GREEN;  end
            S4: begin NS = RED;    EW = YELLOW; end
            S5: begin NS = RED;    EW = RED;    end
            default: begin NS = RED; EW = RED; end
        endcase
    end

endmodule
