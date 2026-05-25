% cal beta(p.u.)
clc
clear all
load('csfinal%.mat');
a=1;b=0;

for i=1:length(csf)
    Snew=[];Sold=[];beta_pu=[];
    numk=length(csf(i).Beta);
    for n=1:numk
        T=48;
        ta=csf(i).classt(1,1);
        tl=csf(i).classt(1,2)+1;

        x=[ta:tl,fliplr(ta:tl)];
        y1=[csf(i).Emax_snew(n,ta:tl),fliplr(csf(i).Emin_snew(n,ta:tl))];
        Snew(a,n)=polyarea(x,y1);

        x=[ta:tl,fliplr(ta:tl)];
%         x=[1:T,fliplr(1:T)];
%         y2=[csf(i).Emax_sold(n,1:T),fliplr(csf(i).Emin_sold(n,1:T))];
        y2=[csf(i).Emax_sold(n,ta:tl),fliplr(csf(i).Emin_sold(n,ta:tl))];
        Sold(a,n)=polyarea(x,y2);
    end
    beta_pu=Snew./Sold;

    ax=size(beta_pu);
    for il=1:ax(1)
        for t=1:ax(2)
            if isnan(beta_pu(il,t))
                beta_pu(il,t)=0;
            end
        end
    end

    sn(i)=sum(Snew);
    so(i)=sum(Sold);

    bb(i)=sum(beta_pu)/numk;
end

betap=sum(bb)/length(bb);
be1=sn./so;
be=sum(sn)/sum(so);

%% 整体
% a=0;b=0;
% 
% for i=19:28
%     a=a+1;
%     numk=length(csf(i).Beta);
%     b=numk+b;
%     for n=1:numk
%         T=192;
%         ta=csf(i).classt(1,1);
%         tl=csf(i).classt(1,2);
% 
%         x=[1:T,fliplr(1:T)];
%         y=[csf(i).Emax_snew(n,1:T),fliplr(csf(i).Emin_snew(n,1:T))];
%         Snew(a,n)=polyarea(x,y);
% 
%         x=[ta:tl,fliplr(ta:tl)];
%         y=[csf(i).Emax_sold(n,ta:tl),fliplr(csf(i).Emin_sold(n,ta:tl))];
%         Sold(a,n)=polyarea(x,y);
%     end
% end
% 
% beta_pu=Snew./Sold;
% 
% ax=size(beta_pu);
% for i=1:ax(1)
%     for t=1:ax(2)
%         if isnan(beta_pu(i,t))
%             beta_pu(i,t)=0;
%         end
%     end
% end
% 
% bb=sum(sum(beta_pu))/b;






