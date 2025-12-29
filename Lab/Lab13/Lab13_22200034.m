clear, close all

% 1. 데이터 로드
load('localization.mat')

% 2. 전체 영역 지정
searchRes = 3;  % meters
x = -2000:searchRes:2000;
y = -4000:searchRes:4000;

% 3. 검색 영역 지정 (전체 영역과 동일)
[X, Y] = ndgrid(x, y);

% 4. 수신 신호 기반 거리 추정
ts = 0.01;  % 샘플링 시간 (us)
t_template = -0.3:ts:0.3;
template = cos(5*pi*t_template) .* rectpuls(t_template, 0.6);

c = 300;
measDist = zeros(1, size(beacon, 1));

for j = 1:size(beacon, 1)
    [y_corr, lags] = xcorr(receivedSignal(j, :), template);
    tau = lags * ts;
    [~, max_idx] = max(y_corr);
    toa_estimated = tau(max_idx);
    measDist(j) = toa_estimated * c;
end

fprintf('Estimated distances from beacons:\n')
for j = 1:length(measDist)
    fprintf('Beacon %d: %.2f m\n', j, measDist(j))
end

% 5. 검색 영역 내 모든 위치에서 squared error 계산
xx = X(:);
yy = Y(:);
squared_error = zeros(size(xx));

for i = 1:length(xx)
    se = 0;
    for j = 1:size(beacon, 1)
        dist_calc = sqrt((xx(i) - beacon(j,1))^2 + (yy(i) - beacon(j,2))^2);
        se = se + (dist_calc - measDist(j))^2;
    end
    squared_error(i) = se;
end

% 6. Squared error 최소화하는 위치 선택
[minError, minIdx] = min(squared_error);
estimatedPosition = [xx(minIdx), yy(minIdx)];

% 7. Positioning error 계산
posError = sqrt((estimatedPosition(1) - truePosition(1))^2 + (estimatedPosition(2) - truePosition(2))^2);

fprintf('\nTrue Position: [%.2f, %.2f] m\n', truePosition(1), truePosition(2))
fprintf('Estimated Position: [%.2f, %.2f] m\n', estimatedPosition(1), estimatedPosition(2))
fprintf('Positioning Error: %.4f m\n', posError)
fprintf('Minimum Squared Error: %.4e\n', minError)

% 8. Squared error를 dB로 변환하여 contourf plot
squared_error_matrix = reshape(squared_error, length(x), length(y));
squared_error_normalized = squared_error_matrix / minError;
squared_error_dB = 10*log10(squared_error_normalized);

figure
contourf(x, y, squared_error_dB', 50)
axis equal
hold on

% 9. 실제 위치와 추정 위치 표시
plot(truePosition(1), truePosition(2), 'ro', 'MarkerSize', 10, 'LineWidth', 2)
plot(estimatedPosition(1), estimatedPosition(2), 'rx', 'MarkerSize', 10, 'LineWidth', 2)
plot(beacon(:,1), beacon(:,2), 'gs', 'MarkerSize', 8, 'LineWidth', 2)

legend('', 'True Position', 'Estimated Position', 'Beacons', 'Location', 'northeast')
colorbar
xlabel('X Position (m)')
ylabel('Y Position (m)')
title('Localization: Squared Error (dB)')
grid on

xlim([estimatedPosition(1)-30, estimatedPosition(1)+30])
ylim([estimatedPosition(2)-30, estimatedPosition(2)+30])
