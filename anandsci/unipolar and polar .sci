T = 1;          // Bit duration in seconds
Fs = 1000;      // Sampling frequency (samples per second)
t = 0:1/Fs:T;   // Time vector for 1 bit (0 to 1 second, step = 1/Fs)
data = [1 0 1 1 0 1 0]; // Input binary sequence

// -------- Unipolar NRZ --------
signal_unipolar_nrz = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_unipolar_nrz = [signal_unipolar_nrz, ones(1, T*Fs)];
    else
        signal_unipolar_nrz = [signal_unipolar_nrz, zeros(1, T*Fs)];
    end
end
// -------- Unipolar RZ --------
signal_unipolar_rz = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_unipolar_rz = [signal_unipolar_rz, ones(1, T*Fs/2), zeros(1, T*Fs/2)];
    else
        signal_unipolar_rz = [signal_unipolar_rz, zeros(1, T*Fs)];
    end
end
// -------- Polar NRZ --------
signal_polar_nrz = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_polar_nrz = [signal_polar_nrz, ones(1, T*Fs)];
    else
        signal_polar_nrz = [signal_polar_nrz, -ones(1, T*Fs)];
    end
end
// -------- Polar RZ --------
signal_polar_rz = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_polar_rz = [signal_polar_rz, ones(1, T*Fs/2), zeros(1, T*Fs/2)];
    else
        signal_polar_rz = [signal_polar_rz, -ones(1, T*Fs/2), zeros(1, T*Fs/2)];
    end
end
// -------- Time Vectors --------
time_unipolar_nrz = (0:length(signal_unipolar_nrz)-1)/Fs;
time_unipolar_rz  = (0:length(signal_unipolar_rz)-1)/Fs;
time_polar_nrz    = (0:length(signal_polar_nrz)-1)/Fs;
time_polar_rz     = (0:length(signal_polar_rz)-1)/Fs;
disp(time_polar_rz);
// -------- Input Data Signal --------
input_signal = [];
for i = 1:length(data)
    input_signal = [input_signal, data(i)*ones(1, T*Fs)];
end
time_input = (0:length(input_signal)-1)/Fs;
// -------- Plotting Section --------
f = figure("Figure_name", "Digital Encoding Schemes"); clf(f);
// (1) Input Binary Signal
subplot(3,2,1);
plot(time_input, input_signal, 'k', 'LineWidth', 2);
title('Input Binary Data');
xlabel('Time (s)'); ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -0.1; max(time_input), 1.1];
// (2) Unipolar NRZ
subplot(3,2,2); plot(time_unipolar_nrz, signal_unipolar_nrz, 'b', 'LineWidth', 2);
title('Unipolar NRZ');
xlabel('Time (s)');ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -0.1; max(time_unipolar_nrz), 1.1];
// (3) Unipolar RZ
subplot(3,2,3); plot(time_unipolar_rz, signal_unipolar_rz, 'r', 'LineWidth', 2);
title('Unipolar RZ'); xlabel('Time (s)'); ylabel('Amplitude');
xgrid(); a = gca(); a.data_bounds = [0, -0.1; max(time_unipolar_rz), 1.1];
// (4) Polar NRZ
subplot(3,2,4); plot(time_polar_nrz, signal_polar_nrz, 'g', 'LineWidth', 2);
title('Polar NRZ'); xlabel('Time (s)');ylabel('Amplitude');xgrid(); a = gca();
a.data_bounds = [0, -1.1; max(time_polar_nrz), 1.1];
// (5) Polar RZ
subplot(3,2,5); plot(time_polar_rz, signal_polar_rz, 'm', 'LineWidth', 2); title('Polar RZ');
xlabel('Time (s)'); ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -1.1; max(time_polar_rz), 1.1];
// Leave (6) blank or use for future extension
subplot(3,2,6); xstring(0.3,0.5," ");
T = 1;          // Bit duration in seconds
Fs = 1000;      // Sampling frequency (samples per second)
t = 0:1/Fs:T;   // Time vector for 1 bit (0 to 1 second, step = 1/Fs)
data = [1 0 1 1 0 1 0]; // Input binary sequence

// -------- Unipolar NRZ --------
signal_unipolar_nrz = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_unipolar_nrz = [signal_unipolar_nrz, ones(1, T*Fs)];
    else
        signal_unipolar_nrz = [signal_unipolar_nrz, zeros(1, T*Fs)];
    end
end
// -------- Unipolar RZ --------
signal_unipolar_rz = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_unipolar_rz = [signal_unipolar_rz, ones(1, T*Fs/2), zeros(1, T*Fs/2)];
    else
        signal_unipolar_rz = [signal_unipolar_rz, zeros(1, T*Fs)];
    end
end
// -------- Polar NRZ --------
signal_polar_nrz = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_polar_nrz = [signal_polar_nrz, ones(1, T*Fs)];
    else
        signal_polar_nrz = [signal_polar_nrz, -ones(1, T*Fs)];
    end
end
// -------- Polar RZ --------
signal_polar_rz = [];
for i = 1:length(data)
    if data(i) == 1 then
        signal_polar_rz = [signal_polar_rz, ones(1, T*Fs/2), zeros(1, T*Fs/2)];
    else
        signal_polar_rz = [signal_polar_rz, -ones(1, T*Fs/2), zeros(1, T*Fs/2)];
    end
end
// -------- Time Vectors --------
time_unipolar_nrz = (0:length(signal_unipolar_nrz)-1)/Fs;
time_unipolar_rz  = (0:length(signal_unipolar_rz)-1)/Fs;
time_polar_nrz    = (0:length(signal_polar_nrz)-1)/Fs;
time_polar_rz     = (0:length(signal_polar_rz)-1)/Fs;
disp(time_polar_rz);
// -------- Input Data Signal --------
input_signal = [];
for i = 1:length(data)
    input_signal = [input_signal, data(i)*ones(1, T*Fs)];
end
time_input = (0:length(input_signal)-1)/Fs;
// -------- Plotting Section --------
f = figure("Figure_name", "Digital Encoding Schemes"); clf(f);
// (1) Input Binary Signal
subplot(3,2,1);
plot(time_input, input_signal, 'k', 'LineWidth', 2);
title('Input Binary Data');
xlabel('Time (s)'); ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -0.1; max(time_input), 1.1];
// (2) Unipolar NRZ
subplot(3,2,2); plot(time_unipolar_nrz, signal_unipolar_nrz, 'b', 'LineWidth', 2);
title('Unipolar NRZ');
xlabel('Time (s)');ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -0.1; max(time_unipolar_nrz), 1.1];
// (3) Unipolar RZ
subplot(3,2,3); plot(time_unipolar_rz, signal_unipolar_rz, 'r', 'LineWidth', 2);
title('Unipolar RZ'); xlabel('Time (s)'); ylabel('Amplitude');
xgrid(); a = gca(); a.data_bounds = [0, -0.1; max(time_unipolar_rz), 1.1];
// (4) Polar NRZ
subplot(3,2,4); plot(time_polar_nrz, signal_polar_nrz, 'g', 'LineWidth', 2);
title('Polar NRZ'); xlabel('Time (s)');ylabel('Amplitude');xgrid(); a = gca();
a.data_bounds = [0, -1.1; max(time_polar_nrz), 1.1];
// (5) Polar RZ
subplot(3,2,5); plot(time_polar_rz, signal_polar_rz, 'm', 'LineWidth', 2); title('Polar RZ');
xlabel('Time (s)'); ylabel('Amplitude'); xgrid(); a = gca();
a.data_bounds = [0, -1.1; max(time_polar_rz), 1.1];
// Leave (6) blank or use for future extension
subplot(3,2,6); xstring(0.3,0.5," ");
