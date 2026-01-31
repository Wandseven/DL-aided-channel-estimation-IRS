close all

t1 = [];
t2 = [];
z = K*Nch;
c = M*N;
for i = 1:64
    t1(i) = S1(i,i);
end
for j = 1:64
    t2(j) = j;
end
figure
semilogy(t2,t1,'LineWidth',1.5)
yline(thresh,'+--','LineWidth',1.5)
legend('singular value','threshold')
xlabel('Singular Value')
ylabel('Value')
title('Optimize r value')
grid on
figure
nexttile
plot(yNN)
title('data')
nexttile
plot(yNoise)
title('noise data')
nexttile
plot(yCCnew)
title('clean data')

% % SNR 0
% 0.1571  >< 0.1699
% 0.178   >< 0.2225
% 0.1533  >< 0.2008  
% % SNR 30

