function [Ea_0,El_0,Emax_0,Emin_0,Pc_0,Pd_0]=findset0(Eall_0,Pall_0,soc_0,ta,tl,nch,ndis)

tt=192;

%开始计算边界
Emin_0=zeros(1,tt);
Emax_0=zeros(1,tt);
Pc_0=zeros(1,tt);
Pd_0=zeros(1,tt);
Ea_0=zeros(1,tt);
El_0=zeros(1,tt);

aa=0;aaa=0;
detat=tl-ta+1;
ea=soc_0*Eall_0;
edesire=Eall_0*0.95;
for t=1:detat
    aa=aa+1;
    %up bound
    eup1(1,t)=ea+nch(1,1)*(t-1)*Pall_0(1,1)/4;
    eup2(1,t)=edesire+ndis(1,1)*(detat-t)*Pall_0(1,1)/4;

    %low bound
    elow1(1,t)=ea-ndis(1,1)*(t-1)*Pall_0(1,1)/4;
    elow2(1,t)=edesire-nch(1,1)*(detat-t)*Pall_0(1,1)/4;


    Pc_0(1,ta(1,1)+aa-1)=Pall_0(1,1);
    Pd_0(1,ta(1,1)+aa-1)=Pall_0(1,1);

end

for t=1:detat
    aaa=aaa+1;
    El=[elow1(1,t),elow2(1,t),0];
    eel=sort(El);
    Emin_0(1,ta(1,1)+aaa-1)=eel(3);

    Eu=[eup1(1,t),Eall_0(1,1)];
    eeu=sort(Eu);
    Emax_0(1,ta(1,1)+aaa-1)=eeu(1);
end

Ea_0(1,ta(1,1))=ea;
El_0(1,tl(1,1))=edesire;

end



