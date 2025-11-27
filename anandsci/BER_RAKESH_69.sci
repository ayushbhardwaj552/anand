clc;
clear;
close();

// ---------------- PARAMETERS ----------------
Nb = 100;           // Number of BASK symbols for waveform plotting
n  = 50;            // Samples per symbol
fc = 1*%pi;         // Carrier frequency
t  = linspace(0,1,n); // Time vector for one symbol
A  = 1;             // Amplitude for bit 1

// ---------------- GENERATE RANDOM DATA ----------------
data = round(rand(1,Nb));  // Random 0s and 1s

// ---------------- BASK MODULATION ----------------
BASK = [];
for i = 1:Nb
    if data(i) == 1 then
        BASK = [BASK A*sin(fc*t)]; // bit 1 → carrier present
    else
        BASK = [BASK 0*t];         // bit 0 → carrier absent
    end
end

// ---------------- ADD AWGN (for demonstration) ----------------
SNR_dB_demo = 10;                   
snr_linear_demo = 10^(SNR_dB_demo/10);
noise_demo = rand(1,length(BASK)) - 0.5;
noise_demo = noise_demo * sqrt(variance(BASK)/(snr_linear_demo*variance(noise_demo)));
BASK_noisy = BASK + noise_demo;

// ---------------- PLOT BASK WAVEFORMS ----------------
figure(0); clf();

// Subplot 1: BASK without noise
subplot(3,1,1);
plot(BASK, 'b');
title('BASK Signal (No Noise)');
xlabel('Sample Index'); ylabel('Amplitude');
xgrid();
a = gca(); a.font_size = 3;

// Subplot 2: BASK with AWGN
subplot(3,1,2);
plot(BASK_noisy, 'r');
title('BASK Signal with AWGN (SNR='+string(SNR_dB_demo)+' dB)');
xlabel('Sample Index'); ylabel('Amplitude');
xgrid();
a = gca(); a.font_size = 3;

// ---------------- BER SIMULATION ----------------
Nb_ber = 1000;
n_ber  = 50;
t_ber = linspace(0,1,n_ber);
A  = 1;

data_ber = round(rand(1,Nb_ber));
BASK_ber = [];
for i = 1:Nb_ber
    if data_ber(i) == 1 then
        BASK_ber = [BASK_ber A*sin(fc*t_ber)];
    else
        BASK_ber = [BASK_ber 0*t_ber];
    end
end

SNR_dB = 0:2:20;
BER = zeros(1,length(SNR_dB));

for k = 1:length(SNR_dB)
    snr_linear = 10^(SNR_dB(k)/10);
    noise = rand(1,length(BASK_ber)) - 0.5;
    noise = noise * sqrt(variance(BASK_ber)/(snr_linear*variance(noise)));
    r = BASK_ber + noise;

    received = zeros(1,Nb_ber);
    for i = 1:Nb_ber
        sample = r((i-1)*n_ber + round(n_ber/2));
        if sample >= A/2 then   // Threshold detection
            received(i) = 1;
        else
            received(i) = 0;
        end
    end
    BER(k) = sum(data_ber <> received)/Nb_ber;
end
BER(BER==0) = 1e-6;

// Subplot 3: BER vs SNR
subplot(3,1,3);
semilogy(SNR_dB, BER, '-o','LineWidth',2);
title('BER vs SNR for BASK');
xlabel('SNR (dB)'); ylabel('Bit Error Rate (BER)');
xgrid();
