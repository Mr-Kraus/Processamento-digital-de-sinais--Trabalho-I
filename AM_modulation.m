
[y, fs] = audioread('audio.mp3');
%Verificar se o áudio é estereo ou mono, da pra fazer com as colunas de y
canais = size(y, 2);
if canais == 2
    disp('áudio com dosi canais');
    y_mono = mean(y, 2);
elseif canais == 1
    disp('Apenas um canal');
    y_mono = y;
else
    y_mono = y(:,1);
end

%Temos o audio em mono acho massa pear um gráfico aqui!y_mono

%vou usar f como 100KHz, não sei se é um valor típico, mas me aparenta ser
%bom
fc=100000;
%tx da simulação
f_sim = 1000000;
% razão P/Q para a função resample
[P, Q] = rat(f_sim/fs);
%fazendo a superamostragem
y_sim = resample(y_mono, P, Q);

%Pegar mais um gráfico aqui!y_sim

Ts=1/f_sim;
t = (0:length(y_sim)-1)' * Ts;
%portadora
c = cos(2*pi*fc*t);

%pegar grafico da portadora! c

%modulação
s_mod = y_sim.*c;

%Pegar o Grafico aqui do sinal modulado! s_mod

s_dmod = s_mod.*c;

%Pegar o sinal demodulado com as copias repetidas em 2f! s_dmod

%filtrando e ouvindo o audio:
f_corte = 20000;
% Frequência normalizada
Wn = f_corte / (f_sim/2);
% Filtro Butterworth de ordem 6
[b, a] = butter(6, Wn);
m_recuperado = filtfilt(b, a, s_dmod);
audio_final = resample(m_recuperado, Q, P);
sound(audio_final, fs);



