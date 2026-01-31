import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.neural_network import MLPRegressor
from sklearn.model_selection import train_test_split
from sklearn.metrics import mean_squared_error
from sklearn.preprocessing import normalize
from math import sqrt
import time
from tqdm import tqdm

start_time = time.time()


colsX = [];
colsy = [];
MSE_array = [];
hiddenLayerSize = 550;

for i in range(800):
  colsX.append("X" + str(i+1))
for i in range(800):
  colsy.append("y" + str(i+1))



#Direct channel estimated
X_real = pd.read_csv("svd 16x16 1000/50 IRS/Real_input_noise0.csv", names=colsX)
y_real = pd.read_csv("svd 16x16 1000/50 IRS/TT_Real_output.csv", names=colsy)

X_imag = pd.read_csv("svd 16x16 1000/50 IRS/Imag_input_noise0.csv", names=colsX)
y_imag = pd.read_csv("svd 16x16 1000/50 IRS/TT_Imag_output.csv", names=colsy)
#Cacasded channel estimated
#X_real = pd.read_csv("Input Data/Real_input_30dB.csv", names=colsX)
#y_real = pd.read_csv("CC_dataset/CC_Real_output_30dB.csv", names=colsy)

#X_imag = pd.read_csv("Input Data/Imag_input_30dB.csv", names=colsX)
#y_imag = pd.read_csv("CC_dataset/CC_Imag_output_30dB.csv", names=colsy)
######
X_real_norm = normalize(X_real)
y_real_norm = normalize(y_real)
X_imag_norm = normalize(X_imag)
y_imag_norm = normalize(y_imag)

# X_norm = normalize(X)
# y_norm = normalize(y)
X_real_train, X_real_test, y_real_train, y_real_test = train_test_split(X_real_norm, y_real_norm, test_size=0.2)
X_imag_train, X_imag_test, y_imag_train, y_imag_test = train_test_split(X_imag_norm, y_imag_norm, test_size=0.2)

model = MLPRegressor(hidden_layer_sizes=(hiddenLayerSize),random_state=0, max_iter=1000)
real_signal_model = model.fit(X_real_train, y_real_train)
imag_signal_model = model.fit(X_imag_train, y_imag_train)

real_pred = real_signal_model.predict(X_real_test)
imag_pred = imag_signal_model.predict(X_imag_test)

MSE_real = mean_squared_error(y_real_test, real_pred)
MSE_imag = mean_squared_error(y_imag_test, imag_pred)
MSE = MSE_real + MSE_imag
MSE_round = round(sqrt(MSE),4)
  
print(MSE_round)
print(hiddenLayerSize)
print("My program took", time.time() - start_time, "seconds to run")
