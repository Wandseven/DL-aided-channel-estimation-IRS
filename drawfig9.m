N = [10, 15, 20, 25, 30, 35, 40, 45, 50];
mse_raw = [0.0785, 0.0639, 0.0554, 0.0495, 0.0454, 0.0426, 0.0406, 0.039, 0.0378];
%mse_svd = [0.1049, 0.09, 0.0796, 0.072, 0.066, 0.0612, 0.0573, 0.054, 0.0512];
mse_svd = [0.0604, 0.0445, 0.0369, 0.0314, 0.0275, 0.0246, 0.0225, 0.0207, 0.0195];


semilogy(N,mse_raw,'-o',N,mse_svd,'-*','LineWidth',1.5)
xlabel('Number of IRS elements $N$','Interpreter','latex')
ylabel('RMSE')
legend('Raw data','SVD applied data')
grid on