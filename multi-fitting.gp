datafile="combined_data.txt"


SJ1 = 2.0
SJ2 = -3.0

#(H,H,0) line fitting function

g_in1(x) = cos(2*pi*x) + cos(2*pi*x) + cos(2*pi*2*x)
G1(x) = SJ1 *((3+2*g_in1(x)) * (3-g_in1(x)))** 0.5


#(1/3+K,1/3-K,0) line fitting function

g_in2(x) = cos(2*pi*(0.3333+x)) + cos(2*pi*(0.3333-x)) + cos(2*pi*0.6667)
G2(x) = SJ1 * ((3+2*g_in2(x))  * (3-g_in2(x))) ** 0.5

#(1/3,1/3,L) line fitting function, x=L

g_out(x) = cos(pi*x)
G3(x) = ((SJ1 * (3+2*g_in1(0.3333)) + 2 * SJ2 * (-1+g_out(x))) * (SJ1 * (3-g_in1(0.3333)) + 2 * SJ2 * (-1+g_out(x)))) ** 0.5


F(x) = x<1 ? G1(x) : x<3 ? G2(x) : G3(x)

set xrange[0:5]

fit F(x) datafile u 1:2:3 yerror via SJ1,SJ2

plot F(x), datafile u 1:2:3 w yer