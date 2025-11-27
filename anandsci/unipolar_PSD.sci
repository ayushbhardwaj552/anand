clc; clear; close;

A = 1;              // Amplitude
Rb = 100;           // Bit rate
Tb = 1/Rb;          // Bit duration

fmax = 1000;
f = -fmax:1:fmax;

// ===== Common sinc term =====
function y = sinc_sc(x)
    y = sin(%pi*x)./(%pi*x);
    y(x==0) = 1;
endfunction

// ==============================================================
// 1. UNIPOLAR NRZ
// PSD = (A^2 * Tb / 4) * sinc^2( f*Tb )
// Has DC component
// ==============================================================
PSD_unipolar_nrz = (A^2 * Tb / 4) * (sinc_sc(f*Tb).^2);

// ==============================================================
// 2. POLAR NRZ  (No DC component)
// ============================================================== 
PSD_polar_nrz = (A^2 * Tb) * (sinc_sc(f*Tb).^2);

// ==============================================================
// 3. BIPOLAR NRZ (AMI)   (No DC component)
// ============================================================== 
PSD_bipolar = (A^2 * Tb / 2) * (sinc_sc(f*Tb).^2) .* (1 - cos(2*%pi*f*Tb));

// ==============================================================
// 4. UNIPOLAR RZ (Has DC component)
// ============================================================== 
PSD_unipolar_rz = (A^2 * Tb/8) * (sinc_sc(f*(Tb/2)).^2);

// ==============================================================
// 5. POLAR RZ  (No DC component)
// ============================================================== 
PSD_polar_rz = (A^2 * Tb/2) * (sinc_sc(f*(Tb/2)).^2);

// ==============================================================
// 6. MANCHESTER (No DC component)
// ============================================================== 
PSD_manchester = (A^2 * Tb / 2) * (sinc_sc(f*(Tb/2)).^2) .* (sin(%pi*f*Tb).^2);

// =================================================================
// PLOTTING – 6 SUBPLOTS
// =================================================================

scf(1); // create figure

// ========== 1. UNIPOLAR NRZ (with DC spike) ==========
subplot(3,2,1);
plot(f, PSD_unipolar_nrz);
title("Unipolar NRZ PSD");
xlabel("Frequency"); ylabel("PSD");
xgrid();

// DC spike
delta_height = max(PSD_unipolar_nrz)*1.3;
plot([0 0], [0 delta_height], 'r--');

// ========== 2. POLAR NRZ ==========
subplot(3,2,2);
plot(f, PSD_polar_nrz);
title("Polar NRZ PSD");
xlabel("Frequency"); ylabel("PSD");
xgrid();

// ========== 3. BIPOLAR NRZ (AMI) ==========
subplot(3,2,3);
plot(f, PSD_bipolar);
title("Bipolar (AMI) NRZ PSD");
xlabel("Frequency"); ylabel("PSD");
xgrid();

// ========== 4. UNIPOLAR RZ (with DC spike) ==========
subplot(3,2,4);
plot(f, PSD_unipolar_rz);
title("Unipolar RZ PSD");
xlabel("Frequency"); ylabel("PSD");
xgrid();

// DC spike
delta_height2 = max(PSD_unipolar_rz)*1.3;
plot([0 0], [0 delta_height2], 'r--');

// ========== 5. POLAR RZ ==========
subplot(3,2,5);
plot(f, PSD_polar_rz);
title("Polar RZ PSD");
xlabel("Frequency"); ylabel("PSD");
xgrid();

// ========== 6. MANCHESTER ==========
subplot(3,2,6);
plot(f, PSD_manchester);
title("Manchester PSD");
xlabel("Frequency"); ylabel("PSD");
xgrid();
