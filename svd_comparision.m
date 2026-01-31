clear all, close all, clc

t = (-2:0.01:2)';

Utrue = [cos(10*t).*exp(-t.^2) sin(5*t)];
Strue = [2 0; 0 .5];
Vtrue = [sin(5*t).*exp(-t.^2) cos(5*t)];

X = Utrue*Strue*Vtrue';
% X = sin(11*t);

figure(1), subplot(2,2,1)
imshow(X);
title('Clean data')

sigma = 1;
Xnoisy = X+sigma*randn(size(X));
figure(1), subplot(2,2,2)
imshow(Xnoisy);
title('Noisy data')

[U,S,V] = svd(Xnoisy);

N = size(Xnoisy,1);
cutoff = (4/sqrt(3))*sqrt(N)*sigma;
r = max(find(diag(S)>cutoff));
Xclean = U(:,1:r)*S(1:r,1:r)*V(:,1:r)';
figure(1), subplot(2,2,4)
imshow(Xclean);
title('Optimal threshold')

cdS = cumsum(diag(S))./sum(diag(S));
r90 = min(find(cdS>0.90));
X90 = U(:,1:r90)*S(1:r90,1:r90)*V(:,1:r90)';
figure(1), subplot(2,2,3)
imshow(X90);
title('90% Energy')

figure
semilogy(diag(S),'-ok','LineWidth',1.5), hold on, grid on
semilogy(diag(S(1:r,1:r)),'-or','LineWidth',1.5)
plot([-20 N+20], [cutoff cutoff],'r--','LineWidth',2)
legend('Singular value','Selected Singular value', 'Threshold')
axis([0 400 0 200])
