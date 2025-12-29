close all; clear;

[bass, fs] = audioread('bass.wav', [1, 574136]);
[guitar, fs] = audioread('guitar.wav', [1, 574136]);

s = bass + guitar;
ts = 1/fs;
N = 2^15;

[X_bass, f] = myfft(bass, ts, N);
[X_guitar, ~] = myfft(guitar, ts, N);
[X_mix, ~] = myfft(s, ts, N);

figure(1);
plot(f, abs(X_bass), 'b', 'LineWidth', 1);
hold on;
plot(f, abs(X_guitar), 'r', 'LineWidth', 1);
xlim([-1000 1000]);
xlabel('Frequency (Hz)'); ylabel('|X(f)|');
legend('bass','guitar');
title('Bass and Guitar Spectra');

fc_low = 200;
[b_low, a_low] = butter(5, fc_low/(fs/2), 'low');
s_lpf = filter(b_low, a_low, s);
[X_lpf, ~] = myfft(s_lpf, ts, N);

sound(3*s_lpf, fs);
figure(2);
plot(f, abs(X_mix), 'k', 'LineWidth', 1), hold on;
plot(f, abs(X_lpf), 'b', 'LineWidth', 1);
xlim([-1000 1000]);
xlabel('Frequency (Hz)'); ylabel('|X(f)|');
legend('original s', 'lowpass (bass extracted)');
title('Lowpass Filtered Spectrum (Bass Extraction)');

fc_high = 300;
[b_high, a_high] = butter(5, fc_high/(fs/2), 'high');
s_hpf = filter(b_high, a_high, s);
[X_hpf, ~] = myfft(s_hpf, ts, N);

sound(3*s_hpf, fs);
figure(3);
plot(f, abs(X_mix), 'k', 'LineWidth', 1), hold on;
plot(f, abs(X_hpf), 'r', 'LineWidth', 1);
xlim([-1000 1000]);
xlabel('Frequency (Hz)'); ylabel('|X(f)|');
legend('original s', 'highpass (guitar extracted)');
title('Highpass Filtered Spectrum (Guitar Extraction)');
