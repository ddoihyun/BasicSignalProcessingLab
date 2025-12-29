t = 0:.02:2;
x = exp(j*2*pi*t);
plot3(t,real(x),imag(x),"o"), grid on
axis equal

for t = 0:.02:2;
    x = exp(j*2*pi*t);
    plot3(t,real(x),imag(x),"o"), grid on
    axis equal
    xlim([0 2])
    ylim([-1 1])
    zlim([-1 1])
    pause (0.1)
    hold on
end