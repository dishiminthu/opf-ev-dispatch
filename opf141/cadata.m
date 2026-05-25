%% 计算合适的到达时间与充电时长
clc
clear all
[datacs]=readtable('E:\tasknew\220616\CS_141.xlsx','sheet',3);
datacs1= table2array(datacs);

num=length(datacs1);%总车辆数

%计算每个分类有多少辆车
cl=datacs1(num,12);
c=1;nc0=0;
for n=1:num
   if datacs1(n,12)==c
       nc0=nc0+1;
       if c==cl
           num_cluster(c)=nc0;
       end
   else
       num_cluster(c)=nc0;
       c=c+1;
       nc0=1;
   end
end

%计算每类的车的具体聚合开始时间 和 聚合时间
n1=1;n2=num_cluster(1);
for n=1:cl
    [ta,tl]=cal_tatl(n1,n2,datacs1);
    Ta(n,:)=ta;
    Tl(n,:)=tl;
    if n==cl
        break
    end
    n1=num_cluster(n)+n1;
    n2=num_cluster(n+1)+n2;
end
%找到可调度潜力大的车辆类别
detaT=Tl-Ta;
k=find(detaT>0);

%形成新的车辆数据
%     i=1;
    ncs=0;Index=[];
% for n=1:num
    for i=1:length(k)
        indexk=find(datacs1(:,12)==k(i));
        cs(i).classev(:,:)=datacs1(indexk,:);
        cs(i).classt(:,1)=Ta(k(i));
        cs(i).classt(:,2)=Tl(k(i));
    end
    
    save('cs_1','cs');
%     if datacs1(n,10)==k(i)
%         ncs=ncs+1;
%         cs(1).classev(ncs,:,i)=datacs1(n,:);
%     else
%         ncs=0;
%         
%     end
    
% end









    