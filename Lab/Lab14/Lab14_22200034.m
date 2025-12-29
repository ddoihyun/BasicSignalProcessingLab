clear, close all
index = [3 5 6];

for ind = index
    fc = ind;
    fs1 = 100;
    fs2 = 8;
    ts1 = 1/fs1;
    ts2 = 1/fs2;
    t1 = -2:ts1:2;
    t2 = -2:ts2:2;
    
    % 원신호 생성
    y = cos(2 * pi * fc * t1);
    
    % 샘플링된 신호 생성
    ys = cos(2 * pi * fc * t2);
    
    % interp1을 사용한 보간
    tt = -2:ts1:2;
    yp1 = interp1(t2, ys, tt, 'spline');
    
    % Interpolation formula를 사용한 보간
    B = 4;
    yp2 = zeros(size(t1));
    for k = 1:length(t1)
        yp2(k) = 2*B*ts2 * sum(ys .* sinc(2 * B * (t1(k) - t2)));
    end
    
    figure(ind)
    
    subplot(4,1,1)
    plot(t1, y)
    grid on
    xlabel('time (s)')
    ylabel('amplitude')
    ylim([-1.2, 1.2])
    title(sprintf('Original Signal y(t), fc = %d Hz', fc))
    
    subplot(4,1,2)
    stem(t2, ys)
    grid on
    xlabel('time (s)')
    ylabel('amplitude')
    ylim([-1.2, 1.2])
    title(sprintf('Sampled Signal y_s(t), fs2 = %d Hz', fs2))
    
    subplot(4,1,3)
    plot(tt, yp1)
    grid on
    xlabel('time (s)')
    ylabel('amplitude')
    ylim([-1.2, 1.2])
    title('Interpolated Signal y_{p1}(t) using spline')
    
    subplot(4,1,4)
    plot(t1, yp2)
    grid on
    xlabel('time (s)')
    ylabel('amplitude')
    ylim([-1.2, 1.2])
    title('Interpolated Signal y_{p2}(t) using interpolation formula')
end
