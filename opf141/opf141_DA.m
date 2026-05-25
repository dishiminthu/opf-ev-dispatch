clc
clear all
run('sys141.m');
run('sys_parameters.m');
load('csfinal%.mat');
load('price.mat');
T=34;

nodenum_G=[32,52,68,95,130];
nodenum_WT=[22,111];
nodenum_PV=[43,59];
nodenum_CS=[10,29,88,120,139];

for i=1:length(csf)
    Emax_all(i,:)=sum(csf(i).Emax_sold);
    Emin_all(i,:)=sum(csf(i).Emin_sold);

    Ea(i,:)=sum(csf(i).Ea_sold);
%     El(i,:)=sum(csf(i).El_s);

    Pcmax_all(i,:)=sum(csf(i).Pc_sold);
    Pdmax_all(i,:)=sum(csf(i).Pd_sold);

    Pcmin_all(i,:)=zeros(1,192);
    Pdmin_all(i,:)=zeros(1,192);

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

    Ea_all(i,:)=[Ea(i,2:T),0];
    El_up(i,:)=sum(csf(i).El_sold_up);
    El_low(i,:)=sum(csf(i).El_sold_low);

    tal1=find(Ea(i,:)~=0);tll1=find(El_up(i,:)~=0);
    taa(i)=tal1(1);tla(i)=tll1(length(tll1));
end
Msize=size(Pcmax_all);
M1=Msize(1);M2=T;

%% decision variable
    ng=length(nodenum_G);npv=length(nodenum_PV);nwt=length(nodenum_WT);
    % thermal generators
    G_P= sdpvar(ng,T,'full');%发电机1有功出力
    G_Q= sdpvar(ng,T,'full');%发电机1无功出力
    
    % renewables
    PV_P_output= sdpvar(npv,T,'full');%光伏有功出力
    W_P_output= sdpvar(nwt,T,'full');
    
    % neighbooring area
    DN_Buy_P=sdpvar(1,T,'full');%从其他区域的购电量
    DN_Buy_Q=sdpvar(1,T,'full');%从其他区域的购电量

    %system
%     Bus_V=sdpvar(Bus_Number,T,'full');%Bus电压(p.u.)
%     Bus_P_injection=sdpvar(Bus_Number,T,'full');%Bus有功功率注入（p.u.）
%     Bus_Q_injection=sdpvar(Bus_Number,T,'full');%Bus无功功率注入（p.u.）
%     P_ij=sdpvar(Bus_Number,T,Bus_Number,'full');
%     Q_ij=sdpvar(Bus_Number,T,Bus_Number,'full');

    %EV
    
    Pcall_opf=sdpvar(M1,M2,'full');
    Pdall_opf=sdpvar(M1,M2,'full');

    Eall_opf=sdpvar(M1,M2,'full');
    El_all=sdpvar(M1,M2,'full');

    X=intvar(M1,M2,'full');
%     m=10000000000;
    m=100000000000;


    % price of ev
    price_ch=sdpvar(1,T,'full');
    price_dis=sdpvar(1,T,'full');
    
    % dual variable
    u1_up=sdpvar(M1,M2,'full');
    u1_low=sdpvar(M1,M2,'full');
    u2_up=sdpvar(M1,M2,'full');
    u2_low=sdpvar(M1,M2,'full');
    u3_up=sdpvar(M1,M2,'full');
    u3_low=sdpvar(M1,M2,'full');
    
    Constraints_G=[];
%     Constraints_Pij_limit=[];
%     Constraints_Qij_limit=[];
%     Constraints_V_limit=[];
    Constraints_RE_P_output=[];
    Constraints_DN=[];
    Constraints_ev=[];
    Constraints_kkt=[];
    Objective=0;

    %% Constraints

    PC1=0;PD1=0;
    for iev=1:ceil(M1/6)
%     for iev=1:1
       PC1= Pcall_opf(iev,:)+PC1;
       PD1= Pdall_opf(iev,:)+PD1;
    end
    PC2=0;PD2=0;
    for iev=ceil(M1/6)+1:(ceil(M1/6)-1)*2
%     for iev=2:2
       PC2= Pcall_opf(iev,:)+PC2;
       PD2= Pdall_opf(iev,:)+PD2;
    end
    PC3=0;PD3=0;
    for iev=(ceil(M1/6)-1)*2+1:(ceil(M1/6)-1)*3
%     for iev=3:M1
       PC3= Pcall_opf(iev,:)+PC3;
       PD3= Pdall_opf(iev,:)+PD3;
    end
    PC4=0;PD4=0;
    for iev=(ceil(M1/6)-1)*3+1:(ceil(M1/6)-1)*4
%     for iev=3:M1
       PC4= Pcall_opf(iev,:)+PC4;
       PD4= Pdall_opf(iev,:)+PD4;
    end
    PC5=0;PD5=0;
    for iev=(ceil(M1/6)-1)*4+1:(ceil(M1/6)-1)*5
%     for iev=3:M1
       PC5= Pcall_opf(iev,:)+PC4;
       PD5= Pdall_opf(iev,:)+PD4;
    end
    PC6=0;PD6=0;
    for iev=(ceil(M1/6)-1)*5+1:M1
%     for iev=3:M1
       PC6= Pcall_opf(iev,:)+PC6;
       PD6= Pdall_opf(iev,:)+PD6;
    end

    Gp=0;Gq=0;
 
    % generation limits
    for n=1:ng
        Constraints_G = [Constraints_G,Pcon_min(n) <= G_P(n,:) <= Pcon_max(n)];
        Constraints_G = [Constraints_G,Qcon_min(n) <= G_Q(n,:) <= Qcon_max(n)];
        Gp=G_P(n,:)+Gp;Gq=G_Q(n,:)+Gq;
    end

    %RE出力约束
    Constraints_RE_P_output = [Constraints_RE_P_output,0<=PV_P_output(:,1:T) <= PV(:,1:T)];
    Constraints_RE_P_output = [Constraints_RE_P_output,0<=W_P_output(:,1:T) <= WP(:,1:T)];
    REp=PV_P_output(1,:)+PV_P_output(2,:)+W_P_output(1,:)+W_P_output(2,:);


    % Neighbooring area power
    Constraints_DN = [Constraints_DN,-2000 <= DN_Buy_P <= DN_Buy_P_limit];
    Constraints_DN = [Constraints_DN,-2000 <= DN_Buy_Q <= DN_Buy_Q_limit];
    pl=sum(Bus_load_P_kW);ql=sum(Bus_load_Q_kW);
    Conp=[];Conq=[];
    Conp=[Gp+REp+DN_Buy_P-(PC1(1:T)+PC2(1:T)+PC3(1:T)+PC4(1:T)+PC5(1:T)+PC6(1:T))+PD1(1:T)+PD2(1:T)+PD3(1:T)+PD4(1:T)+PD5(1:T)+PD6(1:T)-pl(1:T)==0];
    Conq=[Gq+DN_Buy_Q+k*(PD1(1:T)+PD2(1:T)+PD3(1:T)+PD4(1:T)+PD5(1:T)+PD6(1:T)-(PC1(1:T)+PC2(1:T)+PC3(1:T)+PC4(1:T)+PC5(1:T)+PC6(1:T)))-ql(1:T)==0];

    %% ev约束
    Objective3=0;loss=0.05;
    Constraints_ev=[Constraints_ev,Eall_opf(:,1:T)<=Emax_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Eall_opf(:,1:T)>=Emin_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pcall_opf(:,1:T)<=Pcmax_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pdall_opf(:,1:T)<=Pdmax_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pcall_opf(:,1:T)>=Pcmin_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pdall_opf(:,1:T)>=Pdmin_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,El_low(1:M1,1:T)<=El_all(:,1:T)<=El_up(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pcall_opf(:,1:T)<=(m*X(:,1:T))];
    Constraints_ev=[Constraints_ev,Pdall_opf(:,1:T)<=(m*(1-X(:,1:T)))];
    for i=1:M1
        ta_i=csf(i).classt(1,1);
        tl_i=csf(i).classt(1,2);
        nch_i=csf(i).nch;ndis_i=csf(i).ndis;
        Constraints_ev=[Constraints_ev,Pcall_opf(i,tl_i)==0];
        Constraints_ev=[Constraints_ev,Pdall_opf(i,tl_i)==0];
        for t=1:T
            %在聚合调度时间内的约束
            if t>=ta_i&&t<tl_i
                % KKT
                Constraints_kkt=[Constraints_kkt,(price_ch(1,t)-u1_low(i,t)+u1_up(i,t)-nch_i*u3_low(i,t)+nch_i*u3_up(i,t))==0];
                Constraints_kkt=[Constraints_kkt,(-price_dis(1,t)-u2_low(i,t)+u2_up(i,t)+u3_low(i,t)/ndis_i-u3_up(i,t)/ndis_i)==0];
                Constraints_kkt=[Constraints_kkt,u1_low>=0];
                Constraints_kkt=[Constraints_kkt,u1_up>=0];
                Constraints_kkt=[Constraints_kkt,u2_low>=0];
                Constraints_kkt=[Constraints_kkt,u2_up>=0];
                Constraints_kkt=[Constraints_kkt,u3_low>=0];
                Constraints_kkt=[Constraints_kkt,u3_low<=99999999];
                Constraints_kkt=[Constraints_kkt,u3_up>=0];
                Constraints_kkt=[Constraints_kkt,price_dis(1,t)>=0];
                Constraints_kkt=[Constraints_kkt,price_ch(1,t)>=0];
                Constraints_kkt=[Constraints_kkt,price_dis(1,t)<=90*price(1,t)];
                Constraints_kkt=[Constraints_kkt,price_ch(1,t)<=60*price(1,t)];
                Constraints_ev=[Constraints_ev,Eall_opf(i,t+1)==(Eall_opf(i,t)+Pcall_opf(i,t)*nch_i-Pdall_opf(i,t)/ndis_i+Ea_all(i,t)-El_all(i,t))];
                Objective3=Objective3+u1_up(i,t)*Pcmax_all(i,t)+u2_up(i,t)*Pdmax_all(i,t)+u3_low(i,t)*(Emin_all(i,ta_i)-Emin_all(i,t+1))+u3_up(i,t)*(Emax_all(i,t+1)-Emin_all(i,ta_i));
            else
                Constraints_kkt=[Constraints_kkt,u1_low(i,t)==0];
                Constraints_kkt=[Constraints_kkt,u1_up(i,t)==0];
                Constraints_kkt=[Constraints_kkt,u2_low(i,t)==0];
                Constraints_kkt=[Constraints_kkt,u2_up(i,t)==0];
                Constraints_kkt=[Constraints_kkt,u3_low(i,t)==0];
                Constraints_kkt=[Constraints_kkt,u3_up(i,t)==0];
            end
        end

% Objective5=Objective5+u1_up(i,t)*Pcmax_all(i,t)+u2_up(i,t)*Pdmax_all(i,t)+u3_up(i,t)*Emax_all(i,t+1);
%         Objective5=Objective5+u1_up(i,t)*Pcmax_all(i,t)+u2_up(i,t)*Pdmax_all(i,t)+u3_low(i,t)*(Emin_all(i,ta_i)-Emin_all(i,t))+u3_up(i,t)*(Emax_all(i,t)-Emin_all(i,ta_i));
    end

    a_G=[0.1 0.16 0.15 0.1 0.1];
    b_G=[50 30 40 50 40];
    c_G=[3.4 3 2.4 5 3];

Objective1=0;Objective2=0;
for t=1:T
    for n=1:ng
        Objective1 = Objective1+a_G(n).*(G_P(n,t))^2+b_G(n)*G_P(n,t)+c_G(n);
    end
    Objective2 =Objective2+ Eprice(t)*DN_Buy_P(1,t);
 
end
    Objective=Objective1+Objective2+Objective3;

    Cons=[Conp,Conq,Constraints_G,Constraints_DN,Constraints_RE_P_output,Constraints_kkt,Constraints_ev];
    %% 求解
    warning('off','YALMIP:strict');
    options=sdpsettings('solver','cplex');
%     options=sdpsettings('verbose',2,'debug',1,'solver','gurobi');
%     options.gurobi.MIPGapAbs=0.01;
%     options.gurobi.MIPGap=0.01;
%     ops.cplex.MIPGap=0.05
    sol = optimize(Cons,Objective,options)
    Z_objective=double(Objective);
    G_P=double(G_P);
    G_Q=double(G_Q);

    Pcall_opf=double(Pcall_opf);
    Pdall_opf=double(Pdall_opf);
    PV_P_output=double(PV_P_output); 
    W_P_output=double(W_P_output);
    G_P=double(G_P);
%     BusV=double(Bus_V);
    DN_Buy_P=double(DN_Buy_P);
    DN_Buy_Q=double(DN_Buy_Q);

    Objective1=double(Objective1);
    Objective2=double(Objective2);
    Objective3=double(Objective3);

% save('resultOPF_100%','G1_P','G1_Q','PV_P_output','BusV','DN_Buy_P','DN_Buy_Q','Bus_P_injection','Bus_Q_injection','pij','qij','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol','X');

save('resultOPF_DA%','G_P','G_Q','PV_P_output','Pcall_opf','Pdall_opf','Eall_opf','El_all','PC1','PD1','Z_objective','sol','X');

run('calcost.m');
c=1;
cost(c,1)=c1;cost(c,2)=c2;cost(c,3)=c3;cost(c,4)=c4;cost(c,5)=c5;cost(c,6)=c6;




