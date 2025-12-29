%% 2-D Fourier transform 예제

close all, clear

del = .01;
x = -5:del:5;
y = x;
[xx,yy] = meshgrid(x,y);

%% 2D sinusoid (1)
close all
u = 1; 
v = .5;
z = cos(2*pi*(u*xx+v*yy));
figure, imagesc(z);
c = gray;
colormap(c);
xlabel('x'), ylabel('y')
axis equal, axis tight



%% 2D sinusoid (2)
close all
u = 2; 
v = 1;
z = cos(2*pi*(u*xx+v*yy));
figure, imagesc(z);
c = gray;
colormap(c);
xlabel('x'), ylabel('y')
axis equal, axis tight



%% rectangle
close all
w = zeros(length(x),length(y));
w(abs(x)<=.5, abs(y)<=1) = 1;
figure, imagesc(w)
axis equal, axis tight
c = gray;
colormap(c);



%% circle
close all
w = zeros(length(x),length(y));
for i=1:length(x)
    for j=1:length(y)
        w(i,j) = sqrt(x(i)^2+y(j)^2)<=.5;
    end
end    

figure, imagesc(w)
c = gray;
colormap(c);
axis equal, axis tight