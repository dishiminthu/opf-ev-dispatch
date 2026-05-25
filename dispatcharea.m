%以两天为范围进行聚合
clc
clear all
load('cs_1');

%% 这里开始计算站内数据从而得到能量、功率的范围

%把表里的数据赋值

for i=1:length(cs)
    [Ea_single,El_single_up,El_single_low,Emax_single,Emin_single,Pc_single,Pd_single,n]=cal_dispatcharea(cs,i);
%     run('cal_dispatcharea.m');
    cs_area(i).Ea_single=Ea_single;
    cs_area(i).El_single_up=El_single_up;
    cs_area(i).El_single_low=El_single_low;
    cs_area(i).Emax_single=Emax_single;
    cs_area(i).Emin_single=Emin_single;
    cs_area(i).Pc_single=Pc_single;
    cs_area(i).Pd_single=Pd_single;
end

save('cs_1_area',"cs_area");