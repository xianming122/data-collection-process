clc
clear all
close all

l=2;
g=9.8;
mu=0.01;
m=1;

A_true=[0, 1; g/l, -mu/(m*l^2)];
B_true=[0;1/(m*l^2)];

Ts_Offline=0.01; 
AA_Offline=[1, Ts_Offline; Ts_Offline*g/l, 1-Ts_Offline*mu/(m*l^2)];
BB_Offline=[0;Ts_Offline/(m*l^2)];
T_Offline=10;   

m=1; % This is input dimension
n=2; % This is state dimension

for k=1:T_Offline
    x_Offline(:,1)=1*[0.2*rand(1)-0.1;0.2*rand(1)-0.1];
    u_Offline(:,k)=1*0.2*rand(1)-0.1;
    d_Offline(:,k)=[0;Ts_Offline*g*(sin(x_Offline(1,k))-x_Offline(1,k))/l];
    x_Offline(:,k+1)=AA_Offline*x_Offline(:,k)+BB_Offline*u_Offline(:,k)+d_Offline(:,k);
end
    
U0=u_Offline(:,1);
X0=x_Offline(:,1);
X1=x_Offline(:,2);
R0=d_Offline(:,1);
for k=2:T_Offline
    U01=u_Offline(:,k);
    U0=[U0 U01];
    X01=x_Offline(:,k);
    X0=[X0 X01];
    X11=x_Offline(:,k+1);
    X1=[X1 X11];
    R01=d_Offline(:,k);
    R0=[R0 R01];
end
