
T=192;
load('price.mat');
detaEmaxi_new=Beta(n)*detaEmax0;
detaEmini_new=Beta(n)*detaEmin0;
Ea_i_or=Ea_i;
Ea_i_opf=[Ea_i_or(1,2:T),0];
m=999999999999;

%计算聚合时间内的上下界


tt=192;
Emax_new = sdpvar(1,tt,'full');
Emin_new = sdpvar(1,tt,'full');
pcf = sdpvar(1,tt,'full');
pdf = sdpvar(1,tt,'full');
X = sdpvar(1,tt,'full');
E_lf=sdpvar(1,T,'full');

Constraints=[];
detat=0;Objective =  0;
for t=1:tt

    if t<tl_i&&t>=ta_i
        Constraints = [Constraints, Pc_i*nch_i/4>=Emin_new(1,t+1)-Emin_new(1,t)>=-Pd_i/ndis_i/4];
        Constraints = [Constraints, Pc_i*nch_i/4>=Emax_new(1,t+1)-Emax_new(1,t)>=-Pd_i/ndis_i/4];
    end

    if t>=ta_i&&t<=tl_i
        if t>=ta_0&&t<=tl_0
            detat=detat+1;
            Constraints = [Constraints, Emax_new(1,t)-Ea_i_or(1,ta_i) == detaEmaxi_new(1,detat)];
            Constraints = [Constraints, -Emin_new(1,t)+Ea_i_or(1,ta_i) == detaEmini_new(1,detat)];
        else
            if t<tl_i
                Constraints = [Constraints, Emax_new(1,t+1) == Emax_new(1,t) + nch_i*pcf(1,t)/4 - pdf(1,t)/4/ndis_i + Ea_i_opf(1,t) - E_lf(1,t)];
                Constraints = [Constraints, Emax_new(1,t) == Emin_new(1,t) ];
            end
        end
    end
    if t==tl_0&&tl_i~=tl_0
        Constraints = [Constraints, Emax_new(1,t+1) == Emax_new(1,t) + nch_i*pcf(1,t)/4 - pdf(1,t)/4/ndis_i + Ea_i_opf(1,t) - E_lf(1,t)];
    end
    if t==tl_i&&tl_i~=tl_0
        Constraints = [Constraints, Emax_new(1,t) == Emin_new(1,t) ];
    end

    if t>=ta_i&&t<=tl_i
        Constraints = [Constraints, Emax_new(1,t) <= Emax_i(1,t)+(sqrt((1-Vio_rate)/Vio_rate) * sqrt(0.5))];
        Constraints = [Constraints, Emin_new(1,t) >= Emin_i(1,t)-(sqrt((1-Vio_rate)/Vio_rate) * sqrt(0.5))];
    else
        Constraints = [Constraints, Emax_new(1,t) <= Emax_i(1,t)];
        Constraints = [Constraints, Emin_new(1,t) >= Emin_i(1,t)];
    end

    Constraints=[Constraints,pcf(1,t)<=m*X(1,t)];
    Constraints=[Constraints,pdf(1,t)<=m*(1-X(1,t))];
    Constraints = [Constraints, 0<=pcf<=Pc_i];
    Constraints = [Constraints, 0<=pdf<=Pd_i];

    if t==tl_i
        Constraints=[Constraints,E_lf(1,tl_i)==Emax_new(1,tl_i)];
    else
        Constraints=[Constraints,E_lf(1,t)==0];
    end

    if t<tt
        Objective=Objective+pcf(1,t)*price(t)-pdf(1,t)*price(t);
    end
end



% Compute the optimization problem using gurobi
warning('off','YALMIP:strict');
ops=sdpsettings('verbose',2,'debug',1,'solver','gurobi');
sol=optimize(Constraints,Objective,ops)
Opt_flag=sol.problem;
PPC=double(pcf);
PPD=double(pdf);
elf=double(E_lf);
% csf(i).Emax_snew(kk,:)=double(Emax_new);
% csf(i).Emin_snew(kk,:)=double(Emin_new);

% for t=1:191
%     detaoo(t)=csf(i).Emax_snew(1,t+1)-csf(i).Emax_snew(1,t);
%     detaooo(t)=csf(i).Emax_sold(1,t+1)-csf(i).Emax_sold(1,t);
% 
% 
% end
% detaoo<=nch_i*Pc_i/4;
