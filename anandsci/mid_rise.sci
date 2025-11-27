clc;
clear;
close;

/////////////////////////////////////////////////////////
// Mid-Rise Quantizer for a Sine Wave
// Step size Δ = 1
/////////////////////////////////////////////////////////

// Parameters
Fs = 1000;                 // Sampling frequency
t = 0:1/Fs:1;              // Time vector (1 sec)
A = 5;                     // Amplitude of sine wave
x = A * sin(2*%pi*5*t);    // Input sine wave (5 Hz)

// Step size
Delta = 1;

// -------- MID-RISE QUANTIZATION FORMULA --------
// Mid-rise: levels are at (k + 1/2)*Δ
// Q(x) = Δ * floor(x/Δ) + Δ/2
//-------------------------------------------------
xq = Delta * floor(x/Delta) + Delta/2;

// ERROR SIGNAL
err = x - xq;

// ----------- PLOTTING --------------------
scf(1);
subplot(3,1,1);
plot(t, x);
title("Original Sine Wave");
xlabel("Time");
ylabel("Amplitude");
xgrid();

subplot(3,1,2);
plot(t, xq);
title("Mid-Rise Quantized Signal (Δ = 1)");
xlabel("Time");
ylabel("Quantized Level");
xgrid();

subplot(3,1,3);
plot(t, err);
title("Quantization Error");
xlabel("Time");
ylabel("Error");
xgrid();
