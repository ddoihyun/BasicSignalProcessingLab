clear, close all

noise_power = [0 1 2 3];

for idx = 1:length(noise_power)
    figure(idx)
    
    ts = 0.01;  % 샘플링 시간 (us)
    t_template = -0.3:ts:0.3;
    s = cos(5*pi*t_template) .* rectpuls(t_template, 0.6);
    
    t = 0:ts:20;
    x = zeros(1, length(t));
    
    % t=15에서 신호 시작 (ToA = 15 μs)
    start_idx = find(t == 15);
    template_length = length(s);
    x(start_idx:start_idx+template_length-1) = s;

    c = 300;  % m/s
    toa_true = 15;  % μs
    distance_true = (toa_true - 10) * c;  % m
    
    n = randn(size(t));
    sigma = sqrt(noise_power(idx));
    r = x + sigma * n;
    
    % r(t)
    subplot(2,1,1)
    plot(t, r)
    grid on
    xlim([0 20])
    xlabel('Time (μs)')
    ylabel('Amplitude')
    title(['Received Signal r(t), Noise Power = ' num2str(noise_power(idx))])
    
    % y(tau)
    [y, lags] = xcorr(r, s);
    tau = lags * ts;
    
    % y(tau)
    subplot(2,1,2)
    plot(tau, y*ts)
    grid on
    xlim([0 20])
    xlabel('Time Delay (tau)')
    ylabel('Cross-correlation')
    title('Cross-correlation Function y(τ)')
    
    [max_val, max_idx] = max(abs(y));
    toa_estimated = tau(max_idx);
    
    % Calibration
    distance_estimated = (toa_estimated - 10) * c;  % m
    
    distance_error = abs(distance_estimated - distance_true);
    
    fprintf('\n--- Noise Power = %.1f ---\n', noise_power(idx))
    fprintf('ToA (True): %.2f μs\n', toa_true)
    fprintf('ToA (Estimated): %.2f μs\n', toa_estimated)
    fprintf('Distance (True): %.2f m\n', distance_true)
    fprintf('Distance (Estimated): %.2f m\n', distance_estimated)
    fprintf('Distance Error: %.4f m\n', distance_error)
end
