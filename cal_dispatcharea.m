function [Ea_single,El_single_up,El_single_low,Emax_single,Emin_single,Pc_single,Pd_single,n]=cal_dispatcharea(cs,i)

tt=192;ns=1;
% numk=1;
classevsize=size(cs(i).classev);
numk=classevsize(1,1);
ta=cs(i).classev(:,4);
tl=cs(i).classev(:,5);
soc=cs(i).classev(:,7);
Eall=cs(i).classev(:,8);
Pall=cs(i).classev(:,9);
nch=cs(i).classev(:,10);
ndis=cs(i).classev(:,11);

%开始计算边界
Emin_single=zeros(numk,tt);
Emax_single=zeros(numk,tt);
Pc_single=zeros(numk,tt);
Pd_single=zeros(numk,tt);
Ea_single=zeros(numk,tt);
El_single_up=zeros(numk,tt);
El_single_low=zeros(numk,tt);
a=0;

for n=ns:numk
    aa=0;aaa=0;
    detat=tl(n,1)-ta(n,1)+1;
    a=a+1;
    ea=soc(n,1)*Eall(n,1);
    edesire=Eall(n,1)*0.95;
    for t=1:detat
        aa=aa+1;
        %up bound
        eup1(1,t)=ea+nch(n,1)*(t-1)*Pall(n,1)/4;
        eup2(1,t)=edesire+ndis(n,1)*(detat-t)*Pall(n,1)/4;

        %low bound
        elow1(1,t)=ea-ndis(n,1)*(t-1)*Pall(n,1)/4;
        elow2(1,t)=edesire-nch(n,1)*(detat-t)*Pall(n,1)/4;


        if t<detat
            Pc_single(a,ta(n,1)+aa-1)=Pall(n,1);
            Pd_single(a,ta(n,1)+aa-1)=Pall(n,1);
        end

    end

    for t=1:detat
        aaa=aaa+1;
        El=[elow1(1,t),elow2(1,t),0];
        eel=sort(El);
        Emin_single(a,ta(n,1)+aaa-1)=eel(3);

        Eu=[eup1(1,t),Eall(n,1)];
        eeu=sort(Eu);
        Emax_single(a,ta(n,1)+aaa-1)=eeu(1);
    end

    Ea_single(a,ta(n,1))=ea;
    El_single_up(a,tl(n,1))=Eall(n,1);
    El_single_low(a,tl(n,1))=edesire;

end
end