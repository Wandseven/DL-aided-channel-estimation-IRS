M = [8, 16,32,64,128];
mse_raw = [0.1123, 0.0787, 0.0547, 0.0387, 0.0303];
mse_svd = [0.0925, 0.0604, 0.0319, 0.0193, 0.0133];


semilogy(M,mse_raw,'-o',M,mse_svd,'-*','LineWidth',1.5)
xlabel('Number of antenna $M$ and number of user $K$','Interpreter','latex')
ylabel('RMSE')
legend('Raw data','SVD applied data')
grid on