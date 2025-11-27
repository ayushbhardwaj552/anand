clc;
clear;
close;

N  = 10;  
Tb = 1; 
n  = 100;
Fs = 5/Tb;

t_bit = Tb*(0:n-1)/n; 
t_data = Tb*(0:N*n-1)/n; 

data = round(rand(1, N));
data_nrz = 2*data - 1;

data_expanded = kron(data, ones(1, n));

pairs = matrix(data_nrz, 2, N/2);

Tx = [];
for k = 1:N/2
    I = pairs(1, k);
    Q = pairs(2, k);
    symbol = I*cos(2*%pi*Fs*t_bit) + Q*sin(2*%pi*Fs*t_bit);
    Tx = [Tx symbol];
end

t_total = Tb * (0:length(Tx)-1) / n;

Rx_bits = [];

for k = 1:N/2
    seg = Tx((k-1)*n + 1 : k*n);
    I_dem = seg .* cos(2*%pi*Fs*t_bit);
    I_val = inttrap(t_bit, I_dem)*(2/Tb);
    bit1 = (I_val > 0);

    Q_dem = seg .* sin(2*%pi*Fs*t_bit);
    Q_val = inttrap(t_bit, Q_dem)*(2/Tb);
    bit2 = (Q_val > 0);
    Rx_bits = [Rx_bits bit1 bit2];
end

scf(0); clf();
f = gcf();
f.figure_size = [1400, 700];

subplot(3,1,1);
plot(t_data, data_expanded, 'LineWidth', 2);
title('Input Binary Data');
xlabel('Time'); ylabel('Bit'); xgrid;

subplot(3,1,2);
plot(t_total, Tx);
title("QPSK Modulated Wave");
xlabel("Time"); ylabel("Amplitude");
xgrid;

Rx_bits = bool2s(Rx_bits);
Rx_expanded = kron(Rx_bits, ones(1, n));
t_rx = Tb * (0:(N*n - 1)) / n;
subplot(3,1,3);
plot(t_rx, Rx_expanded, 'LineWidth', 2);
title("Demodulated Binary Data (Expanded)");
xlabel("Time (s)");
ylabel("Bit");
xgrid();


