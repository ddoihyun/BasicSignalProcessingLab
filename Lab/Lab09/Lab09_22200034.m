close all, clear

[x, fs] = audioread('dingdongdang.mp3');
x = x(:)';

ts = 1/fs;
t = (0:length(x)-1) * ts;

N = 2^15;

% x(t) 재생
sound(x, fs);
pause(length(x)/fs + 1);

% X(f) 생성
[X, f] = myfft(x, ts, N);

% Figure 1
figure;
subplot(2,1,1)
plot(t, x), grid on, hold on;
xlim([0.60, 0.68])
xlabel('Time (s)'), ylabel('x(t)')

subplot(2,1,2)
plot(f, abs(X), 'LineWidth', 1.5), grid on, hold on;
xlim([-1000, 1000]);
xlabel('Frequency (Hz)'), ylabel('|X(f)|')

% 2. AWGN 추가
n = randn(1, length(x)) * 0.15;
r = x + n;
[R, f] = myfft(r, ts, N);

% Figure 2
figure;
subplot(2,1,1)
plot(t, r), grid on, hold on;
xlim([0.60, 0.68]);
xlabel('Time (s)'), ylabel('r(t)')

subplot(2,1,2)
plot(f, abs(R), 'LineWidth', 1.5), grid on, hold on;
xlim([-1000, 1000]);
xlabel('Frequency (Hz)'), ylabel('|R(f)|')

% r(t) 재생
sound(r, fs);
pause(length(r)/fs + 1);

% 3. Butterworth
[b1, a1] = butter(5, [500/(fs/2), 550/(fs/2)], "bandpass");
[b2, a2] = butter(5, [630/(fs/2), 700/(fs/2)], "bandpass");
[b3, a3] = butter(5, [760/(fs/2), 810/(fs/2)], "bandpass");

rf1 = filter(b1, a1, r);
rf2 = filter(b2, a2, r);
rf3 = filter(b3, a3, r);
rf = rf1 + rf2 + rf3;

[Rf, fR] = myfft(rf, ts, N);

% Figure 3
figure;
subplot(2,1,1);
plot(t, rf), grid on
xlim([0.60, 0.68])
xlabel('Time (s)'), ylabel('r_{bpf}(t)')

subplot(2,1,2)
plot(fR, abs(Rf)), grid on
xlim([-1000, 1000])
xlabel('Frequency (Hz)'), ylabel('|R_{bpf}(f)|')

% r_bpf(t) 재생
sound(rf, fs);
pause(length(rf)/fs + 1);

% 4. Moving Average
windowsize = 11;
bb = ones(1, windowsize) * 1/windowsize;
aa = 1;
rmov = filter(bb, aa, r);

[Rmov, fmov] = myfft(rmov, ts, N);

% Figure 4
figure;
subplot(2,1,1)
plot(t, rmov), grid on
xlim([0.60, 0.68])
xlabel('Time (s)'), ylabel('r_{mov}(t)')

subplot(2,1,2)
plot(fmov, abs(Rmov)), grid on
xlim([-1000, 1000])
xlabel('Frequency (Hz)'), ylabel('|R_{mov}(f)|')

% r_mov(t) 재생
sound(rmov, fs);
