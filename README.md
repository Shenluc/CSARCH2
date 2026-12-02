# CSARCH2

Debug Mode: 
C | 2.2972 | 36.6788 | 564.7006
A | 0.7558 | 12.2741 | 209.4920
Both C and Asm have the same Dot Product Results
with -O0 and -g and avoiding optimization
Assembly seems to be consistently faster than C in Averages times by about 
Using the Formula of (TimeC - TimeAsm / TimeC)*100
67.10% | 66.54% | 62.90%
So it's a Significant Difference.

Release: 
C | 0.6060 | 12.2883 | 248.6696
A | 0.6073 | 14.6069 | 197.9314
Both C and Asm hvae ths same Dot Product Results
With -O2 allowing GCC to optimize the code 
C is Faster by 0.21%~ in 2^20 case
While C is faster in 2^24 and Assembly in 2^28 cases by 15.87% and 20.40%~ Respectively
Neither guarantees faster performance, with C Doing better on smaller Vector Sizes, whilst Assembly doing better on the largest Vector Size
