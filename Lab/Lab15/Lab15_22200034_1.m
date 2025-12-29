clear, close all

x = imread('cameraman.jpg');
x = rgb2gray(x);
x = im2double(x);
x2 = imnoise(x,'gaussian',0,0.003);
h = fspecial('gaussian',9,1);
x3 = filter2(h,x2);
x4 = medfilt2(x2);

figure(1),
subplot(2,2,1), imshow(x)
title('Original Image')
subplot(2,2,2), imshow(x2)
title('Gaussian Noise Added')
subplot(2,2,3), imshow(x3)
title('Gaussian Filtering')
subplot(2,2,4), imshow(x4)
title('Median Filtering')
