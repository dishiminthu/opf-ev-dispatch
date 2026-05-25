t11=1;c1=0;c2=0;c3=0;c4=0;c5=0;c6=0;ttt=T;
c1=Objective1;
c2=Objective2;


for i=1:M1
    c3=c3+sum(300*price(1,t11:ttt).*Pcall_opf(i,t11:ttt)-300*price(1,t11:ttt).*Pdall_opf(i,t11:ttt));
    c4=c4+sum(200*price(1,t11:ttt).*Pdall_opf(i,t11:ttt));
end


c5=c1+c2-c4;
c6=c1+c2-c3;

% cost(:,4)*4