# CSARCH2
![Debug Mode](Screenshot%202026-12-02%20220421.png)

Debug Mode: 
C | 2.2972 | 36.6788 | 564.7006

A | 0.7558 | 12.2741 | 209.4920

Both C and Asm have the same Dot Product Results

-O0 and -g and avoiding optimization

Assembly seems to be consistently faster than C in Averages times by about 

67.10% | 66.54% | 62.90%

Using the Formula of (TimeC - TimeAsm / TimeC)*100

So it's a Significant Difference in speed when using Assembly over C

![Release Mode](Screenshot%202026-12-02%2022047.png)

Release: 
C | 0.6060 | 12.2883 | 248.6696

A | 0.6073 | 14.6069 | 197.9314
Both C and Asm hvae ths same Dot Product Results

With -O2 allowing GCC to optimize the code 

C is Faster by 0.21%~ in 2^20 and 2^24 cases and Assembly in 2^28 cases by 15.87% and 20.40%~ Respectively

Neither guarantees faster performance, with C Doing better on smaller Vector Sizes, whilst Assembly doing better on the largest Vector Size.

Although the Results and future runs may suggest that the differences may be 'negligible' or roughly equivalent.
