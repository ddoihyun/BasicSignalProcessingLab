clear; close all;
t = 0:0.01:3;
f0 = 10;
x1 = zeros(size(t));
x2 = zeros(size(t));
ts = .01;
N = 2048;
 
x1(t <= 1) = t(t <= 1);
x1(t > 1 & t <= 2) = 2 - t(t > 1 & t <= 2);
 
x2(t <= 0.5) = t(t <= 0.5) * 2;
x2(t > 0.5 & t <= 1) = 2 - 2 * t(t > 0.5 & t <= 1);
 
x3 = x1 .* cos(2*pi*f0*t);
 
figure;
plot(t, x1, 'b', t, x2, 'r', t, x3);
xlabel('t');
ylabel('x(t)');
legend('x_1(t)', 'x_2(t)','x_3(t)');
 
 
[X1,f] = myfft(x1,ts,N);
 
 
df = f(2) - f(1);
[x_rec,t_rec] = myifft(X1,df);
 
 
[X2,f] = myfft(x2,ts,N);
 
[x_rec1,t_rec1] = myifft(X2,df);
 
[X3,f] = myfft(x3,ts,N);
 
df = f(2) - f(1);
[x_rec2,t_rec2] = myifft(X3,df);
 
figure;
subplot(3,1,1), plot(t,x1,t,x2,'LineWidth',1.5), grid on;
xlim([0,3]);
 
subplot(3,1,2), plot(f,abs(X1),f, abs(X2),'LineWidth',1.5), grid on;
xlim([-8,8]);
 
subplot(3,1,3), plot(t_rec1,real(x_rec),t_rec1,real(x_rec1), 'linewidth', 1.5), grid on;
xlim([0,3]);
 
figure;
subplot(3,1,1), plot(t,x1,t,x3,'LineWidth',1.5), grid on;
xlim([0,3]);
 
subplot(3,1,2), plot(f,abs(X1),f, abs(X3),'LineWidth',1.5), grid on;
xlim([-15,15]);
 
subplot(3,1,3), plot(t_rec,real(x_rec),t_rec2,real(x_rec2), 'linewidth', 1.5), grid on;
xlim([0,3]);
 
E_time_x1 = sum(abs(x1).^2) * ts;
E_time_x2 = sum(abs(x2).^2) * ts;
E_time_x3 = sum(abs(x3).^2) * ts;
 
E_freq_x1 = sum(abs(X1).^2) * (f(2) - f(1));
E_freq_x2 = sum(abs(X2).^2) * (f(2) - f(1));
E_freq_x3 = sum(abs(X3).^2) * (f(2) - f(1));
 
fprintf('x1 - Time domain energy: %.4f, Frequency domain energy: %.4f\n', E_time_x1, E_freq_x1);
fprintf('x2 - Time domain energy: %.4f, Frequency domain energy: %.4f\n', E_time_x2, E_freq_x2);
fprintf('x3 - Time domain energy: %.4f, Frequency domain energy: %.4f\n', E_time_x3, E_freq_x3);
 
function [spectrum,f] = myfft(input,ts,N)
 
fs = 1/ts;
df = fs/N;
 
spectrum = fft(input, N)/fs;
spectrum = fftshift(spectrum);
 
f = df:df:df*N;
f = f - median(f);
 
end
 
function [signal,t] = myifft(spectrum,df)
 
N = length(spectrum);
ts = 1/df/N;
fs = 1/ts;
 
spectrum = ifftshift(spectrum*fs);
signal = real(ifft(spectrum, N));
t = 0:ts:ts*(N-1);
 
end
