T = 1;          // Bit duration in seconds
Fs = 1000;      // Sampling frequency (samples per second)
t = 0:1/Fs:T;   // Time vector for 1 bit (0 to 1 second, step = 1/Fs)
data = [1 0 1 1 0 1 0]; // Input binary sequence
A = 1;

signal_input = [];
for i = 1:length(data)
    signal_input = [signal_input, data(i)*ones(1, T*Fs)];
end
time_input = (0:length(signal_input)-1)/Fs;
// --- Bipolar NRZ ---
signal_bipolar_nrz = [];
last_pulse = -A;   
for i = 1:length(data)
    if data(i) == 1 then
        last_pulse = -last_pulse;
        signal_bipolar_nrz = [signal_bipolar_nrz, last_pulse*ones(1, T*Fs)];
    else
        signal_bipolar_nrz = [signal_bipolar_nrz, zeros(1, T*Fs)];
    end
end
time_bipolar_nrz = (0:length(signal_bipolar_nrz)-1)/Fs;
// --- Bipolar RZ ---
signal_bipolar_rz = [];
last_pulse = -A;
for i = 1:length(data)
    if data(i) == 1 then
        last_pulse = -last_pulse;
        signal_bipolar_rz = [signal_bipolar_rz, last_pulse*ones(1, T*Fs/2), zeros(1, T*Fs/2)];
    else
        signal_bipolar_rz = [signal_bipolar_rz, zeros(1, T*Fs)];
    end
end
time_bipolar_rz = (0:length(signal_bipolar_rz)-1)/Fs;
// --- Manchester ---
signal_manchester = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_manchester = [signal_manchester, A*ones(1, T*Fs/2), -A*ones(1, T*Fs/2)];
    else
        signal_manchester = [signal_manchester, -A*ones(1, T*Fs/2), A*ones(1, T*Fs/2)];
    end
end
time_manchester = (0:length(signal_manchester)-1)/Fs;

// --- Plotting ---
f = figure("Figure_name", "Input Signal and Encodings"); clf(f);
// Input signal subplot
subplot(2,2,1);
plot(time_input, signal_input, 'k', 'LineWidth', 2);
title('Input Signal'); xlabel('Time (s)'); ylabel('Amplitude');
xgrid(); a = gca();
a.data_bounds = [0, -0.2; max(time_input), 1.2];
// Bipolar NRZ subplot
subplot(2,2,2);
plot(time_bipolar_nrz, signal_bipolar_nrz, 'b', 'LineWidth', 2);
title('Bipolar NRZ (AMI)');
xlabel('Time (s)'); ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -A*1.2; max(time_bipolar_nrz), A*1.2];
// Bipolar RZ subplot
subplot(2,2,3);
plot(time_bipolar_rz, signal_bipolar_rz, 'r', 'LineWidth', 2);
title('Bipolar RZ ( AMI)');
xlabel('Time (s)');ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -A*1.2; max(time_bipolar_rz), A*1.2];
// Manchester subplot
subplot(2,2,4);
plot(time_manchester, signal_manchester, 'm', 'LineWidth', 2);
title('Manchester Encoding');
xlabel('Time (s)'); ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -A*1.2; max(time_manchester), A*1.2];
suptitle('Input Signal and Encodings');
