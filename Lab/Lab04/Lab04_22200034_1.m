load template_wave.mat
load wireless_channel.mat

% 1. templateWave plot
figure(1)
plot(templateWave(:,1), templateWave(:,2))
title('Template Wave')
xlabel('Time')
ylabel('Amplitude')

% 2. h_wireless stem plot  
figure(2)
stem(h_wireless(:,1), h_wireless(:,2))
title('Original Wireless Channel Impulse Response')
xlabel('Time')
ylabel('Amplitude')

% 3. Discretization
ts = 0.01;
t = ts:ts:100;
partition = ts/2: ts : 100+ts/2;
index = quantiz(h_wireless(:,1), partition);
h = zeros(size(t));

for x = 1:length(h_wireless(:,1))
    if index(x) > 0 && index(x) <= length(h)
        h(index(x)) = h_wireless(x,2);
    end
end

% 4. Discretized impulse response plot
figure(3)
stem(t, h)
title('Discretized Impulse Response')
xlabel('Time')
ylabel('Amplitude')

% 5. Convolution and plot
r = conv(templateWave(:,2), h);
t2 = 0:ts:(length(r)-1)*ts;

figure(4)
plot(t2, r)
title('Received Signal (Convolution Result)')
xlabel('Time')
ylabel('Amplitude')
xlim([0, max(t2)])