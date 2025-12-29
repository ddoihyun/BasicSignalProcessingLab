close all; clear;

fs = 100;
ts = 1/fs;
t  = 0:ts:8;

x = zeros(size(t));
idx1 = (t >= 2) & (t <= 3);
idx2 = (t >  3) & (t <= 4);
x(idx1) = t(idx1) - 2;
x(idx2) = 4 - t(idx2);

N = 2048;
[X,f] = myfft(x, ts, N);

[b1,a1] = butter(5, 1.6/(fs/2), 'low');
[b2,a2] = butter(5, 0.8/(fs/2), 'low');
[b3,a3] = butter(5, 0.4/(fs/2), 'low');

y1 = filter(b1, a1, x);
y2 = filter(b2, a2, x);
y3 = filter(b3, a3, x);

figure(1); grid on; hold on;
plot(t, x, 'k', 'LineWidth', 1.5);
plot(t, y1, 'b');
plot(t, y2, 'r');
plot(t, y3, 'g');
xlim([0 8]);
xlabel('t (s)'); ylabel('Amplitude');
legend('x(t)', 'fc=1.6 Hz', 'fc=0.8 Hz', 'fc=0.4 Hz', 'Location','best');

[Y1, f1] = myfft(y1, ts, N);
[Y2, f2] = myfft(y2, ts, N);
[Y3, f3] = myfft(y3, ts, N);

figure(2); grid on; hold on;
plot(f,  abs(X),  'k', 'LineWidth', 1.5);
plot(f1, abs(Y1), 'b');
plot(f2, abs(Y2), 'r');
plot(f3, abs(Y3), 'g');
xlim([-3 3]);
xlabel('f (Hz)'); ylabel('|Spectrum|');
legend('X(f)', 'X_{pf} (1.6 Hz)', 'X_{pf} (0.8 Hz)', 'X_{pf} (0.4 Hz)', 'Location','best');
