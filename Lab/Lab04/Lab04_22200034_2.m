[guitar, fs] = audioread("guitar.wav", [1,574136]);
[bass, ~] = audioread("bass.wav", [1,574136]);
[drums, ~] = audioread("drums.wav", [1,574136]);

load accoustic_channel.mat

figure(5)
stem(h_accoustic(:,1), h_accoustic(:,2));
title('Original Acoustic Channel');

ts = 1/fs;
duration = length(guitar) * ts;
t = 0:ts:duration;
partition = ts/2: ts : duration-ts/2;

index = quantiz(h_accoustic(:,1), partition);
h = zeros(size(t));

for x = 1:length(h_accoustic)
    if index(x) > 0 && index(x) <= length(h)
        h(index(x)) = h_accoustic(x,2);
    end
end

figure(6)
stem(t, h)
title('Discretized Impulse Response');

r_guitar = conv(guitar, h);
r_bass   = conv(bass, h);
r_drums  = conv(drums, h);

r = r_guitar + r_bass + r_drums;

sig = guitar + bass + drums;

sound(sig, fs)
pause(length(sig)/fs + 1)

sound(r, fs)
