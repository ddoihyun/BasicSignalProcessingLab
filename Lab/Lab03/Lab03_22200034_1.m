[x,y] = meshgrid(-5:.01:5);
z = sinc(sqrt(x.^2+y.^2));
s = mesh(x,y,z)