`include "../config.svh"

module lab_top
# (
    parameter  //clk_mhz       = 50,
               w_key         = 5,
               w_sw          = 16,
               w_led         = 16,
               w_digit       = 4
            //    w_gpio        = 100,

            //    screen_width  = 640,
            //    screen_height = 480,

            //    w_red         = 4,
            //    w_green       = 4,
            //    w_blue        = 4,

            //    w_x           = $clog2 ( screen_width  ),
            //    w_y           = $clog2 ( screen_height )
)
(
    // input                        clk,
    // input                        slow_clk,
    // input                        rst,

    // Keys, switches, LEDs

    input        [w_key   - 1:0] key,
    input        [w_sw    - 1:0] sw,
    output logic [w_led   - 1:0] led,

    // A dynamic seven-segment display

    output logic [          7:0] seg,   //abcdefgh,
    output logic [w_digit - 1:0] an

    // Graphics

    // input        [w_x     - 1:0] x,
    // input        [w_y     - 1:0] y,

    // output logic [w_red   - 1:0] red,
    // output logic [w_green - 1:0] green,
    // output logic [w_blue  - 1:0] blue,

    // Microphone, sound output and UART

    // input        [         23:0] mic,
    // output       [         15:0] sound,

    // input                        uart_rx,
    // output                       uart_tx,

    // General-purpose Input/Output

    //inout        [w_gpio  - 1:0] gpio
);

    //------------------------------------------------------------------------

       assign led        = '0;
    // assign abcdefgh   = '0;
    // assign digit      = '0;
    //    assign red        = '0;
    //    assign green      = '0;
    //    assign blue       = '0;
    //    assign sound      = '0;
    //    assign uart_tx    = '1;

    //------------------------------------------------------------------------

    //   --a--
    //  |     |
    //  f     b
    //  |     |
    //   --g--
    //  |     |
    //  e     c
    //  |     |
    //   --d--  h

    typedef enum bit [7:0]
    {
        F     = 8'b1000_1110,
        P     = 8'b1000_1100,
        G     = 8'b1000_0010,
        A     = 8'b1000_1000,
        S     = 8'b1001_0010,
        space = 8'b1000_0000
    }
    seven_seg_encoding_e;

    // wire [7:0]           abcdefgh = key [0] ? P : F;
    // wire [w_digit - 1:0] digit    = w_digit' (key [1] ? 4'b1110 : 4'b1101);

    //------------------------------------------------------------------------------------------

    // Exercise 1: Display the first letters
    // of your first name and last name instead.

    // wire [7:0]           abcdefgh = key [0] ? A : S;
    // wire [w_digit - 1:0] digit    = w_digit' (key [0] ? 4'b1110 : 4'b1101);

    //------------------------------------------------------------------------------------------

    // Exercise 2: Display letters of a 4-character word
    // using this code to display letter of FPGA as an example

    
    seven_seg_encoding_e letter;

    bit [w_digit - 1:0] digit = '1;

    always_comb
      priority case (4' (sw))
      4'b1000: begin letter = F;     digit = w_digit' (~sw); end
      4'b0100: begin letter = P;     digit = w_digit' (~sw); end
      4'b0010: begin letter = G;     digit = w_digit' (~sw); end
      4'b0001: begin letter = A;     digit = w_digit' (~sw); end
      default: begin letter = space; digit = '1;             end
      endcase

    wire [7:0] abcdefgh  = letter;
    
    //------------------------------------------------------------------------------------------

    assign seg = 8' (abcdefgh);
    assign an  = w_digit' (digit);

endmodule
