% 2-D Fourier transform 예제
close all, clear
 
del = .01;
x = -5:del:5;
y = x;
[xx,yy] = meshgrid(x,y);
 
% 2D sinusoid (1)
u = 1;
v = .5;
z = cos(2*pi*(u*xx+v*yy));

figure(1), imagesc(z)
colormap(gray)
xlabel('x'), ylabel('y')
axis equal, axis tight
title('2D sinusoid (1) - Signal')

Z = fft2(z);
Z = fftshift(Z);
figure(2), imagesc(abs(Z))
axis equal, axis tight
axis([401,601,401,601])
title('2D sinusoid (1) - Magnitude Spectrum')
 
% 2D sinusoid (2)
u = 2;
v = 1;
z = cos(2*pi*(u*xx+v*yy));

figure(3), imagesc(z)
colormap(gray)
xlabel('x'), ylabel('y')
axis equal, axis tight
title('2D sinusoid (2) - Signal')

Z = fft2(z);
Z = fftshift(Z);
figure(4), imagesc(abs(Z))
axis equal, axis tight
axis([401,601,401,601])
title('2D sinusoid (2) - Magnitude Spectrum')
 
% rectangle
w = zeros(length(x),length(y));
w(abs(x)<=.5, abs(y)<=1) = 1;

figure(5), imagesc(w)
colormap(gray)
axis equal, axis tight
title('Rectangle - Signal')

Z = fft2(w);
Z = fftshift(Z);
figure(6), imagesc(abs(Z))
axis equal, axis tight
axis([401,601,401,601])
title('Rectangle - Magnitude Spectrum')
 
% circle
w = zeros(length(x),length(y));
for i=1:length(x)
    for j=1:length(y)
        w(i,j) = sqrt(x(i)^2+y(j)^2)<=.5;
    end
end   

figure(7), imagesc(w)
colormap(gray)
axis equal, axis tight
title('Circle - Signal')

Z = fft2(w);
Z = fftshift(Z);
figure(8), imagesc(abs(Z))
axis equal, axis tight
axis([401,601,401,601])
title('Circle - Magnitude Spectrum')
