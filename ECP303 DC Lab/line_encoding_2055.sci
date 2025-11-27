clc; clear; close;
n_bits = 10;  n = 50;   Tb = 1;
data = round(rand(1, n_bits));
t = 0 : Tb/n : Tb*n_bits - Tb/n;
Unrz_signal = zeros(1, length(t)); Urz_signal  = zeros(1, length(t));
Pnrz_signal = zeros(1, length(t)); Prz_signal  = zeros(1, length(t));

for i = 1:n_bits
    for j = 1:n
        idx = (i-1)*n + j;
        bit = data(i);
        Unrz_signal(idx) = bit;
        if bit == 1 & j <= n/2 then
            Urz_signal(idx) = 1;
        else
            Urz_signal(idx) = 0;
        end
        if bit == 1 then
            Pnrz_signal(idx) = 1;
        else
            Pnrz_signal(idx) = -1;
        end
        if j <= n/2 then
            if bit == 1 then
                Prz_signal(idx) = 1;
            else
                Prz_signal(idx) = -1;
            end
        else
            Prz_signal(idx) = 0;
        end
    end
end

data_expanded = kron(data, ones(1, n));
scf(0); clf(); f = gcf(); 
f.figure_size = [1400, 700];  f.axes_size   = [1200, 600];  

subplot(5,1,1);
plot(t, data_expanded, 'LineWidth', 2);
title('Input Binary Data'); xlabel('Time (s)'); ylabel('Bits'); xgrid(1);
a = gca(); a.font_size = 3; 

subplot(5,1,2);
plot(t, Unrz_signal, 'LineWidth', 2); 
title('Unipolar NRZ'); xlabel('Time (s)'); ylabel('Amplitude'); xgrid(1);
a = gca(); a.font_size = 3;

subplot(5,1,3);
plot(t, Urz_signal, 'LineWidth', 2);
title('Unipolar RZ');
xlabel('Time (s)');
ylabel('Amplitude');
xgrid(1); a = gca(); a.font_size = 3;

subplot(5,1,4);
plot(t, Pnrz_signal, 'LineWidth', 2);
title('Polar NRZ');
xlabel('Time (s)');
ylabel('Amplitude');
xgrid(1); a = gca(); a.font_size = 3;

subplot(5,1,5);
plot(t, Prz_signal, 'LineWidth', 2);
title('Polar RZ');
xlabel('Time (s)');
ylabel('Amplitude');
xgrid(1); a = gca(); a.font_size = 3;

