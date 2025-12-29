clear, close all

N=4096;                         % number of FFT points
M=3;                            % 매 박자마다 추출할 tone의 수
beat = 1.125;                   % 한박자 길이 (sec)
playLength = 64;                % trim 후 음원의 길이 (beat)
f_high = 1200; f_low = 300;     % 추출할 tone의 상한과 하한
lambda = 1.4;                  

% read audio
[x,rs]=audioread();
dt = ;                          % sampling time

% trim audio 
% (startInd부터 playLength 박자 길이만큼 trim)
beatLength = floor(rs*beat);         % 한박자에 해당하는 sample의 개수
startInd = 4*rs;                % 음원의 시작점          
x = x(startInd : startInd+playLength*beatLength-1, 1);


%% tone의 추출 및 연주
