% AWGN channel에서 image data를 BPSK로 전송

clear, close all

% image data를 bit stream으로 변환
x = imread('cameraman.jpg');
x_gray = rgb2gray(x);
x_bin = dec2bin(x_gray);
x_bit = double(x_bin)-48;
x_bipolar = x_bit*2 - 1;


% in case of no error
demod_bit = x_bit;

% demodulated bit stream을 image data로 변환
demod_bin = num2str(demod_bit);
demod_data = bin2dec(demod_bin);
demod_data = uint8(demod_data);
demod_gray = reshape(demod_data,256,256);

