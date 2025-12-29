close all; clear;
[m_stereo, fs] = audioread('Handong_Logo_Song.mp3', [697800, 1343300]);
m = m_stereo(:,1);
ts = 1/fs;
L = length(m);
t = (0:L-1)*ts;
fc = 10000;
order = 5;
fc_msg = 4000;
N = 2^15;
[bLP, aLP] = butter(order, fc_msg/(fs/2), 'low');
mLP = filter(bLP, aLP, m);

[ML, f1] = myfft(mLP, ts, N);
figure(1); plot(f1, abs(ML), 'LineWidth',1.5); grid on;
xlim([-15000,15000]);
title('(1) 메시지 스펙트럼 (-15k~15kHz)');

c = cos(2*pi*fc*t).';
s_DSB = mLP .* c;
figure(2);
plot(t, mLP, 'LineWidth', 1); hold on; plot(t, s_DSB, 'LineWidth', 1);
xlim([0.8,0.82]); grid on;
legend('m_{LP}(t)', 's_{DSB}(t)');
title('(2) 시간영역 : 메시지 vs DSB-SC');

[S_DSB, f2] = myfft(s_DSB, ts, N);
figure(3); plot(f2, abs(S_DSB), 'LineWidth',1.5); grid on;
xlim([-20000,20000]);
title('(3) DSB-SC 신호 스펙트럼 (-20k~20kHz)');

r_DSB = s_DSB;
dem_DSB = r_DSB .* (2*cos(2*pi*fc*t).');
[X_DSB, f3] = myfft(dem_DSB, ts, N);
figure(4); plot(f3, abs(X_DSB), 'LineWidth',1.5); grid on;
xlim([-30000,30000]);
title('(4) x(t) 복조 입력 스펙트럼 (-30k~30kHz)');

m_rec1 = filter(bLP, aLP, dem_DSB);
[MD_DSB, f4] = myfft(m_rec1, ts, N);
figure(5); plot(f4, abs(MD_DSB), 'LineWidth',1.5); grid on;
xlim([-15000,15000]);
title('(5) m_d(t) 복조 결과 스펙트럼 (-15k~15kHz)');
sound(m_rec1, fs);

peak_m = max(abs(mLP)) + eps;
mN = mLP / peak_m;
mu = 0.8;
env = 1 + mu*mN;
s_AM = env .* c;

figure(6); plot(f1, abs(ML), 'LineWidth',1.5); grid on;
xlim([-15000,15000]);
title('(1) 메시지 스펙트럼 재활용 (-15k~15kHz)');

figure(7);
plot(t, mLP, 'LineWidth', 1); hold on; plot(t, s_AM, 'LineWidth', 1);
xlim([0.8,0.82]); grid on;
legend('m_{LP}(t)', 's_{AM}(t)');
title('(2) 시간영역 : 메시지 vs AM');

[S_AM, f5] = myfft(s_AM, ts, N);
figure(8); plot(f5, abs(S_AM), 'LineWidth',1.5); grid on;
xlim([-20000,20000]);
title('(3) Conventional AM 신호 스펙트럼 (-20k~20kHz)');

x_rect = max(s_AM, 0);
[X_ENV, f6] = myfft(x_rect, ts, N);
figure(9); plot(f6, abs(X_ENV), 'LineWidth',1.5); grid on;
xlim([-30000,30000]);
title('(4) x(t) 정류 후 스펙트럼 (-30k~30kHz)');

env_rec = filter(bLP, aLP, x_rect);
env_dc0 = env_rec - mean(env_rec);
[MD_ENV, f7] = myfft(env_dc0, ts, N);
figure(10); plot(f7, abs(MD_ENV), 'LineWidth',1.5); grid on;
xlim([-15000,15000]);
title('(5) m_d(t) 복조 결과 스펙트럼 (-15k~15kHz)');
sound(env_dc0, fs);


function [spectrum, f] = myfft(input, ts, N)
    fs = 1/ts;
    spectrum = fftshift(fft(input, N))/fs;
    f = linspace(-fs/2, fs/2, N);
end
