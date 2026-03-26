function plot_tempo_freq(x, fs, titulo)

N = length(x);

% Eixo do tempo
t = (0:N-1)/fs;

% FFT
X = fft(x);
X = fftshift(X); % centraliza
f = (-N/2:N/2-1)*(fs/N);

figure;

% Tempo
subplot(2,1,1);
plot(t, x);
title([titulo ' - Tempo']);
xlabel('Tempo (s)');
ylabel('Amplitude');
grid on;

% Frequência
subplot(2,1,2);
plot(f, abs(X)/N);
title([titulo ' - Frequência']);
xlabel('Frequência (Hz)');
ylabel('|X(f)|');
grid on;

end
