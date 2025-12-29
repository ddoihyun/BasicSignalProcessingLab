function [spectrum,f] = myfft(input,ts,N)

% function [spectrum,f] = myfft(input,ts,N)
%
%  input: time domain signal
%  ts: sampling time (sec)
%  N: number of FFT points
%  spectrum: spectrum of signal
%  f: frequency vector in Hz

fs = 1/ts;      % sampling rate
df = fs/N;      % frequency step

spectrum = fft(input, N)/fs;    % amplitude scaling
spectrum = fftshift(spectrum);
f = df:df:df*N;
f = f-median(f);