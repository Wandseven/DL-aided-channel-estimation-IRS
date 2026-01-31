snr = [0,5,10,15,20,25,30];
close all;
%%%%%%% 4x2 system %%%%%%%%%

% Least square
mse_LS_dc_4x2 = [2.4404, 1.3752, 0.7749, 0.4344, 0.2436, 0.1377, 0.0776];
mse_LS_cc_4x2 = [4.8845, 2.7427, 1.5501, 0.8693, 0.4913, 0.2759, 0.1550];
% MLP (DC (5x30) ; CC (1x800))
mse_dc_4x2 = [0.5084, 0.3553, 0.2180, 0.1281, 0.0750, 0.0456, 0.0297];
mse_cc_4x2 = [0.1848, 0.1269, 0.0829, 0.0507, 0.0305, 0.0183, 0.0118];
% Deep Learning for Super-Resolution Channel Estimation and DOA Estimation Based Massive MIMO System 
% (512, 400, 256, 128, 64)
mse_dc_4x2_1 = [0.5114, 0.3564, 0.2258, 0.1298, 0.0766, 0.046, 0.0269];  
mse_cc_4x2_1 = [0.1885, 0.1569, 0.1207, 0.1042, 0.0929, 0.08, 0.0707];
% ACTIVE IRS-ASSISTED MIMO CHANNEL ESTIMATION AND PREDICTION
% K layer X 2x(No of IRS elements)x(No of channel)
mse_dc_4x2_2 = [0.5103, 0.3529, 0.2179, 0.1279, 0.0745, 0.047, 0.0274];
mse_cc_4x2_2 = [0.1857, 0.1298, 0.0851, 0.0538, 0.0344, 0.0201, 0.014];
% Estimate both at the same time
mse_dc_4x2_3 = [0.1737, 0.1449, 0.1391, 0.1334, 0.1322, 0.1276, 0.128];
mse_cc_4x2_3 = [0.182, 0.1436, 0.1111, 0.092, 0.0834, 0.0803, 0.0789];
% Estimate compose channel
mse_cp_4x2 = [0.157, 0.1122, 0.0743, 0.0486, 0.0347, 0.0293, 0.0269];
% SVD
mse_dc_4x2_svd = [0.1789, 0.1462, 0.1362, 0.1355, 0.131, 0.13, 0.1257];
mse_cc_4x2_svd = [0.1831, 0.1459, 0.116, 0.0983, 0.0911, 0.0908, 0.0883];
mse_cp_4x2_svd = [0.1576, 0.1153, 0.079, 0.0572, 0.0477, 0.0445, 0.0421];

%%%%%%% 4x1 system %%%%%%%%%
mse_dc_4x1 = [0.5145, 0.36, 0.22, 0.1307, 0.0757, 0.0467, 0.0328];
mse_cc_4x1 = [0.1754, 0.1296, 0.084, 0.0517, 0.0315, 0.0198, 0.0144];

%%%%%%% 8x4 system %%%%%%%%%

mse_LS_dc_8x4 = [2.4380, 1.3628, 0.7848, 0.4336, 0.2442, 0.1372, 0.0768];
mse_LS_cc_8x4 = [4.8958, 2.7687, 1.5445, 0.8693, 0.4906, 0.2762, 0.1550];
mse_dc_8x4 = [0.4133, 0.2774, 0.174, 0.1019, 0.0597, 0.0339, 0.0218];
mse_cc_8x4 = [0.0565, 0.0371, 0.0226, 0.0135, 0.0081, 0.0055, 0.0037];

%%%%%%% Draw figures %%%%%%%
%% direct channel
% semilogy(snr,mse_LS_dc_4x2,'o--',snr,mse_dc_4x2,'o-',snr,mse_dc_4x2_1,'+-',snr,mse_dc_4x2_2,'*--','LineWidth',1.5)
% legend('Least Square','proposed MLP','DNN[1]','MLP[2]')
% xlabel('SNR')
% ylabel('RMSE')
% title('Direct channel')
% grid on

%% cascaded channel
% semilogy(snr,mse_LS_cc_4x2,'o--',snr,mse_cc_4x2,'o-',snr,mse_cc_4x2_1,'+-',snr,mse_cc_4x2_2,'*--','LineWidth',1.5)
% legend('Least Square','proposed MLP','DNN[1]','MLP[2]')
% xlabel('SNR')
% ylabel('RMSE')
% title('Cascaded channel')
% grid on

%% compare direct channel
% semilogy(snr,mse_LS_dc_4x2,'o--',snr,mse_dc_4x2,'o-',snr,mse_dc_4x2_3,'+-','LineWidth',1.5)
% legend('Least Square','MLP separately','MLP simultaneously')
% xlabel('SNR')
% ylabel('RMSE')
% title('Direct channel')
% grid on
%% compare cascaded channel
% semilogy(snr,mse_LS_cc_4x2,'o--',snr,mse_cc_4x2,'o-',snr,mse_cc_4x2_3,'+-','LineWidth',1.5)
% legend('Least Square','MLP separately','MLP simultaneously')
% xlabel('SNR')
% ylabel('RMSE')
% title('Cascaded channel')
% grid on
%% Compare all svd
semilogy(snr,mse_cp_4x2,'o--',snr,mse_dc_4x2_3,'+--',snr,mse_cc_4x2_3,'*--','LineWidth',1.5)
legend('Compose Channel','Direct Channel','Cascaded Channel')
xlabel('SNR')
ylabel('RMSE')
title('Estimation performance')
grid on