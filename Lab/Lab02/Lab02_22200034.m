ts = 0.01;
t = 0:ts:8;
u1 = t >= 0;
u2 = t >= 1;
x = 2*exp(-2*t).*u1 + exp(-(t-1)).*u2;
plot(t,x),grid on
sum(x)*ts