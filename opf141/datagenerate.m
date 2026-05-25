clc
clear all

%加载数据
[dataa]=readtable('E:\tasknew\mlpr_order(1)(1)(1).xlsx','sheet',2);
ta= table2cell(dataa);

evnum=20000;%总车辆数
% evnum=length(startTime)-2;
startTime=ta(:,4);
endTime=ta(:,5);
detaTime=ta(:,28);
soc1=ta(:,19);
energy=ta(:,25);
pow=ta(:,26);
nch=ta(:,30);
ndis=ta(:,31);

ka=zeros(evnum,1);
% kl=zeros(evnum,1);
kdeta=zeros(evnum,1);
m=15;
% y1=year(startTime{1,1});m1=month(startTime{1,1});d1=day(startTime{1,1});
% daynum=zeros(148,1);

power=60;
ns=1;
for n=ns:evnum
    daystart=day(startTime{n,1});
    dayend=day(endTime{n,1});
    hourstart=hour(startTime{n,1});
    hourend=hour(endTime{n,1});
    minstart=minute(startTime{n,1});
    minend=minute(endTime{n,1});
    detaday=day(detaTime{n,1});
    detahour=hour(detaTime{n,1});
    detamin=minute(detaTime{n,1});
    monthstart=month(startTime{n,1});
    soc=str2num(char(soc1{n,1}));
    if hourstart==0&&minstart==0
        minstart=1;
    end
    if hourend==0&&minend==0
        minend=1;
    end
    t2=hourend+ceil(minend/m);
    
% x=1;
    
    t1=hourstart+ceil(minstart/m);
    ka(n,1)=monthstart;
    ka(n,2)=daystart;
    ka(n,3)=dayend;
    ka(n,4)=t1;%开始的小时数（X/96)
    
    %     kl(n,t2)=kl(n,t2)+1;   
    if detahour==0&&detamin==0
        detamin=1;
    end
    
    %开始对不同时刻的x进行有概率的延长
    %     tdelay=[6 5 4 4 3 3 2 1 1 ];
%     if ka(n,4)>=0&&ka(n,4)<3
%         nr=0.8;
%         tdelay=5;
%     elseif ka(n,4)>=3&&ka(n,4)<6
%         nr=0.7;
%         tdelay=3;
%     elseif ka(n,4)>=6&&ka(n,4)<9
%         nr=0.6;
%         tdelay=4;
%     elseif ka(n,4)>=9&&ka(n,4)<12
%         nr=0.5;
%         tdelay=3;
%     elseif ka(n,4)>=12&&ka(n,4)<15
%         nr=0.5;
%         tdelay=4;
%     elseif ka(n,4)>=15&&ka(n,4)<18
%         nr=0.2;
%         tdelay=4;
%     elseif ka(n,4)>=18&&ka(n,4)<21
%         nr=0.7;
%         tdelay=4;
%     elseif ka(n,4)>=21&&ka(n,4)<=24
%         nr=0.8;
%         tdelay=6;
%     end
    if ka(n,4)>=0&&ka(n,4)<6
        nr=0.9;
        tdelay=6;
    elseif ka(n,4)>=6&&ka(n,4)<12
        nr=0.6;
        tdelay=4;
    elseif ka(n,4)>=12&&ka(n,4)<18
        nr=0.7;
        tdelay=5;
    elseif ka(n,4)>=18&&ka(n,4)<21
        nr=0.7;
        tdelay=5;
    elseif ka(n,4)>=21&&ka(n,4)<=24
        nr=0.9;
        tdelay=6;
    end

    [x]=ran(nr,tdelay);    
   
    if daystart==dayend
        ka(n,5)=t2+x;
        t3=ka(n,5)-ka(n,4)+1;
    else
        ka(n,5)=24+t2+x;
        t3=ka(n,5)-ka(n,4)+1;
    end

    ka(n,6)=t3;
    ka(n,7)=soc*0.01;
    ka(n,8)=ceil(energy{n,1})+30;
    ka(n,9)=ceil(pow{n,1});


    if ka(n,9)>=0&&ka(n,9)<=42.5
        ka(n,9)=42.5;
    elseif ka(n,9)>42.5&&ka(n,9)<=60 
        ka(n,9)=60;
    else
        ka(n,9)=80;
    end

    ka(n,10)=nch{n,1};
    ka(n,11)=ndis{n,1};


    %对充电时长过短而导致数据会充不进的车辆进行修正

    if ka(n,6)*ka(n,9)*ka(n,10)+ka(n,8)*ka(n,7)<=ka(n,8)*0.9
        ka(n,5)=ka(n,5)+2;
        ka(n,6)=ka(n,6)+2;
    end


end


%% 这里开始 对数据进行分类

nk=evnum;
kkk=[ka(1:nk,4),ka(1:nk,6)];
% clus=100;
% 
% for c=80:clus
%     
%     [idx,C]=kmedoids(kkk,clus);
%     
%     eva_DBI=evalclusters(kkk,idx,'DaviesBouldin');%越小越好
%     eva_SC=evalclusters(kkk,idx,'silhouette');%轮廓系数，越大越好
%     
%     eva(c,1)=eva_DBI.CriterionValues;
%     eva(c,2)=eva_SC.CriterionValues;
% end
% 
% [B1,I1]=sort(eva(:,1));
% [B2,I2]=sort(-eva(:,2));
% es(:,1)=B1;
% es(:,2)=I1;
% es(:,3)=-B2;
% es(:,4)=I2;

% 根据以上计算 站一分30类合适
[idxfinal,Cfinal]=kmeans(kkk,110);
kanew=[ka(1:nk,:),idxfinal];

% tt=192;
% numk=885;
% Hmin=zeros(numk,tt);
% Hmax=zeros(numk,tt);
% Pc=zeros(numk,tt);
% Pd=zeros(numk,tt);
% Haa=zeros(numk,tt);
% Hll=zeros(numk,tt);
% a=0;d1=ka(ns,2);dd=1;
% nch=0.9;
% ndis=0.85;
% for n=ns:evnum
%     
%     if d1~=ka(n,2)
%         dd=dd+1;
%         d1=ka(n,2);
%         a=0;
%     end
% 
%         a=a+1;ta=ka(n,3);tc=ka(n,3);tb=ka(n,3);tl=ka(n,7);
%         for t=1:ka(n,8)
%             ha(a,t)=ka(n,4)*ka(n,5);
%             hmax(a,t)=ka(n,5)*ka(n,4)+60/4*nch*(t-1);
%             H_lc(a,ka(n,8)+1-t)=ka(n,5)-60/4*nch*(t-1);
%             H_ld(a,t)=ka(n,5)*ka(n,4)-60/4/ndis*(t-1);
%             if hmax(a,t)>=ka(n,5)
%                 hmax(a,t)=ka(n,5);
%             end
%             Hmax(a,ta,dd)=hmax(a,t);
%             Pc(a,ta,dd)=15;
%             Pd(a,ta,dd)=15;
%             
%             Haa(a,tb,dd)=ha(a,t);
%             %         H_max(t)=Hmax(k,t)+H_max(t);
%             ta=ta+1;
%             if ta>192
%                 ta=192;
%             end
%         end
%         for t=1:ka(n,8)
%             H=[H_lc(a,t),H_ld(a,t),0];
%             hh=sort(H);
%             Hmin(a,tc,dd)=hh(3);
%             tc=tc+1;
%         end
%         Hll(a,tl,dd)=Hmin(a,tl,dd);
% 
%         
% end
% 
% % ll=Pc(:,:,2);
% % ll2=[o,Pc(:,1:96,dt+1)];
% % hlll=Hmax(:,1:96,2);
% % hll=Hmaxc(:,:,1);
% 
% o=zeros(numk,tt/2);
% for dt=1:dd-1
%    Pcc(:,:,dt)=[Pc(:,:,dt);[o,Pc(:,1:96,dt+1)]]; 
%    Haac(:,:,dt)=[Haa(:,:,dt);[o,Haa(:,1:96,dt+1)]];
%    Hllc(:,:,dt)=[Hll(:,:,dt);[o,Hll(:,1:96,dt+1)]];
%    Hmaxc(:,:,dt)=[Hmax(:,:,dt);[o,Hmax(:,1:96,dt+1)]];
%    Hminc(:,:,dt)=[Hmin(:,:,dt);[o,Hmin(:,1:96,dt+1)]];
% end
% 
% Pcsingle(1).bus=Pcc;
% Pdsingle(1).bus=Pcc;
% Has(1).bus=Haac;
% Hls(1).bus=Hllc;
% Hmaxs(1).bus=Hmaxc;
% Hmins(1).bus=Hminc;
% 
% 
% PC(1).bus=sum(Pcc);
% PD(1).bus=sum(Pcc);
% CSHmax(1).bus=sum(Hmaxc);
% CSHmin(1).bus=sum(Hminc);
% Ha(1).bus=sum(Haac);
% Hl(1).bus=sum(Hllc);

% ee=CSHmax(1).bus(:,:,1);
% xa=[1:192];
% plot(xa,ee);
