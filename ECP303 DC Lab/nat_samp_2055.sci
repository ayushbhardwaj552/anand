f_msg = 50;
f_samp = 1000;
fs = 100000;
t = 0:1/fs:0.02;

msg = sin(2*%pi*f_msg*t);
sine_samp = sin(2*%pi*f_samp*t);  
samp = (sine_samp > 0);
samp = double(samp);
sampled = msg .*samp;

subplot(3,1,1)
plot(t, msg, 'Linewidth', 2);
title("Message signal")
xlabel("Time")
ylabel("Amplitude")
a = gca(); a.font_size = 4; 

subplot(3,1,2)
plot(t, samp, 'Linewidth', 2);
title("Sampling Train")
xlabel("Time")
ylabel("Amplitude")
a = gca(); a.font_size = 4;

subplot(3,1,3)
plot(t, sampled, 'Linewidth', 2);
title("sampled signal")
xlabel("Time")
ylabel("Amplitude")
a = gca(); a.font_size = 4; 

