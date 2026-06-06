module digital_watch (
input wire clk,
input wire reset,
output reg [5:0] hours,
output reg [5:0] minutes,
output reg [5:0] seconds
):

reg [31:0] clk_div;

always @(posedge clk) begin
if (reset) clk_div <= 0;
else clk_div <= clk_div + 1;
end

always @(posedge clk) begin
 if (reset) seconds <= 0;
  else if (seconds == 59) seconds <= 0;
  else seconds <= seconds + 1;
end

always @(posedge clk) begin
 if (reset) minutes <= 0;
  else if (seconds == 59) begin
  if (minutes == 59) minutes <= 0;
  else minutes <= minutes + 1;
 end
end

always @(posedge clk) begin
 if (reset) hours <= 0;
 else if (seconds == 59 && minutes == 59) begin
  if (hours == 23) hours <= 0;
  else hours <= hours + 1;
  end
 end

endmodule

Specification:

This module implements a digital watch with counters for seconds, minutes, and hours.

Input: clk (clock), reset.

Counters:

seconds -+0-59

minutes - 0-59

hours - 0-23

Hours increment after 59 minutes and 59 seconds.

The watch resets to 00:00:00 on reset.
