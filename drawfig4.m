snr = [0,5,10,15,20,25,30];
close all;
dtss = [10,100,1000,10000];

% mse_clean = [0.0664, 0.0642, 0.0637, 0.0634, 0.0630, 0.0628, 0.0624];
% mse_noise1 = [0.0719, 0.0677, 0.0651, 0.0637, 0.0634, 0.063, 0.0628];

svd = [0.048, 0.043, 0.0193, 0.0155,];
raw = [0.057, 0.053, 0.0387, 0.0190];

mse_LS = [4.8857, 2.7563, 1.5505, 0.8705, 0.4896, 0.2754, 0.1547];
mse_SVD = [3.0086, 2.4338, 1.9566, 1.7033, 1.6098, 1.5717, 1.5635];

mse_svd_10000 = [0.0275];
mse_raw_10000 = [0.0302];

% mse_svd_1000 = [0.0436, 0.0396, 0.0338, 0.031, 0.0298, 0.0295, 0.0292];
% mse_raw_1000 = [0.0439, 0.0335, 0.0247, 0.0204, 0.0182, 0.0172, 0.0169];

mse_svd_1000 = [0.0306, 0.0256, 0.0218, 0.0195, 0.0178, 0.0175, 0.0172];
mse_raw_1000 = [0.0439, 0.0335, 0.0247, 0.0204, 0.0182, 0.0172, 0.0169];

% mse_svd_100 = [0.0507, 0.0508, 0.05, 0.0502, 0.05, 0.0495, 0.0498];
% mse_raw_100 = [0.0554, 0.0522, 0.0496, 0.0484, 0.0486, 0.0481, 0.0482];

mse_svd_100 = [0.0507, 0.0494, 0.0485, 0.048, 0.048, 0.0477, 0.0475];
mse_raw_100 = [0.0554, 0.0522, 0.0496, 0.0484, 0.0482, 0.0481, 0.048];

% mse_svd_10 = [0.0495, 0.0506, 0.0489, 0.0506, 0.05, 0.0504, 0.0518];
% mse_raw_10 = [0.0615, 0.0579, 0.0527, 0.0534, 0.054, 0.0508, 0.0531];

mse_svd_10 = [0.0518, 0.0506, 0.0506, 0.0506, 0.0504, 0.05, 0.0489];
mse_raw_10 = [0.0615, 0.0579, 0.0527, 0.0524, 0.051, 0.0508, 0.0501];

figure()
semilogy(snr,mse_svd_10,'o--',snr,mse_raw_10,'+--',snr,mse_svd_100,'*--',snr,mse_raw_100,'.--',snr,mse_svd_1000,'x--',snr,mse_raw_1000,'^--','LineWidth',1.5);
legend('SVD, dataset size = 10','Raw Data, dataset size = 10','SVD, dataset size = 100','Raw Data, dataset size = 100','SVD, dataset size = 1000','Raw Data, dataset size = 1000');
xlabel('SNR')
ylabel('RMSE')
title('Estimation performance')
grid on

figure()
semilogy(dtss,svd,'o--',dtss,raw,'+--','LineWidth',1.5);
yline(0.0193,'--','LineWidth',1.5)
legend('SVD applied','Raw Data');
xlabel('Dataset size')
ylabel('RMSE')
title('Estimation performance at 0dB')
grid on

figure()
semilogy(snr,mse_svd_10,'o--',snr,mse_raw_10,'+--','LineWidth',1.5);
legend('SVD applied','Raw Data');
xlabel('SNR')
ylabel('RMSE')
title('Estimation performance, dataset size = 10')
grid on

figure()
semilogy(snr,mse_svd_100,'o--',snr,mse_raw_100,'+--','LineWidth',1.5);
legend('SVD applied','Raw Data');
xlabel('SNR')
ylabel('RMSE')
title('Estimation performance, dataset size = 100')
grid on

figure()
semilogy(snr,mse_svd_1000,'o--',snr,mse_raw_1000,'+--','LineWidth',1.5);
legend('SVD applied','Raw Data');
xlabel('SNR')
ylabel('RMSE')
title('Estimation performance, dataset size = 1000')
grid on
