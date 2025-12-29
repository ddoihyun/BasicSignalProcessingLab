clear; close all;

% 공통 설정
x = imread('cameraman.jpg');
x_gray = rgb2gray(x);       
x_bin = dec2bin(x_gray, 8); 
x_bit = reshape(double(x_bin) - 48, 1, []); 
x_bipolar = x_bit * 2 - 1;  

fc = 1000;           
fs = 20000;          
ts = 1 / fs;        
T = 0.002;          
num_bits = length(x_bipolar);
t = 0:ts:T-ts;      
template_signal = cos(2 * pi * fc * t); 

% σ = 5, 10 각각 실행
sigma_values = [5, 10];

for idx = 1:length(sigma_values)
    noise_std_dev = sigma_values(idx);
    
    % BPSK 변조
    bpsk_signal = repelem(x_bipolar, length(t)) .* repmat(template_signal, 1, num_bits);
    
    % AWGN 추가
    noise = noise_std_dev * randn(1, length(bpsk_signal)); 
    rx_signal = bpsk_signal + noise; 
    
    % 복조
    mixer_output = rx_signal .* repmat(template_signal, 1, num_bits);
    
    num_samples_per_bit = length(t);
    demod_bit = zeros(1, num_bits);
    for i = 1:num_bits
        start_index = (i-1) * num_samples_per_bit + 1;
        end_index = i * num_samples_per_bit;
        demod_bit(i) = sum(mixer_output(start_index:end_index)); 
    end
    
    demod_bit = sign(demod_bit);  
    demod_bit = (demod_bit + 1) / 2; 
    
    % Error rate 계산
    bit_errors = sum(demod_bit ~= x_bit); 
    error_rate = bit_errors / num_bits;   
    
    fprintf('σ = %d: Bit Error Rate (BER) = %.4f\n', noise_std_dev, error_rate);
    
    % 이미지 복원
    demod_bin = reshape(char(demod_bit + '0'), [], 8); 
    demod_data = uint8(zeros(size(demod_bin, 1), 1));
    for i = 1:size(demod_bin, 1)
        demod_data(i) = bin2dec(demod_bin(i, :));
    end
    demod_gray = reshape(demod_data, size(x_gray)); 
    
    % 결과 Plot
    figure;
    subplot(1, 2, 1);
    imshow(x_gray);
    title('Original Image');
    
    subplot(1, 2, 2);
    imshow(demod_gray);
    title(sprintf('Received Image (σ = %d, BER = %.4f)', noise_std_dev, error_rate));
end
