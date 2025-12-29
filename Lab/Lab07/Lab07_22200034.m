clear, close all
N=4096;                         % number of FFT points
M=3;                            % 매 박자마다 추출할 tone의 수
beat = 1.125;                   % 한박자 길이 (sec)
playLength = 64;                % trim 후 음원의 길이 (beat)
f_high = 1200; f_low = 300;     % 추출할 tone의 상한과 하한
lambda = 1.4; 

[x, rs] = audioread('school_bell.mp3');
beatLength = floor(rs * beat);

dt = 1 / rs;
startInd = 4 * rs;
x = x(startInd : startInd + playLength * beatLength - 1, 1);

% sound(x, rs);

%% tone의 추출 및 연주
for i = 1:playLength
    y = x((i-1)*beatLength + 1 : i*beatLength);
    
    t = (0:beatLength-1) * dt;
    
    Y = fft(y, N);
    Y_mag = abs(Y);
    
    Y_mag_shift = fftshift(Y_mag);
    
    f_shift = (-N/2 : N/2-1) * rs / N;
    
    idx_plot = find(f_shift >= -1500 & f_shift <= 1500);
    figure(1);
    plot(f_shift(idx_plot), Y_mag_shift(idx_plot));
    xlabel('Frequency (Hz)');
    ylabel('Magnitude');
    title(['Beat ' num2str(i)]);
    
    f = (0:N-1) * rs / N;
    
    peaks = islocalmax(Y_mag);
    
    for j = 1:N
        if f(j) < f_low || f(j) > f_high
            peaks(j) = 0;
        end
    end
    
    tone = f(peaks == 1);
    
    [maxValues, maxIdx] = maxk(Y_mag .* peaks, M);
    toneSelect = f(maxIdx);
    
    y_synth = zeros(size(t));
    for k = 1:M
        y_synth = y_synth + sin(2*pi*toneSelect(k)*t) .* exp(-lambda*t);
    end
    
    y_synth = y_synth / max(abs(y_synth));
    
    sound(y_synth, rs);
    
    pause(beat);
    
end
