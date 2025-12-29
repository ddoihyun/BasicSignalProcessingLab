t = 0:.02:2;
x = exp(j*pi*t);
plot(real(x), imag(x), "o"), grid on
axis equal

for t = 0:.02:2;
    x = exp(j*2*pi*t);
    plot(real(x), imag(x), "o"), grid on
    axis equal
    xlim([-1.1 1.1])
    ylim([-1.1 1.1])
    pause(0.1)
    hold on
end