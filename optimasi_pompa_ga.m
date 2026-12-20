
clc;
clear;
close all;

rng(1);

% Parameter asumsi
p = struct('H0',40,'N0',2900,'a',50000,...
    'Hstat',10,'K',40000,'QBEP',0.015,...
    'etaMax',0.78,'c',0.18,'etaMin',0.50,...
    'etaMotor',0.92,'etaVFD',0.97,...
    'rho',1000,'g',9.81);

% Jumlah variabel keputusan
nvars = 2;

lb = [0.015,1800];
ub = [0.020,2900];

% Fungsi objektif dan kendala
obj = @(x) powerPump(x,p);
nonlcon = @(x) pumpConstraint(x,p);

% Pengaturan Genetic Algorithm
opts = optimoptions('ga',...
    'Display','iter',...
    'PopulationSize',80,...
    'MaxGenerations',150,...
    'FunctionTolerance',1e-9,...
    'ConstraintTolerance',1e-7,...
    'PlotFcn',@gaplotbestf);

% Menjalankan optimasi
[xopt,Popt] = ga(obj,nvars,[],[],[],[],...
    lb,ub,nonlcon,opts);

% Menghitung hasil
Qopt = xopt(1);
Nopt = xopt(2);

Hs = p.Hstat + p.K*Qopt^2;

etaP = p.etaMax - p.c*...
    (Qopt/((Nopt/p.N0)*p.QBEP)-1)^2;

Hp = p.H0*(Nopt/p.N0)^2-p.a*Qopt^2;

% Menampilkan hasil
fprintf('\nHASIL OPTIMASI GENETIC ALGORITHM\n');
fprintf('Q optimum = %.6f m3/s\n',Qopt);
fprintf('N optimum = %.2f rpm\n',Nopt);
fprintf('Head sistem = %.4f m\n',Hs);
fprintf('Efisiensi pompa = %.4f\n',etaP);
fprintf('Daya listrik = %.4f kW\n',Popt/1000);
fprintf('Residu head = %.10f m\n',Hp-Hs);
