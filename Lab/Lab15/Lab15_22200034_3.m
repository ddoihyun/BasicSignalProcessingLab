clear, close all
 
b = imread('hybrid_image.png');
b = rgb2gray(b);
b = im2double(b);
h3 = fspecial('gaussian',31,5);
h4 = fspecial('laplacian');
b2 = filter2(h3,b);
b3 = filter2(h4,b);
b3 = b3 * 3;  % 밝기와 contrast 조정

figure(3),
subplot(1,3,1), imshow(b)
title('Original Image')
subplot(1,3,2), imshow(b2)
title('Gaussian Filtering')
subplot(1,3,3), imshow(b3)
title('Laplacian Filtering')
