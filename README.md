## ECE230 final lab project 
## Adel Norouzi and Arshia Jizan Group 12

## What We Did and Learned

We built a modulo 60 stopwatch and a loadable down counting timer in Verilog and ran them on a 
Basys 3 board. Each counter is made of six D flip-flops plus logic that decides the next value
the stopwatch uses an adder with an enable (adding 0 pauses it). We also learned that passing the testbench isn't enough, 
since edge cases like pausing at 59 need their own tests.

## Design Note: Independent Reset Using a Mux

Right now `btnC` resets both the stopwatch and the timer at once, so resetting one wipes the other even if you weren't using it.
A better design would route reset through a mux controlled by the mode switch so `btnC` resets only the counter you're 
currently using. This would make the two functions behave like separate apps, keep the hidden counter's value safe, and match how run,
pause and the display already follow the mode. 
