clc
clear all
% 数目
num_G=5;num_PV=2;num_WT=2;num_AG=5;
connect_G=[32,52,68,95,130];connect_PV=[43,59];connect_WT=[22,111];connect_AG=[20,36,74,100,106];

load('csfinal%.mat');
load('Pload.mat');
load('PV_pu.mat');
load('P_Wind_pu24');
run('sys141.m');
load('price.mat');
%% parameters
T=48;

B_G=zeros(Bus_Number,num_G);
for i=1:num_G
    B_G(connect_G(1,i),i)=1;%generator
end

B_PV=zeros(Bus_Number,num_PV);
for i=1:num_PV
    B_PV(connect_PV(1,i),i)=1;%PV
end

B_WT=zeros(Bus_Number,num_WT);
for i=1:num_WT
    B_WT(connect_WT(1,i),i)=1;%WT
end

B_AG=zeros(Bus_Number,num_AG);
for i=1:num_AG
    B_AG(connect_AG(1,i),i)=1;%AG
end

B_pij=zeros(Bus_Number,Bus_Number);
for i=1:length(branch)
    B_pij(branch(i,1),branch(i,2))=1;
    B_pij(branch(i,2),branch(i,1))=1;
end
%% grid
Pij_limit=500000000000;
Qij_limit=500000000000;
load('RMprice.mat');
DN_Buy_P_limit=20000;
DN_Buy_Q_limit=20000;
Eprice=500*RM_Price_pu;
Rij_matrix=branch(:,3);
Xij_matrix=branch(:,4);
%% generator
DG_con_SN=[2000,3000,2000,3000,2000];
Pcon_max=[DG_con_SN(1),DG_con_SN(2),DG_con_SN(3),DG_con_SN(4),DG_con_SN(5)];
Qcon_max=[DG_con_SN(1),DG_con_SN(2),DG_con_SN(3),DG_con_SN(4),DG_con_SN(5)];
Qcon_min=[-DG_con_SN(1),-DG_con_SN(2),-DG_con_SN(3),-DG_con_SN(4),-DG_con_SN(5)];
Pcon_min=[0,0,0,0,0];
%% PV

PV=[1000;2000].*P_PV_pu;
%% WT

WP=[3000;1000].*P_Wind_pu24;
%% load

a_p=P_Eload_pu;
a_q=P_Eload_pu;
Bus_load_P_kW=bus(:,3).*a_p;
Bus_load_Q_kW=bus(:,4).*a_q;

%% EV
k=0.9;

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

    Ea_all(i,:)=[Ea(i,2:T),0];
    El_up(i,:)=sum(csf(i).El_sold_up);
    El_low(i,:)=sum(csf(i).El_sold_low);
end
Msize=size(Pcmax_all);
M1=Msize(1,1);M2=Msize(1,2);



%% decision variable
    
    % thermal generators
    G_P= sdpvar(num_G,T,'full');%发电机1有功出力
    G_Q= sdpvar(num_G,T,'full');%发电机1无功出力
%     G2_P= sdpvar(1,N,'full');%发电机2有功出力
%     G2_Q= sdpvar(1,N,'full');%发电机2无功出力
    
    % renewables
    PV_P_output= sdpvar(num_PV,T,'full');%光伏有功出力
    W_P_output= sdpvar(num_WT,T,'full');
    % % WF_P_output= sdpvar(1,N,'full');%风电有功出力
    
    % neighbooring area
    DN_Buy_P=sdpvar(1,T,'full');%从其他区域的购电量
%     DN_Buy_R=sdpvar(1,N,'full');%从其他区域的购电量
    DN_Buy_Q=sdpvar(1,T,'full');%从其他区域的购电量

    %system
    Bus_V=sdpvar(Bus_Number,T,'full');%Bus电压(p.u.)
    Bus_P_injection=sdpvar(Bus_Number,T,'full');%Bus有功功率注入（p.u.）
    Bus_Q_injection=sdpvar(Bus_Number,T,'full');%Bus无功功率注入（p.u.）
    P_ij=sdpvar(Bus_Number,T,Bus_Number,'full');
    Q_ij=sdpvar(Bus_Number,T,Bus_Number,'full');
    
    %EV
    
    Pcall_opf=sdpvar(M1,M2,'full');
    Pdall_opf=sdpvar(M1,M2,'full');
    PC_ev=sdpvar(num_AG,M2,'full');
    PD_ev=sdpvar(num_AG,M2,'full');

    Eall_opf=sdpvar(M1,M2,'full');
    El_all=sdpvar(M1,M2,'full');

    X=intvar(M1,M2,'full');
%     m=10000000000;
    m=10000000000000000000000;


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
    Constraints_Pij_limit=[];
    Constraints_Qij_limit=[];
    Constraints_V_limit=[];
    Constraints_RE_P_output=[];
    Constraints_DN=[];
    Constraints_ev=[];
    Constraints_kkt=[];
    Objective=0;

%% Constraints

    % generation limits
    for n=1:num_G
        Constraints_G = [Constraints_G,Pcon_min(n) <= G_P(n,:) <= Pcon_max(n)];
        Constraints_G = [Constraints_G,Qcon_min(n) <= G_Q(n,:) <= Qcon_max(n)];
    end

    %RE出力约束

    Constraints_RE_P_output = [Constraints_RE_P_output,0<=PV_P_output<=PV];

    Constraints_RE_P_output = [Constraints_RE_P_output,0<=W_P_output<=WP];


    % Neighbooring area power
    Constraints_DN = [Constraints_DN,-10000 <= DN_Buy_P <= DN_Buy_P_limit];
    Constraints_DN = [Constraints_DN,-10000 <= DN_Buy_Q <= DN_Buy_Q_limit];

    % Power/reactive power balence

    %系统功率平衡
    n=1;
    Constraints_Pij_limit = Constraints_Pij_limit+[ B_G(n,:)*G_P(:,:)+B_PV(n,:)*PV_P_output(:,:)+B_WT(n,:)*W_P_output(:,:)-B_AG(n,:)*(PC_ev(:,:)-PD_ev(:,:))+DN_Buy_P(1,:)== p_load(n,:)+ Bus_P_injection(n,:)];
    Constraints_Qij_limit = Constraints_Qij_limit+[ B_G(n,:)*G_Q(:,:)-k*B_AG(n,:)*(PC_ev(:,:)-PD_ev(:,:))+DN_Buy_Q(1,:)==q_load(n,:)+Bus_Q_injection(n,:)];

    for n=2:Bus_Number
        Constraints_Pij_limit = Constraints_Pij_limit+[ B_G(n,:)*G_P(:,:)+B_PV(n,:)*PV_P_output(:,:)+B_WT(n,:)*W_P_output(:,:)-B_AG(n,:)*(PC_ev(:,:)-PD_ev(:,:))== p_load(n,:)+ Bus_P_injection(n,:)];
        Constraints_Qij_limit = Constraints_Qij_limit+[ B_G(n,:)*G_Q(:,:)-k*B_AG(n,:)*(PC_ev(:,:)-PD_ev(:,:))==q_load(n,:)+Bus_Q_injection(n,:)];
    end

    %支路潮流限制
    for i=1:Bus_Number
        Constraints_Pij_limit = Constraints_Pij_limit+[B_pij(i,:)*P_ij(:,:,i)+Bus_P_injection(i,:)==0];
        Constraints_Qij_limit = Constraints_Qij_limit+[B_pij(i,:)*Q_ij(:,:,i)+Bus_Q_injection(i,:)==0];
    end
%     Constraints_Pij_limit=[Constraints_Pij_limit, P_ij==-pagetranspose(P_ij) ];
%     Constraints_Qij_limit=[Constraints_Qij_limit, Q_ij==-pagetranspose(Q_ij) ];

    Constraints_Pij_limit=[Constraints_Pij_limit, -Pij_limit<= P_ij <=Pij_limit ];
    Constraints_Qij_limit=[Constraints_Qij_limit, -Qij_limit<= Q_ij <=Qij_limit ];

    Constraints_V_limit = [Constraints_V_limit, Bus_V(1,:)== 1 ]; %各时刻满足潮流方程。
    Constraints_V_limit=[Constraints_V_limit,0.95 <= Bus_V(:,:) <= 1.05];

    %支路电压潮流限制
    base=1000;
    for n=1:length(branch)
        Constraints_V_limit=[Constraints_V_limit,Bus_V(branch(n,1),:) - Bus_V(branch(n,2),:) == Rij_matrix(n,1)* P_ij(branch(n,1),:,branch(n,2))/base + Xij_matrix(n,1)* Q_ij(branch(n,1),:,branch(n,2))/base];
        Constraints_V_limit=[Constraints_V_limit,Bus_V(branch(n,1),:) - Bus_V(branch(n,2),:) == Rij_matrix(n,1)* P_ij(branch(n,1),:,branch(n,2)) /base+ Xij_matrix(n,1)* Q_ij(branch(n,1),:,branch(n,2))/base];
    end

    %% ev约束
    %     PC_ev=zeros(num_AG,T);PD_ev=zeros(num_AG,T);
    for nkk=1:num_AG
        if nkk<num_AG
            Constraints_ev=[Constraints_ev,PC_ev(nkk,:)==sum(Pcall_opf((nkk-1)*ceil(M1/num_AG)+1:nkk*ceil(M1/num_AG),:))];
            Constraints_ev=[Constraints_ev,PD_ev(nkk,:)==sum(Pdall_opf((nkk-1)*ceil(M1/num_AG)+1:nkk*ceil(M1/num_AG),:))];
        else
            Constraints_ev=[Constraints_ev,PC_ev(nkk,:)==sum(Pcall_opf((nkk-1)*ceil(M1/num_AG)+1:num_AG,:))];
            Constraints_ev=[Constraints_ev,PD_ev(nkk,:)==sum(Pdall_opf((nkk-1)*ceil(M1/num_AG)+1:num_AG,:))];

        end
    end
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
        for n=1:num_G
            Objective1 = Objective1+a_G(n).*(G_P(n,t))^2+b_G(n)*G_P(n,t)+c_G(n);
        end
        Objective2 =Objective2+ Eprice(t)*DN_Buy_P(1,t);

    end
    Objective=Objective1+Objective2+Objective3;


    Constraints_balance=[Constraints_Pij_limit,Constraints_Qij_limit,Constraints_V_limit];

%     Cons=[Constraints_G,Constraints_DN,Constraints_balance,Constraints_RE_P_output];
    Cons=[Constraints_G,Constraints_DN,Constraints_balance,Constraints_RE_P_output,Constraints_ev,Constraints_kkt];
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
%     PG2=double(G2_P);
%     QG2=double(G2_Q);
    PV_P_output=double(PV_P_output); 
    W_P_output=double(W_P_output);
    BusV=double(Bus_V);
    DN_Buy_P=double(DN_Buy_P);
    DN_Buy_Q=double(DN_Buy_Q);
%     Buy_R=double(DN_Buy_R);
   
    P_ij=double(P_ij);
    Q_ij=double(Q_ij);
    Bus_P_injection=double(Bus_P_injection);
    Bus_Q_injection=double(Bus_Q_injection);
%     RG=double(R_G);

    Pcall_opf=double(Pcall_opf);
    Pdall_opf=double(Pdall_opf);
    Eall_opf=double(Eall_opf);
    El_all=double(El_all);
    PC_ev=double(PC_ev);PD_ev=double(PD_ev);
    price_dis=double(price_dis);
    price_ch=double(price_ch);
    X=double(X);

    u3_low=double(u3_low);
    u3_up=double(u3_up);
    Objective1=double(Objective1);
    Objective2=double(Objective2);
    Objective3=double(Objective3);

    %%
%     [model,recoverymodel] = export(Cons_SP,obj_SP1,ops);%导出模型
%     gurobi_write(model,'test.lp');%导出模型文件
    % gurobi_iis(model);


% end 

% % for i=1:length(csf)
% %     ta_i=csf(i).classt(1,1);
% %     tl_i=csf(i).classt(1,2);
% %     detemin(i,ta_i:tl_i)=Emin_all(i,ta_i)-Emin_all(i,ta_i:tl_i);
% %     detemax(i,ta_i:tl_i)=Emax_all(i,ta_i:tl_i)-Emin_all(i,ta_i);
% % end


% dual(Constraints_G(1,1))




