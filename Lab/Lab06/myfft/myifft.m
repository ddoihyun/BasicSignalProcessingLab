function [signal,t] = myifft(spectrum,df)

% function [signal,t] = myifft(spectrum,df)
%
%  spectrum: spectrum of signal
%  df: frequency step (Hz)
%  signal: time domain signal
%  t: time vector in sec

N = length(spectrum);   % number of FFT points
ts = 1/df/N;            % sampling time
fs = 1/ts;              % sampling rate

spectrum = ifftshift(spectrum*fs);
signal = real(ifft(spectrum, N));   % amplitude scaling
t = 0:ts:ts*(N-1);