clc; clear; close;

// ----------------------------------------------------
// PARAMETERS
// ----------------------------------------------------
A  = 5;          // amplitude of sine signal
Fs = 1000;       // sampling frequency
t  = 0:1/Fs:1;   // time vector

// Input signal
x = A * sin(2*%pi*2*t);   // 2 Hz sine wave

// ----------------------------------------------------
// MID-TREAD QUANTIZER
// Step size Δ = 1
// ----------------------------------------------------
Delta = 1;

// Mid-tread quantization formula:
// q = Delta * round( x / Delta )
xq = Delta * round(x / Delta);

// ----------------------------------------------------
// QUANTIZATION ERROR
// ----------------------------------------------------
error = x - xq;

// ----------------------------------------------------
// PLOTTING
// ----------------------------------------------------
scf(1);
subplot(3,1,1);
plot(t, x, "LineWidth", 2);
title("Original Sine Wave");
xlabel("Time"); ylabel("Amplitude");
xgrid();

subplot(3,1,2);
plot(t, xq, "LineWidth", 2);
title("Mid-Tread Quantized Output (Δ = 1)");
xlabel("Time"); ylabel("Quantized Value");
xgrid();

subplot(3,1,3);
plot(t, error, "LineWidth", 2);
title("Quantization Error (x - x_q)");
xlabel("Time"); ylabel("Error");
xgrid();
