clear, close all
 
y = imread('coin.jpg');
y = rgb2gray(y);
y = im2double(y);
y2 = imnoise(y,'salt & pepper');
h = fspecial('gaussian',9,1);
y3 = filter2(h,y2);
y4 = medfilt2(y2);

figure(2),
subplot(2,2,1), imshow(y)
title('Original Image')
subplot(2,2,2), imshow(y2)
title('Salt & Pepper Noise Added')
subplot(2,2,3), imshow(y3)
title('Gaussian Filtering')
subplot(2,2,4), imshow(y4)
title('Median Filtering')
