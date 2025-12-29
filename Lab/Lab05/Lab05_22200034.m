T = 1;                          % 주기
omega_0 = 2 * pi / T;          % 기본 각주파수
N_max = 100;                    % 최대 계수 개수

% 0 <= t < 1: x(t) = t (선형 상승)
% t = 1에서 0으로 급격히 하강 (불연속)
x_t = @(t) mod(t, T);

% 푸리에 계수 계산
n_v = -N_max:N_max;            % 계수 인덱스
x_n = zeros(size(n_v));        % 계수 저장 배열

for idx = 1:length(n_v)
    n = n_v(idx);
    if n == 0
        % DC 성분 (평균값)
        x_n(idx) = integral(x_t, 0, T) / T;
    else
        % n차 푸리에 계수
        integrand = @(t) x_t(t) .* exp(-1j * n * omega_0 * t);
        x_n(idx) = integral(integrand, 0, T) / T;
    end
end

% N = 2, 5, 10, 20에 대해 근사 및 시각화
N_values = [2, 5, 10, 20];
t_values = linspace(-3, 3, 1000);  % 시간 범위

fig = figure('Name', 'Fourier Series Analysis', 'Position', [100, 100, 1200, 900]);
tab_group = uitabgroup(fig);

for idx = 1:length(N_values)
    N = N_values(idx);
    
    % 푸리에 급수 근사 계산
    x_hat = zeros(size(t_values));
    for n = -N:N
        n_idx = n + N_max + 1;
        x_hat = x_hat + x_n(n_idx) * exp(1j * n * omega_0 * t_values);
    end
    
    tab = uitab(tab_group, 'Title', sprintf('N = %d', N));
    
    % 1. 근사된 신호 x_hat(t)
    subplot(3, 1, 1, 'Parent', tab);
    plot(t_values, real(x_hat), 'b-', 'LineWidth', 1.5);
    hold on;
    plot(t_values, x_t(t_values), 'r--', 'LineWidth', 1);
    hold off;
    grid on;
    xlabel('Time (t)', 'FontSize', 11);
    ylabel('x(t)', 'FontSize', 11);
    title(sprintf('Fourier Series Approximation (N = %d)', N), 'FontSize', 12, 'FontWeight', 'bold');
    legend('Approximation \hat{x}(t)', 'Original x(t)', 'Location', 'best');
    xlim([-3, 3]);
    
    % 2. Magnitude Line Spectrum
    subplot(3, 1, 2, 'Parent', tab);
    n_range = -N:N;
    idx_range = n_range + N_max + 1;
    stem(n_range, abs(x_n(idx_range)), 'filled', 'LineWidth', 1.5, 'MarkerSize', 6);
    grid on;
    xlabel('n', 'FontSize', 11);
    ylabel('|x_n|', 'FontSize', 11);
    title(sprintf('Magnitude Line Spectrum (N = %d)', N), 'FontSize', 12, 'FontWeight', 'bold');
    xlim([-N-1, N+1]);
    
    % 3. Phase Line Spectrum
    subplot(3, 1, 3, 'Parent', tab);
    stem(n_range, angle(x_n(idx_range)), 'filled', 'LineWidth', 1.5, 'MarkerSize', 6);
    grid on;
    xlabel('n', 'FontSize', 11);
    ylabel('\angle x_n (radians)', 'FontSize', 11);
    title(sprintf('Phase Line Spectrum (N = %d)', N), 'FontSize', 12, 'FontWeight', 'bold');
    xlim([-N-1, N+1]);
    ylim([-pi, pi]);
    yticks([-pi, -pi/2, 0, pi/2, pi]);
    yticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
end

% Parseval 정리를 이용한 Power 평가 (N = 100)
fprintf('\n=== Parseval 정리 검증 (N = 100) ===\n');

% 시간 영역에서 Power 계산
t_samples = linspace(0, T, 10000);
x_samples = x_t(t_samples);
power_time = sum(abs(x_samples).^2) / length(t_samples);
fprintf('Power (시간 영역): %.3f\n', power_time);

% 주파수 영역에서 Power 계산 (Parseval)
power_freq = sum(abs(x_n).^2);
fprintf('Power (주파수 영역): %.3f\n', power_freq);