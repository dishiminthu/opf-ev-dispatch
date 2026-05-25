%% 指令分解

% Part1 根据beta值分解

for i=1:90
    
    clsize=size(csf(i).Emax_snew);
    numk=clsize(1,1);T=length(G_Q);
    Beta_all(i)=sum(csf(i).Beta);
    ta_0=csf(i).classt(1,1);
    tl_0=csf(i).classt(1,2);
    E_dis=zeros(numk,T);

    disresult(i).Pc_innerdis=zeros(numk,T);
    disresult(i).Pd_innerdis=zeros(numk,T);

    
    for n=1:numk

%         ta_i=csf(i).classevnew(n,4);
%         tl_i=csf(i).classevnew(n,5);

%         nch_i=csf(i).classevnew(n,10);
%         ndis_i=csf(i).classevnew(n,11);

%         Ea_i=[csf(i).Ea_s(n,2:T),0];

        disresult(i).Pc_innerdis(n,:)=Pcall_opf(i,:)*csf(i).Beta(n)/Beta_all(i);
        disresult(i).Pd_innerdis(n,:)=Pdall_opf(i,:)*csf(i).Beta(n)/Beta_all(i);

%         if ta_i<ta_0
%             disresult(i).Pc_innerdis(n,ta_i:ta_0-1)=csf(i).Pc_snew(n,ta_i:ta_0-1);
%             disresult(i).Pd_innerdis(n,ta_i:ta_0-1)=csf(i).Pd_snew(n,ta_i:ta_0-1);
%         end
%         disresult(i).Pc_innerdis(n,tl_0:tl_i)=csf(i).Pc_snew(n,tl_0:tl_i);
%         disresult(i).Pd_innerdis(n,tl_0:tl_i)=csf(i).Pd_snew(n,tl_0:tl_i);

% % %         %验证在范围内
% % %         
% % %         for t=1:192
% % %             if t>=ta_i-1&&t<=tl_i
% % %                 if t>=ta_0&&t<tl_0
% % % 
% % %                     E_dis(n,t+1)=E_dis(n,t)+disresult(i).Pc_innerdis(n,t)*nch_i/4-disresult(i).Pd_innerdis(n,t)*ndis_i/4+Ea_i(1,t)-csf(i).El_s(n,t);
% % % 
% % %                 else
% % % 
% % %                     E_dis(n,t+1)=E_dis(n,t)+disresult(i).Pc_innerdis(n,t)/4-disresult(i).Pd_innerdis(n,t)/4+Ea_i(1,t)-csf(i).El_s(n,t);
% % % 
% % %                 end
% % %             end
% % %         end
% % % 
    end
% % %     csf(i).Emin_snew<=E_dis<=csf(i).Emax_snew;
end


%Part 2 优化分解
aaa=1;
load('resultOPFDA%.mat');
load('csfinal%.mat');
if aaa==1
    
for i=1:length(csf)

    clsize=size(csf(i).Emax_snew);
    numk=clsize(1,1);
%     T=clsize(1,2);
    T=34;
    m=9999999999999999;
    
%     ta_0=csf(i).classt(1,1);
%     tl_0=csf(i).classt(1,2);
    
    cons=[];obj=0;

    %定义决策变量
    Pc_opfdis=sdpvar(numk,T,'full');
    Pd_opfdis=sdpvar(numk,T,'full');
    E_opfdis=sdpvar(numk,T,'full');
    E_ldis=sdpvar(numk,T,'full');
    X=intvar(numk,T,'full');
    pcall=sdpvar(1,T,'full');
    pdall=sdpvar(1,T,'full');


%     cons=[cons,pdall(:,:)==Pd_opfdis(:,:)];
%     cons=[cons,pcall(:,:)==Pc_opfdis(:,:)];

    cons=[cons,pdall(:,:)==sum(Pd_opfdis(:,:))];
    cons=[cons,pcall(:,:)==sum(Pc_opfdis(:,:))];
    cons=[cons,csf(i).Emin_sold(:,1:T)<=E_opfdis(:,1:T)<=csf(i).Emax_sold(:,1:T)];

%     cons=[cons,Pc_opfdis(:,1:T)==pc_opf(:,1:T)];
%     cons=[cons,Pd_opfdis(:,1:T)==pd_opf(:,1:T)];

    cons=[cons,csf(i).Pc_snewlow(:,1:T)<=Pc_opfdis(:,1:T)<=csf(i).Pc_sold(:,1:T)];
    cons=[cons,csf(i).Pd_snewlow(:,1:T)<=Pd_opfdis(:,1:T)<=csf(i).Pd_sold(:,1:T)];

    for t=1:T-1
        for n=1:numk

            nch_i=csf(i).classevnew(n,10);
            ndis_i=csf(i).classevnew(n,11);
            ta_i=csf(i).classevnew(n,4);
            tl_i=csf(i).classevnew(n,5);
            Ea_i=[csf(i).Ea_sold(n,2:T),0];

            cons=[cons,E_opfdis(n,1)==csf(i).Ea_sold(n,1)];
            cons=[cons,csf(i).El_sold_low(n,t)<=E_ldis(n,t)<=csf(i).El_sold_up(n,t)];

            
            %                 if t>=ta_0&&t<tl_0
            cons=[cons,E_opfdis(n,t+1)==E_opfdis(n,t)+nch_i*Pc_opfdis(n,t)-Pd_opfdis(n,t)/ndis_i+Ea_i(1,t)-E_ldis(n,t)];
            cons=[cons,Pc_opfdis(n,t)<=m*X(n,t)];
            cons=[cons,Pd_opfdis(n,t)<=m*(1-X(n,t))];
%                 else
%                     cons=[cons,E_opfdis(n,t+1)==E_opfdis(n,t)+Pc_opfdis(n,t)/4-Pd_opfdis(n,t)/4+Ea_i(1,t)-E_ldis(n,t)];
%                 end
           
        end
        aa=(Pcall_opf(i,t)-pcall(1,t))^2+(Pdall_opf(i,t)-pdall(1,t))^2;
        obj=obj+aa;
    end
    warning('off','YALMIP:strict');
    options=sdpsettings('verbose',2,'debug',1,'solver','gurobi');
%     options.gurobi.MIPGapAbs=0.01;
%     options.gurobi.MIPGap=0.01;
    sol = optimize(cons,obj,options)

    disresultopf(i).objective=double(obj);
    disresultopf(i).Pc_opfdis=double(Pc_opfdis);
    disresultopf(i).Pd_opfdis=double(Pd_opfdis);
    disresultopf(i).PCsum=double(pcall);
    disresultopf(i).PDsum=double(pdall);
    disresultopf(i).E_opfdis=double(E_opfdis);
    disresultopf(i).soltime=sol;

end

end


for t=1:5
    time1=0;time2=0;
    for i=18*(t-1)+1:18*t

        time1=disresultopf(i).soltime.solvertime+time1;
        time2=disresultopf(i).soltime.yalmiptime+time2;

    end
    time(t)=time1+time2;
end











  