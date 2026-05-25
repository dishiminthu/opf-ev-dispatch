% parameters

%% grid
load('RMprice.mat');
DN_Buy_P_limit=20000;
DN_Buy_Q_limit=20000;
Eprice=500*RM_Price_pu;
%% generator
nodenum_G=[32,52,68,95,130];

DG_con_SN=[2000,3000,2000,3000,2000];
Pcon_max=[DG_con_SN(1),DG_con_SN(2),DG_con_SN(3),DG_con_SN(4),DG_con_SN(5)];
Qcon_max=[DG_con_SN(1),DG_con_SN(2),DG_con_SN(3),DG_con_SN(4),DG_con_SN(5)];
Qcon_min=[-DG_con_SN(1),-DG_con_SN(2),-DG_con_SN(3),-DG_con_SN(4),-DG_con_SN(5)];
Pcon_min=[0,0,0,0,0];

%% PV
load('PV_pu.mat');
nodenum_PV=[43,59];
PV=1000*P_PV_pu;

%% WT
load('P_Wind_pu24');
nodenum_WT=[22,111];
WP=3000*P_Wind_pu24;

%% load
load('Pload.mat');
a_p=P_Eload_pu;
a_q=P_Eload_pu;
Bus_load_P_kW=bus(:,3).*a_p;
Bus_load_Q_kW=bus(:,4).*a_q;

%% EV
nodenum_CS=[10,29,88,120,139];
k=0.9;

% for t=1:24
% pri(t)=price(t*4);
% end
% 
% price=pri;



