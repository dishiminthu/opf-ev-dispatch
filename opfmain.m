 

%% 100%
clc
clear all 
% load('csfinal_100%.mat');
% run('opf_topology.m');
% run('calcost.m');
% c=1;
% cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% % [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf);
% save('resultOPF_100%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol','X');
% %% 90%
% load('csfinal_90%.mat');
% run('opf_topology.m'); 
% run('calcost.m');
% c=2;
% cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% % [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf);
% save('resultOPF_90%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol');
% % 
% %% 50%
% load('csfinal_50%.mat');
% run('opf_topology.m');
% run('calcost.m');
% c=3;
% cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% % [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf);
% save('resultOPF_50%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol');

%% 20%
load('csfinal_20%.mat');
run('opf_topology.m');
run('calcost.m');
c=4;
cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf);
save('resultOPF_20%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol');

load('csfinal_15%.mat');
run('opf_topology.m');
run('calcost.m');
c=4;
cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf);
save('resultOPF_15%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol');


%% 10%
load('csfinal_10%.mat');
run('opf_topology.m');
run('calcost.m');
c=5;
cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf);
save('resultOPF_10%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol');

load('csfinal_5%.mat');
run('opf_topology.m');
run('calcost.m');
c=4;
cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf);
save('resultOPF_5%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol');


%% 1%
load('csfinal_1%.mat');
run('opf_topology.m');
run('calcost.m');
c=6;
cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf);
save('resultOPF_1%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol');

%% DA
load('csfinal_100%.mat');
run('opfDA2.m');
run('calcost.m');
c=7;
cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c5;cost(c,5)=c4;cost(c,6)=c6;
% [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opfDA(csf);
save('resultOPF_DA2','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol');


save('costc','cost');





