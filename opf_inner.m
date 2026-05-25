%% 参与优化
clc 
clear all
load('csfinal%.mat');
load('price.mat');

for i=1:length(csf)
    Emax_all(i,:)=sum(csf(i).Emax_snew);
    Emin_all(i,:)=sum(csf(i).Emin_snew);

    Ea(i,:)=sum(csf(i).Ea_s);
%     El(i,:)=sum(csf(i).El_s);

    Pcmax_all(i,:)=sum(csf(i).Pc_snew);
    Pdmax_all(i,:)=sum(csf(i).Pd_snew);

    Pcmin_all(i,:)=sum(csf(i).Pc_snewlow);
    Pdmin_all(i,:)=sum(csf(i).Pd_snewlow);

%     Emax_all(1,:)=sum(csf(i).Emax_snew);
%     Emin_all(1,:)=sum(csf(i).Emin_snew);
% 
%     Ea(1,:)=sum(csf(i).Ea_s);
%     El(1,:)=sum(csf(i).El_s);
% 
%     Pcmax_all(1,:)=sum(csf(i).Pc_snew);
%     Pdmax_all(1,:)=sum(csf(i).Pd_snew);
% 
%     Pcmin_all(1,:)=sum(csf(i).Pc_snewlow);
%     Pdmin_all(1,:)=sum(csf(i).Pd_snewlow);

%     Ea_all(1,:)=[Ea(1,2:192),0];
%     El_all(1,:)=El(1,1:192);

%     Emax_all(i,:)=csf(i).Emax_snew;
%     Emin_all(i,:)=csf(i).Emin_snew;
% 
%     Ea(i,:)=csf(i).Ea_s;
%     El(i,:)=csf(i).El_s;
% 
%     Pcmax_all(i,:)=csf(i).Pc_snew;
%     Pdmax_all(i,:)=csf(i).Pd_snew;
% 
%     Pcmin_all(i,:)=csf(i).Pc_snewlow;
%     Pdmin_all(i,:)=csf(i).Pd_snewlow;


    Ea_all(i,:)=[Ea(i,2:192),0];
%     El_all(i,:)=El(i,1:192);
end

Msize=size(Pcmax_all);
M1=Msize(1,1);
M2=Msize(1,2);
% M1=1;
% M2=108;

Pcall_opf=sdpvar(M1,M2,'full');
Pdall_opf=sdpvar(M1,M2,'full');

Eall_opf=sdpvar(M1,M2,'full');
El_all=sdpvar(M1,M2,'full');

X=sdpvar(M1,M2,'full');
m=999999999999;

Constraints=[];Objective=0;

for t=1:M2
    
    for i=1:M1

        %在聚合调度时间内的约束
        ta_i=csf(i).classt(1,1);
        tl_i=csf(i).classt(1,2);
        nch_i=csf(i).nch;ndis_i=csf(i).ndis;

        Constraints=[Constraints,Eall_opf(i,t)<=Emax_all(i,t)];
        Constraints=[Constraints,Eall_opf(i,t)>=Emin_all(i,t)];

        Constraints=[Constraints,Pcall_opf(i,t)<=Pcmax_all(i,t)];
        Constraints=[Constraints,Pdall_opf(i,t)<=Pdmax_all(i,t)];
        Constraints=[Constraints,Pcall_opf(i,t)>=Pcmin_all(i,t)];
        Constraints=[Constraints,Pdall_opf(i,t)>=Pdmin_all(i,t)];

        if t==M2
            break
        end

        if t>=ta_i&&t<tl_i
            Constraints=[Constraints,Eall_opf(i,t+1)==Eall_opf(i,t)+Pcall_opf(i,t)*nch_i/4-Pdall_opf(i,t)/4/ndis_i+Ea_all(i,t)-El_all(i,t)];
            Constraints=[Constraints,Pcall_opf(i,t)<=m*X(i,t)];
            Constraints=[Constraints,Pdall_opf(i,t)<=m*(1-X(i,t))];
            
%         else
%             Constraints=[Constraints,Eall_opf(i,t+1)==Eall_opf(i,t)+Pcall_opf(i,t)/4-Pdall_opf(i,t)/4+Ea_all(i,t)-El_all(i,t)];
        end
        if t==tl_i
            Constraints=[Constraints,El_all(i,tl_i)==Eall_opf(i,t)];
        else
            Constraints=[Constraints,El_all(i,t)==0];
        end


        Objective=Objective+price(t)*Pcall_opf(i,t)-Pdall_opf(i,t)*price(t);




    end
end

ops=sdpsettings('solver','gurobi');
sol = optimize(Constraints,Objective,ops)
objective=double(Objective);
pc_opf=double(Pcall_opf);
pd_opf=double(Pdall_opf);
E_opf=double(Eall_opf);
opf_yalmiptime=sol.yalmiptime;
opf_solvertime=sol.solvertime;

save('opf_inner_20%','pc_opf','pd_opf','E_opf','objective','opf_yalmiptime','opf_solvertime');


% lll=E_opf(1,M2)-E_opf(1,M2-1);
% PLL=csf(1).Pc_snew(:,M2-1)-csf(1).Pc_snewlow(:,M2-1);
% 
% o=pc_opf(i,M2-1)/4-pd_opf(i,M2-1)/4+Ea_all(i,M2-1)-El_all(i,M2-1);









