clc; clear; close;
n_bits = 14;  
Tb = 1;
n = 100;
data = round(rand(1, n_bits));
t = 0:Tb/n:Tb*n_bits-(Tb/n);

manchester  = zeros(1, length(t));
bipolar_nrz = zeros(1, length(t)); bipolar_rz  = zeros(1, length(t));
last_polarity_nrz = -1;
last_polarity_rz = -1;

for i = 1:n_bits

      if data(i) == 1 then
        manchester((i-1)*n+1:(i-1)*n+n/2) = 1;
        manchester((i-1)*n+n/2+1:i*n) = -1;
    else
        manchester((i-1)*n+1:(i-1)*n+n/2) = -1;
        manchester((i-1)*n+n/2+1:i*n) = 1;
    end

    if data(i) == 1 then
        last_polarity_nrz = -last_polarity_nrz;
        bipolar_nrz((i-1)*n+1:i*n) = last_polarity_nrz;
    else
        bipolar_nrz((i-1)*n+1:i*n) = 0; 
    end

    if data(i) == 1 then
        last_polarity_rz = -last_polarity_rz; 
        bipolar_rz((i-1)*n+1:(i-1)*n+n/2) = last_polarity_rz;
        bipolar_rz((i-1)*n+n/2+1:i*n) = 0;
    else
        bipolar_rz((i-1)*n+1:i*n) = 0;
    end
end

data_expanded = kron(data, ones(1, n));
scf(0);  clf() ; f = gcf();
f.figure_size = [1400, 700];
f.axes_size   = [1200, 600];

subplot(4,1,1);
plot(t, data_expanded, 'LineWidth', 2);
title('Input Random Binary Data'); xlabel('Time (s)'); ylabel('Bits'); xgrid(1);
a = gca(); a.font_size = 3;

subplot(4,1,2);
plot(t, manchester, 'LineWidth', 2);
title('Manchester Line Coding'); xlabel('Time (s)'); ylabel('Amplitude'); xgrid(1);
a = gca(); a.font_size = 3;

subplot(4,1,3);
plot(t, bipolar_nrz, 'LineWidth', 2);
title('Bipolar NRZ'); xlabel('Time (s)'); ylabel('Amplitude'); xgrid(1);
a = gca(); a.font_size = 3;

subplot(4,1,4);
plot(t, bipolar_rz, 'LineWidth', 2);
title('Bipolar RZ'); xlabel('Time (s)'); ylabel('Amplitude'); xgrid(1);
a = gca(); a.font_size = 3;
