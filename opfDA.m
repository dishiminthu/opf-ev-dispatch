%21.12.08
% function [G1_P,G1_Q,PV_P_output,BusV,DN_Buy_P,DN_Buy_Q,Bus_P_injection,Bus_Q_injection,pij,qij,Pcall_opf,Pdall_opf,Eall_opf,El_all,PC1,PD1,Z_objective,sol,price_dis,price_ch]=opf_topology(csf)
run('sys_33.m');
% load('price.mat');
T=131;Objective1=0;Objective2=0;Objective3=0;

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
M1=Msize(1,1);M2=T;

%% decision variable
    
    % thermal generators
    G1_P= sdpvar(1,T,'full');%发电机1有功出力
    G1_Q= sdpvar(1,T,'full');%发电机1无功出力
%     G2_P= sdpvar(1,N,'full');%发电机2有功出力
%     G2_Q= sdpvar(1,N,'full');%发电机2无功出力
    
    % renewables
    PV_P_output= sdpvar(1,T,'full');%光伏有功出力
    W_P_output= sdpvar(1,T,'full');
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

    Eall_opf=sdpvar(M1,M2,'full');
    El_all=sdpvar(M1,M2,'full');

    X=intvar(M1,M2,'full');
%     m=10000000000;
    m=100000000;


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
    Constraints_G = [Constraints_G,Pcon_min(1) <= G1_P <= Pcon_max(1)];
    Constraints_G = [Constraints_G,Qcon_min(1) <= G1_Q <= Qcon_max(1)];

    %RE出力约束
    Constraints_RE_P_output = [Constraints_RE_P_output,0<=PV_P_output(1:T) <= PV(1:T)];
    Constraints_RE_P_output = [Constraints_RE_P_output,0<=W_P_output(1:T) <= WP(1:T)];

    % Neighbooring area power
    Constraints_DN = [Constraints_DN,-8000 <= DN_Buy_P <= DN_Buy_P_limit];
    Constraints_DN = [Constraints_DN,-8000 <= DN_Buy_Q <= DN_Buy_Q_limit];

    % Power/reactive power balence
    PC1=0;PD1=0;
    for iev=1:ceil(M1/3)-1
%     for iev=1:1
       PC1= Pcall_opf(iev,:)+PC1;
       PD1= Pdall_opf(iev,:)+PD1;
    end
    PC2=0;PD2=0;
    for iev=ceil(M1/3):(ceil(M1/3)-1)*2
%     for iev=2:2
       PC2= Pcall_opf(iev,:)+PC2;
       PD2= Pdall_opf(iev,:)+PD2;
    end
    PC3=0;PD3=0;
    for iev=(ceil(M1/3)-1)*2+1:M1
%     for iev=3:M1
       PC3= Pcall_opf(iev,:)+PC3;
       PD3= Pdall_opf(iev,:)+PD3;
    end

    %支路潮流限制
    for i=1:Bus_Number
        for j=1:Bus_Number
            Constraints_Pij_limit=[Constraints_Pij_limit, -Pij_limit(i,j)<= P_ij(i,:,j) <=Pij_limit(i,j) ];
            Constraints_Qij_limit=[Constraints_Qij_limit, -Qij_limit(i,j)<= Q_ij(i,:,j) <=Qij_limit(i,j) ];
        end
    end

    Constraints_V_limit = [Constraints_V_limit, Bus_V(1,:)== 1 ]; %各时刻满足潮流方程。
    Constraints_V_limit=[Constraints_V_limit,0.95 <= Bus_V(:,:) <= 1.05];

    for k_row=1:33
            switch k_row
                case {1}
                    Constraints_Pij_limit = [Constraints_Pij_limit,  P_ij(1,:,2) == DN_Buy_P(1,:)];
                    Constraints_Qij_limit = [Constraints_Qij_limit,  Q_ij(1,:,2) == DN_Buy_Q(1,:)];
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(1,:,2)-Bus_load_P_kW(2,1:T))== (P_ij(2,:,3) + P_ij(2,:,19))];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(1,:,2)-Bus_load_Q_kW(2,1:T))== (Q_ij(2,:,3) + Q_ij(2,:,19))];

                    % %                 Constraints_Pij_limit = [Constraints_Pij_limit,  P_ij(2,19,:)==Bus_load_P_kW(19,:)];
                    % %                 Constraints_Qij_limit = [Constraints_Qij_limit,  Q_ij(2,19,:)== Bus_load_Q_kW(19,:)];
                    % %                 Constraints_Pij_limit = [Constraints_Pij_limit,  P_ij(2,3,:)==Bus_load_P_kW(3,:)];
                    % %                 Constraints_Qij_limit = [Constraints_Qij_limit,  Q_ij(2,3,:)==Bus_load_Q_kW(3,:)];
                case {2}
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(2,:,19)-Bus_load_P_kW(19,1:T))==P_ij(19,:,20) ];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(2,:,19)-Bus_load_Q_kW(19,1:T))==Q_ij(19,:,20) ];
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(2,:,3)-Bus_load_P_kW(3,1:T))==(P_ij(3,:,4) + P_ij(3,:,23))];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(2,:,3)-Bus_load_Q_kW(3,1:T))==(Q_ij(3,:,4) + Q_ij(3,:,23))];
                case {3}
                    %3-4
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(k_row,:,k_row+1) -Bus_load_P_kW(k_row+1,1:T)-(PC3-PD3))==P_ij(k_row+1,:,k_row+2) ];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(k_row,:,k_row+1) -Bus_load_Q_kW(k_row+1,1:T)-k*(PC3-PD3))==Q_ij(k_row+1,:,k_row+2) ];
                    %3-23
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(k_row,:,23) -Bus_load_P_kW(23,1:T))== P_ij(23,:,24) ];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(k_row,:,23) -Bus_load_Q_kW(23,1:T))== Q_ij(23,:,24) ];
                case {5}
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(5,:,6) -Bus_load_P_kW(6,1:T))== (P_ij(6,:,7) + P_ij(6,:,26))];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(5,:,6) -Bus_load_Q_kW(6,1:T))== (Q_ij(6,:,7) + Q_ij(6,:,26))];
                case {6}
                    %6-7
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(6,:,7)+G1_P(1,:)-Bus_load_P_kW(7,1:T))== P_ij(7,:,8) ];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(6,:,7)+G1_Q(1,:)-Bus_load_Q_kW(7,1:T))== Q_ij(7,:,8) ];
                    %6-26
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(k_row,:,26)-Bus_load_P_kW(26,1:T))== P_ij(26,:,27) ];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(k_row,:,26)-Bus_load_Q_kW(26,1:T))== Q_ij(26,:,27) ];
                case {7}
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(7,:,8)+PV_P_output(1,:)-Bus_load_P_kW(8,1:T))== P_ij(8,:,9) ];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(7,:,8)-Bus_load_Q_kW(8,1:T))== Q_ij(8,:,9) ];
                case {10}
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(10,:,11)-(PC1-PD1)-Bus_load_P_kW(11,1:T))== P_ij(11,:,12) ];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(10,:,11)-k*(PC1-PD1)-Bus_load_Q_kW(11,1:T))== Q_ij(11,:,12) ];
                case {17}
                    Constraints_Pij_limit = [Constraints_Pij_limit,P_ij(k_row,:,k_row+1)== Bus_load_P_kW(k_row+1,1:T)];
                    Constraints_Qij_limit = [Constraints_Qij_limit,Q_ij(k_row,:,k_row+1)== Bus_load_Q_kW(k_row+1,1:T)];
                case {18}
                case {21}
                    Constraints_Pij_limit = [Constraints_Pij_limit,P_ij(k_row,:,k_row+1)==Bus_load_P_kW(k_row+1,1:T)];
                    Constraints_Qij_limit = [Constraints_Qij_limit,Q_ij(k_row,:,k_row+1)==Bus_load_Q_kW(k_row+1,1:T)];
                case {22}
                case {24}
                    Constraints_Pij_limit = [Constraints_Pij_limit,P_ij(k_row,:,k_row+1)==Bus_load_P_kW(k_row+1,1:T)];
                    Constraints_Qij_limit = [Constraints_Qij_limit,Q_ij(k_row,:,k_row+1)==Bus_load_Q_kW(k_row+1,1:T)];
                case {25}
                case {27}
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(27,:,28)+W_P_output(1,:)-Bus_load_P_kW(28,1:T))== P_ij(28,:,29) ];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(27,:,28)-Bus_load_Q_kW(28,1:T))== Q_ij(28,:,29) ];
                case {32}
                    Constraints_Pij_limit = [Constraints_Pij_limit,(P_ij(k_row,:,k_row+1)-(PC2-PD2))==Bus_load_P_kW(k_row+1,1:T)];
                    Constraints_Qij_limit = [Constraints_Qij_limit,(Q_ij(k_row,:,k_row+1)-k*(PC2-PD2))==Bus_load_Q_kW(k_row+1,1:T)];
                case {33}
                otherwise
                    Constraints_Pij_limit=[Constraints_Pij_limit,(P_ij(k_row,:,k_row+1)-Bus_load_P_kW(k_row+1,1:T))== P_ij(k_row+1,:,k_row+2)];
                    Constraints_Qij_limit=[Constraints_Qij_limit,(Q_ij(k_row,:,k_row+1)-Bus_load_Q_kW(k_row+1,1:T))== Q_ij(k_row+1,:,k_row+2)];
            end

            Constraints_Pij_limit=[Constraints_Pij_limit,P_ij(32,:,33) + Bus_P_injection(33,:) == 0];
            Constraints_Qij_limit=[Constraints_Qij_limit,Q_ij(32,:,33) + Bus_Q_injection(33,:) == 0];
    end
    %支路电压潮流限制
    base=1000;
    for k_row=1:32
        switch k_row
            case {2}
                Constraints_V_limit=[Constraints_V_limit,Bus_V(k_row,:) - Bus_V(k_row+1,:) == Rij_matrix(k_row,k_row+1) * P_ij(k_row,:,k_row+1)/base + Xij_matrix(k_row,k_row+1) * Q_ij(k_row,:,k_row+1)/base];
                Constraints_V_limit=[Constraints_V_limit,Bus_V(k_row,:) - Bus_V(19,:) == Rij_matrix(k_row,19) * P_ij(k_row,:,19)/base + Xij_matrix(k_row,19) * Q_ij(k_row,:,19)/base];
            case {3}
                Constraints_V_limit=[Constraints_V_limit,Bus_V(k_row,:) - Bus_V(k_row+1,:) == Rij_matrix(k_row,k_row+1) * P_ij(k_row,:,k_row+1)/base + Xij_matrix(k_row,k_row+1) * Q_ij(k_row,:,k_row+1)/base];
                Constraints_V_limit=[Constraints_V_limit,Bus_V(k_row,:) - Bus_V(23,:) == Rij_matrix(k_row,23) * P_ij(k_row,:,23)/base + Xij_matrix(k_row,23) * Q_ij(k_row,:,23)/base];
            case {6}
                Constraints_V_limit=[Constraints_V_limit,Bus_V(k_row,:) - Bus_V(k_row+1,:) == Rij_matrix(k_row,k_row+1) * P_ij(k_row,:,k_row+1)/base + Xij_matrix(k_row,k_row+1) * Q_ij(k_row,:,k_row+1)/base];
                Constraints_V_limit=[Constraints_V_limit,Bus_V(k_row,:) - Bus_V(26,:) == Rij_matrix(k_row,26) * P_ij(k_row,:,26) /base+ Xij_matrix(k_row,26) * Q_ij(k_row,:,26)/base];
            case {18}
            case {22}
            case {25}
            otherwise
                Constraints_V_limit=[Constraints_V_limit,Bus_V(k_row,:) - Bus_V(k_row+1,:) == Rij_matrix(k_row,k_row+1) * P_ij(k_row,:,k_row+1)/base + Xij_matrix(k_row,k_row+1) * Q_ij(k_row,:,k_row+1)/base];
        end
    end


    for i=1:Bus_Number
        for j=1:Bus_Number
            Constraints_Pij_limit=[Constraints_Pij_limit, -Pij_limit(i,j) <= P_ij(i,:,j) <= Pij_limit(i,j) ];
            Constraints_Pij_limit=[Constraints_Pij_limit, P_ij(i,:,j) == -P_ij(j,:,i)  ];
            Constraints_Qij_limit=[Constraints_Qij_limit, -Qij_limit(i,j) <= Q_ij(i,:,j) <= Qij_limit(i,j) ];
            Constraints_Qij_limit=[Constraints_Qij_limit, Q_ij(i,:,j) == -Q_ij(j,:,i) ];
        end
    end


    %% ev约束

    Constraints_ev=[Constraints_ev,Eall_opf(:,1:T)<=Emax_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Eall_opf(:,1:T)>=Emin_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pcall_opf(:,1:T)<=Pcmax_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pdall_opf(:,1:T)<=Pdmax_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pcall_opf(:,1:T)>=Pcmin_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pdall_opf(:,1:T)>=Pdmin_all(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,El_low(1:M1,1:T)<=El_all(:,1:T)<=El_up(1:M1,1:T)];
    Constraints_ev=[Constraints_ev,Pcall_opf<=(m*X)];
    Constraints_ev=[Constraints_ev,Pdall_opf<=(m*(1-X))];
    for i=1:M1
        ta_i=taa(i);
        tl_i=tla(i);
        if tl_i>=T
            tl_i=T;
        end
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
                Constraints_kkt=[Constraints_kkt,price_dis(1,t)<=999999];
                Constraints_kkt=[Constraints_kkt,price_ch(1,t)<=999999];
                Constraints_ev=[Constraints_ev,Eall_opf(i,t+1)==(Eall_opf(i,t)+Pcall_opf(i,t)*nch_i/4-Pdall_opf(i,t)/4/ndis_i+Ea_all(i,t)-El_all(i,t))];
                Objective3=Objective3+u1_up(i,t)*Pcmax_all(i,t)+u2_up(i,t)*Pdmax_all(i,t)+u3_low(i,t)*(Emin_all(i,ta_i)-Emin_all(i,t+1))+u3_up(i,t)*(Emax_all(i,t+1)-Emin_all(i,ta_i));
%                 Objective3=Objective3-Pdall_opf(i,t);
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
    
   
    a_G=[0.00252 10];
    b_G=[0.1 56.5];
    c_G=[3.4 3];
%     a_G=[0 0];
%     b_G=[0 0];
%     c_G=[0 0];
for t=1:T
    Objective1 = Objective1+a_G(1).*(G1_P(1,t))^2+b_G(1)*G1_P(1,t)+c_G(1);
    %     Objective2 = a_G(2).*(G2_P(1,t))^2+b_G(2)*G2_P(1,t);
    %     Objective1 = b_G(1)*G1_P(1,t)+r(1)*(b_G(1)*R_G(1,t))+c_G(1);
    %     Objective2 = b_G(2)*G2_P(1,t)+r(2)*(b_G(2)*R_G(2,t))+c_G(2);
    Objective2 =Objective2+ Eprice(t)*DN_Buy_P(1,t);
    %     Objective4 = Eprice(t)*PV_P_output(1,t);
end
    Objective=Objective1+Objective2+Objective3;


    Constraints_balance=[Constraints_Pij_limit,Constraints_Qij_limit,Constraints_V_limit];

%     Cons=[Constraints_G,Constraints_DN,Constraints_balance,Constraints_ev,Constraints_PV_P_output];
    Cons=[Constraints_G,Constraints_DN,Constraints_balance,Constraints_RE_P_output,Constraints_ev,Constraints_kkt];
    %% 求解
    warning('off','YALMIP:strict');
%     options=sdpsettings('solver','cplex');
    options=sdpsettings('verbose',2,'debug',1,'solver','gurobi');
%     options.gurobi.MIPGapAbs=0.01;
%     options.gurobi.MIPGap=0.01;
%     ops.cplex.MIPGap=0.05
    sol = optimize(Cons,Objective,options)
    Z_objective=double(Objective);
    G1_P=double(G1_P);
    G1_Q=double(G1_Q);
%     PG2=double(G2_P);
%     QG2=double(G2_Q);
    PV_P_output=double(PV_P_output); 
    W_P_output=double(W_P_output);
    BusV=double(Bus_V);
    DN_Buy_P=double(DN_Buy_P);
    DN_Buy_Q=double(DN_Buy_Q);
%     Buy_R=double(DN_Buy_R);
   
    pij=double(P_ij);
    qij=double(Q_ij);
%     RG=double(R_G);

    Pcall_opf=double(Pcall_opf);
    Pdall_opf=double(Pdall_opf);
    Eall_opf=double(Eall_opf);
    El_all=double(El_all);
    PC1=double(PC1);PD1=double(PD1);
    price_dis=double(price_dis);
    price_ch=double(price_ch);
    X=double(X);

%     u3_low=double(u3_low);
%     u3_up=double(u3_up);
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




