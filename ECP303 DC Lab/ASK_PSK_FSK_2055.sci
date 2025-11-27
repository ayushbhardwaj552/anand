clc;clear;close;
n_bits = 12;  n = 100;  Tb = 1;              
data = round(rand(1, n_bits));
t_bit = linspace(0, Tb, n); 

fc  = 10;  f1  = 5;   f2  = 2;     
ASK = [];  FSK = [];   PSK = [];

for i = 1:n_bits
    
    ASK_bit = data(i) * sin(2*%pi*fc*t_bit);
    ASK = [ASK ASK_bit];
    
    if data(i) == 1 then
        FSK_bit = cos(2 * %pi * f1 * t_bit);
    else
        FSK_bit = cos(2 * %pi * f2 * t_bit);
    end
    FSK = [FSK FSK_bit];
    
    if data(i) == 1 then
        PSK_bit = sin(2*%pi*fc*t_bit);
    else
        PSK_bit = sin(2*%pi*fc*t_bit + %pi);
    end
    PSK = [PSK PSK_bit];
    
end

tt = linspace(0, n_bits*Tb, length(ASK));
data_step = kron(data, ones(1, n));
tt_bits   = linspace(0, n_bits*Tb, length(data_step));

scf(0);clf();f = gcf();
f.figure_size = [1500, 750];
f.axes_size   = [1300, 650];

subplot(4,1,1);
plot(tt_bits, data_step, 'LineWidth', 2);
title('Input Random Binary Data');
xlabel('Time (s)'); ylabel('Bits');
xgrid(1); a = gca(); a.font_size() = 3;

subplot(4,1,2);
plot(tt, ASK, 'LineWidth', 2);
title('Amplitude Shift Keying (ASK)');
xlabel('Time (s)'); ylabel('Amplitude');
xgrid(1);
a = gca(); a.font_size() = 3;

subplot(4,1,3);
plot(tt, FSK, 'LineWidth', 2);
title('Frequency Shift Keying (Correct FSK Logic)');
xlabel('Time (s)'); ylabel('Amplitude');
xgrid(1); a = gca(); a.font_size() = 3;

subplot(4,1,4);
plot(tt, PSK, 'LineWidth', 2);
title('Phase Shift Keying (PSK)');
xlabel('Time (s)'); ylabel('Amplitude');
xgrid(1); a = gca(); a.font_size() = 3;
show_window();
