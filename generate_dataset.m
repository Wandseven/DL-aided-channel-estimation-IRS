clear all
M = 64; % number of Tx antennas.
K = 64; % Number of users
N = 10; % number of IRS element
Num_paths = 3; %Number of channel paths
opts.BW = 4*10^9; %bandwidth
opts.fs = opts.BW;  % sampling frequency  fs=2M(BW)
opts.fc = 60*10^9; % carrier frequency
opts.Nreal = 1000; % number of realizations.
opts.Nchannels = 1; % number of channel matrices for the input data, make it 100 for better sampling the data space.
Nch = opts.Nchannels;

yDC = [];
hDC = [];
hDC_e = [];
yCC = [];
hCC = [];
hCC_e = [];
HLMMSE = [];
HLMMSECC = [];
h2DC = [];
hTT = [];
yNN = [];
yCCnew = [];
yNoise = [];
LS = [];

X = eye(M);
X2 = eye(M*N); %pilot data
V = eye(N);    %reflect beamforming data.
Nreal = opts.Nreal;

tic()
snr = 0;
% for i = 1:7
for nch = 1:Nch

        [H, At, Ar, DoA, AoA, beta, delay] = generate_channel_H(N,M,Num_paths,opts.fs,opts.fc,1,1);
        paramH(nch,1).At = At;
        paramH(nch,1).Ar = Ar;
        paramH(nch,1).DoA = DoA;
        paramH(nch,1).AoA = AoA;
        paramH(nch,1).beta = beta;
        % H LIS, G.
        [h_lis, At, Ar, DoA, AoA, beta, delay] = generate_channel_H_LIS(1,N,Num_paths,opts.fs,opts.fc,1,K);
        paramH_LIS(nch,1).At = At;
        paramH_LIS(nch,1).Ar = Ar;
        paramH_LIS(nch,1).DoA = DoA;
        paramH_LIS(nch,1).AoA = AoA;
        paramH_LIS(nch,1).beta = beta;
        % H DC.
        [h_dc, At, Ar, DoA, AoA, beta, delay] = generate_channel_H_LIS(1,M,Num_paths,opts.fs,opts.fc,1,K); 
        paramH_DC(nch,1).At = At;
        paramH_DC(nch,1).Ar = Ar;
        paramH_DC(nch,1).DoA = DoA;
        paramH_DC(nch,1).AoA = AoA;
        paramH_DC(nch,1).beta = beta;
nch
%b = transpose(a)

temp = [];
% % end
% end
    G = zeros(M,N,K);
    for kk = 1:K
        G(:,:,kk) = H* diag(h_lis(:,1,kk));
        %hCC = [hCC ; G(:,:,kk)]; %output cacasded channel
    end
%     for kk = 1:K
%         y_dc(kk,:) = awgn(h_dc(:,1,kk)'*X,10);
%         y_dcreal(kk,:) = h_dc(:,1,kk)'*X;
%     end

%     for nr = 1:Nreal
        for kk = 1:K
            

%             y_dc(kk,:) = awgn( h_dc(:,1,kk)'*X, snr,'measured'); %direct channel received signal
%             yDC = [yDC ;y_dc(kk,:)]; %input direct channel
%             h_dcreal(kk,:) = h_dc(:,1,kk)'*X; %direct channel
%             
%             hDC = [hDC ; h_dc(:,1,kk)']; %output direct channel
%             
%             h_dc_e(:,kk) = (y_dc(kk,:)*pinv(X))'; %direct channel estimated by LS
%             hDC_e = [hDC_e ;h_dc_e(:,kk)'];
            
            %%%% LMMSE DC%%%%
%             Rhh(kk,:) = xcorr(h_dc(:,1,kk),h_dc_e(:,kk));
%             Rhs(kk,:) = xcorr(h_dc_e(:,kk));
%             %W(kk,:) = Rhs(kk,:)/(Rhs(kk,:)+(kiet/snr));
%             Hlmmse(:,kk) = (Rhh(kk,:)/Rhs(kk,:))*h_dc_e(:,kk);
%             HLMMSE = [HLMMSE ; Hlmmse(:,kk)'];


            vG = []; h_dc_kron = [];
            for p = 1:N %for each IRS elements, estimated the cascaded channel 
                v = V(:,p);
                vG = [vG v'*G(:,:,kk)'];
                h_dc_kron = [h_dc_kron h_dc(:,1,kk)'];
            end
            y_cc(:,:,kk) = awgn( (h_dc_kron + vG )*X2  ,snr,'measured');
            
            y_nn(:,:,kk) = (h_dc_kron + vG )*X2;
            h_cc_e(:,:,kk) = (y_cc(:,:,kk)*X2'*pinv(X2*X2')) - h_dc_kron; %LS estimation for cacascaded channel
            hCC_e = [hCC_e ; h_cc_e(:,:,kk)];
            yCC = [yCC ; y_cc(:,:,kk)]; %input cacascaded channel
            yNN = [yNN ; y_nn(:,:,kk)];
            temp = [temp ; y_nn(:,:,kk)];


            
            hCC = [hCC ; vG]; %output cacascaded channel
            h2DC = [h2DC ; h_dc_kron]; %output dỉrect channel
            hTT = [hTT; h_dc_kron + vG]; %output compose channel
% 
%             ynoise(:,:,kk) = awgn(y_nn(:,:,kk),snr,'measured');
%             yNoise = [yNoise; ynoise(:,:,kk)];
%             [U1,S1,V1] = svd(ynoise(:,:,kk));
%             sigs = diag(S1);
%             heso = size(ynoise(:,:,kk),1)/size(ynoise(:,:,kk),2);
%             thresh = optimal_SVHT_coef(heso,0) * median(sigs);
%             r = max(find(diag(S1)>thresh));
%             yccnew(:,:,kk) = U1(:,1:r)*S1(1:r,1:r)*V1(:,1:r)';
%             yCCnew = [yCCnew; yccnew(:,:,kk)];

            %%%% LMMSE CC %%%%%
%             Rhhcc = xcorr(vG,h_cc_e);
%             Rhscc(kk,:) = xcorr(h_cc_e(:,:,kk));
%             Hlmmsecc(:,kk) = (Rhhcc(kk,:)/Rhscc(kk,:))*h_cc_e(:,:,kk);
%             HLMMSECC = [HLMMSECC ; Hlmmsecc(:,kk)'];




        end
       ynoise = awgn(temp,snr,'measured');
       ls = ynoise*X2'*pinv(X2*X2');
       LS = [LS ; ls];
%         ynoise = temp + randn(size(temp));
       yNoise = [yNoise; ynoise];
       [U1,S1,V1] = svd(ynoise); %apply SVD
       sigs = diag(S1);
       heso = size(ynoise,1)/size(ynoise,2);
       thresh = optimal_SVHT_coef(heso,0) * median(sigs);
       r = max(find(diag(S1)>thresh));
       yccnew = U1(:,1:r)*S1(1:r,1:r)*V1(:,1:r)';
       yCCnew = [yCCnew; yccnew];
% % %     yNoise = awgn(yNN,snr,'measured');
% % %     [U1,S1,V1] = svd(yNoise); %apply SVD
% % %     sigs = diag(S1);
% % %     heso = size(yNoise,2)/size(yNoise,1);
% % %     thresh = optimal_SVHT_coef(heso,0) * median(sigs);
% % %     r = max(find(diag(S1)>thresh));
% % %     yCCnew = U1(:,1:r)*S1(1:r,1:r)*V1(:,1:r)';
    end
% if nch <= 10
%     yNoise = awgn(yNN,snr,'measured');
%     [U1,S1,V1] = svd(yNoise); %apply SVD
%     sigs = diag(S1);
%     heso = size(yNoise,1)/size(yNoise,2);
%     thresh = optimal_SVHT_coef(heso,0) * median(sigs);
%     r = max(find(diag(S1)>thresh));
%     yCCnew = U1(:,1:r)*S1(1:r,1:r)*V1(:,1:r)';
% else
%     yNoise = awgn(yNN,snr,'measured');
%     [U1,S1,V1] = svd(yNoise); %apply SVD
%     sigs = diag(S1);
%     heso = size(yNoise,2)/size(yNoise,1);
%     thresh = optimal_SVHT_coef(heso,0) * median(sigs);
%     r = max(find(diag(S1)>thresh));
%     yCCnew = U1(:,1:r)*S1(1:r,1:r)*V1(:,1:r)';
% end
% end
% % yNoise = awgn(yNN,snr,'measured');
% % [U1,S1,V1] = svd(yNoise); %apply SVD
% % sigs = diag(S1);
% % heso = size(yNoise,2)/size(yNoise,1);
% % thresh = optimal_SVHT_coef(heso,0) * median(sigs);
% % r = max(find(diag(S1)>thresh));
% % yCCnew = U1(:,1:r)*S1(1:r,1:r)*V1(:,1:r)';

%input DC
% writematrix(real(yDC),'DC_Real_input_30dB.csv');
% writematrix(imag(yDC),'DC_Imag_input_30dB.csv');
%input y with noise
writematrix(real(yNoise),'Real_input_noise1.csv');
writematrix(imag(yNoise),'Imag_input_noise1.csv');
%input y denoise
writematrix(real(yCCnew),'Real_input_noise0.csv');
writematrix(imag(yCCnew),'Imag_input_noise0.csv');
%output DC
% writematrix(real(h2DC),'DC_Real_output_30dB.csv');
% writematrix(imag(h2DC),'DC_Imag_output_30dB.csv');
% %output CC
% writematrix(real(yCC),'Real_input_noise2.csv');
% writematrix(imag(yCC),'Imag_input_noise2.csv');
%output total
writematrix(real(yNN),'TT_Real_output.csv');
writematrix(imag(yNN),'TT_Imag_output.csv');


%RMSE for LS estimation dc
% rmse1_DC = sqrt(mean((real(hDC(:)) - real(hDC_e(:))).^2));
% rmse2_DC = sqrt(mean((imag(hDC(:)) - imag(hDC_e(:))).^2));
% RMSE_DC = (rmse1_DC + rmse2_DC)

%%%%%%%%%%%%%%%% RMSE for LMMSE dc
% rmse3_DC = sqrt(mean((real(hDC(:)) - real(HLMMSE(:))).^2));
% rmse4_DC = sqrt(mean((imag(hDC(:)) - imag(HLMMSE(:))).^2));
% RMSE_LMMSE_DC = (rmse3_DC + rmse4_DC)

%RMSE for LS estimation
rmse1_LS = sqrt(mean((real(yNN(:)) - real(LS(:))).^2));
rmse2_LS = sqrt(mean((imag(yNN(:)) - imag(LS(:))).^2));
RMSE_LS = (rmse1_LS + rmse2_LS)

%RMSE for SVD estimation 
rmse1_SVD = sqrt(mean((real(yNN(:)) - real(yCCnew(:))).^2));
rmse2_SVD = sqrt(mean((imag(yNN(:)) - imag(yCCnew(:))).^2));
RMSE_SVD = (rmse1_SVD + rmse2_SVD)

% % RMSE for noise signal estimation 
% rmse1_noise = sqrt(mean((real(yNN(:)) - real(yNoise(:))).^2));
% rmse2_noise = sqrt(mean((imag(yNN(:)) - imag(yNoise(:))).^2));
% RMSE_noise = (rmse1_noise + rmse2_noise)

%%%%% RMSE for LMMSE CC
% rmse3_CC = sqrt(mean((real(hCC(:)) - real(HLMMSECC(:))).^2));
% rmse4_CC = sqrt(mean((imag(hCC(:)) - imag(HLMMSECC(:))).^2));
% RMSE_LMMSE_CC = (rmse3_CC + rmse4_CC)
toc()
