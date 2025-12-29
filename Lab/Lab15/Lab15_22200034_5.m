close all, clear
 
c = imread('cubic.jpg');
c = rgb2gray(c);
c = im2double(c);

% 원본 이미지 FFT
Z = fft2(c);
Z = fftshift(Z);

% Gaussian filter 생성 및 적용
h5 = fspecial('gaussian',31,9);
c2 = filter2(h5,c);

% Gaussian filtering 후 FFT
Z2 = fft2(c2);
Z2 = fftshift(Z2);

% 4개 이미지 display
figure,
subplot(2,2,1), imshow(c)
title('Original Image')

subplot(2,2,2), imagesc(abs(Z))
axis equal, axis tight
axis([279,429,226,376])
title('Original - Magnitude Spectrum')
colorbar

subplot(2,2,3), imshow(c2)
title('Gaussian Filtered Image')

subplot(2,2,4), imagesc(abs(Z2))
axis equal, axis tight
axis([279,429,226,376])
title('Filtered - Magnitude Spectrum')
colorbar
