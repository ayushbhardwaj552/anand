Fs = 800;
Ts = 1/Fs;
t = 0:Ts/15:0.2;  
f = 50;
x = sin(2 * %pi * f * t);

impulse = zeros(x); 

step = 10; 
disp(length(x));
for i = 1:length(x)
    if modulo(i, step) == 0 then
        impulse(i) = 1; 
    else
        impulse(i) = 0;
    end
end

output = impulse .* x;  

subplot(3,1,1);
plot(t, x);
xtitle('Original sine wave', 'Time (s)', 'Amplitude');
title('Sine Wave Signal');

subplot(3,1,2);
plot(t, impulse);
xtitle('Impulse Sampling', 'Time (s)', 'Amplitude');
title('Impulse Train Signal');

subplot(3,1,3);
plot(t, output);
xtitle('Impulse Sampling Output', 'Time (s)', 'Amplitude');
title('Impulse Sampling Output');
