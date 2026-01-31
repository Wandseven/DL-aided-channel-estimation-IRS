x = [-5:1:5];
y = max(x,0);
plot(x,y,'o-',LineWidth=2);
grid on;
xlabel('x');
ylabel('ReLU(x)')