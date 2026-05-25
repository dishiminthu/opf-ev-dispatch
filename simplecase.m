%simple case
clc
clear all
load('simple_case.mat');
% cs.classt=[2,9];
% cs.classev=1;
% save('simple_case','cs');
i=1;

%% 生成原可行域
[Ea_single,El_single,El_single_low,Emax_single,Emin_single,Pc_single,Pd_single]=cal_dispatcharea(cs,1);

%直接优化
[objective_d,pc_d,pd_d,E_d,opf_yd,opf_sd]=opf(cs,Ea_single,El_single,Emax_single,Emin_single,Pc_single,Pd_single);

%直接聚合优化
[objective,pc_opf,pd_opf,E_opf,opf_yalmiptime,opf_solvertime]=diropf(Ea_single,El_single,Emax_single,Emin_single,Pc_single,Pd_single);

% 解聚合
[disresult]=disreopf(cs,Ea_single,El_single,Emax_single,Emin_single,Pc_single,Pd_single,pc_opf,pd_opf);

%% 内接可行域
clsize=size(cs(i).classev);
numk=clsize(1,1);

%找Basic set0
Eall_0=sum(cs(i).classev(:,8))/numk;
Pall_0=sum(cs(i).classev(:,9))/numk;
soc_0=sum(cs(i).classev(:,7))/numk;
ta_0=cs(i).classt(1,1);
tl_0=cs(i).classt(1,2);
nch_0=sum(cs(i).classev(:,10))/numk;
ndis_0=sum(cs(i).classev(:,11))/numk;

if Eall_0*soc_0+Pall_0*nch_0*(tl_0-ta_0)/4<Eall_0*0.95
    soc_0=(Eall_0*0.95-Pall_0*nch_0*(tl_0-ta_0)/4)/Eall_0;
end
[Ea_0,El_0,Emax_0,Emin_0,Pc_0,Pd_0]=findset0(Eall_0,Pall_0,soc_0,ta_0,tl_0,nch_0,ndis_0);

%构造M矩阵
% set0
detaT0=tl_0-ta_0+1;

detaEmin0=Ea_0(1,ta_0)*ones(1,detaT0)-Emin_0(1,ta_0:tl_0);
detaEmax0=-Ea_0(1,ta_0)*ones(1,detaT0)+Emax_0(1,ta_0:tl_0);
%     detaEmin0=Emax_0(1,ta_0:tl_0)-Emin_0(1,ta_0:tl_0);
%     detaEmax0=Emax_0(1,ta_0:tl_0)-Emin_0(1,ta_0:tl_0);
nch0=nch_0*ones(1,detaT0);ndis0=ndis_0*ones(1,detaT0);
Pc0=Pc_0(1,ta_0:tl_0);Pd0=Pd_0(1,ta_0:tl_0);
[W0,M0]=WM_matrix(detaT0,nch0,ndis0,Pc0,Pd0,detaEmin0,detaEmax0);

kk=1;

csf(i).classt=cs(i).classt;
csf(i).nch=nch_0;csf(i).ndis=ndis_0;
csf(i).set0(:,1)=Ea_0;csf(i).set0(:,2)=El_0;
csf(i).set0(:,3)=Emax_0;csf(i).set0(:,4)=Emin_0;
csf(i).set0(:,5)=Pc_0;csf(i).set0(:,6)=Pd_0;


for n=1:numk
    Emin_i=Emin_single(n,:);
    Emax_i=Emax_single(n,:);
    Ea_i=Ea_single(n,:);
    El_i=El_single(n,:);
    nch_i=cs(i).classev(n,10);
    ndis_i=cs(i).classev(n,11);
    Pc_i=cs(i).classev(n,9);
    Pd_i=cs(i).classev(n,9);

    %others
    ta_i=cs(i).classev(n,4);tl_i=cs(i).classev(n,5);
    detaEmini=Ea_i(1,ta_i)*ones(1,detaT0)-Emin_i(1,ta_0:tl_0);
    detaEmaxi=-Ea_i(1,ta_i)*ones(1,detaT0)+Emax_i(1,ta_0:tl_0);
    nchi=nch_i*ones(1,detaT0);ndisi=ndis_i*ones(1,detaT0);
    Pci=Pc_i*ones(1,detaT0);Pdi=Pd_i*ones(1,detaT0);
    [Wi,Mi]=WM_matrix(detaT0,nchi,ndisi,Pci,Pdi,detaEmini,detaEmaxi);

    if M0(4*detaT0+1)>Mi(4*detaT0+1)
        continue
    end
    %开始内接

    %% 解析解

    Vio_rate=1;
    CoVar=zeros(length(Mi),1); % Covariance matrix modeling the uncertain parameters.
    Deviation=0.5;b1=0;b2=0;

    nk=length(Mi);nocal=0;
    for k=1:nk
        if M0(k)>0
            if Mi(k)>0
                b1(k)=(sqrt((1-Vio_rate)/Vio_rate) * sqrt(CoVar(k,1))+Mi(k))./M0(k);
            else
                nocal=1;
            end
        else
            if Mi(k)<0
                b2(k)=(sqrt((1-Vio_rate)/Vio_rate) * sqrt(CoVar(k,1))+Mi(k))./M0(k);
            end
        end
    end
    [number1,fig1]=sort(b1);
    nbl1=find(number1>0);

    [number2,fig2]=sort(b2);
    nbl2=number2(length(number2));

    if number1(nbl1(1))<nbl2
        nocal = 1;
    end

    if nocal == 0
        Beta(n)=number1(nbl1(1));
    else
        Beta(n)=0;
    end

    %         run('inneropf.m');

    %筛选数据 把beta=0的剔除

    if Beta(n)~=0

        run('finalarea.m');
        if sum(double(Emax_new))~=0

            csf(i).Beta(kk)=Beta(n);
            csf(i).classevnew(kk,:)=cs(i).classev(n,:);
            csf(i).Emax_sold(kk,:)=Emax_i;
            csf(i).Emin_sold(kk,:)=Emin_i;
            csf(i).Pc_sold(kk,:)=Pc_single(n,:);
            csf(i).Pd_sold(kk,:)=Pd_single(n,:);
            csf(i).Ea_s(kk,:)=Ea_i;


            csf(i).El_s(kk,:)=elf;

            csf(i).Emax_snew(kk,:)=double(Emax_new);
            csf(i).Emin_snew(kk,:)=double(Emin_new);

            csf(i).Pc_snew(kk,:)=Pc_single(n,:);
            csf(i).Pd_snew(kk,:)=Pd_single(n,:);

            csf(i).Pc_snewlow(kk,:)=zeros(1,length(Pc_single(n,:)));
            csf(i).Pd_snewlow(kk,:)=zeros(1,length(Pd_single(n,:)));

            csf(i).Pc_snew(kk,ta_0:tl_0)=csf(i).Beta(kk)*Pc_0(1,ta_0:tl_0);
            csf(i).Pd_snew(kk,ta_0:tl_0)=csf(i).Beta(kk)*Pd_0(1,ta_0:tl_0);

            %非聚合时间内的功率上下限值
            for tout=ta_i:ta_0
                if tout==ta_0
                    break
                end

                p=csf(i).Emin_snew(kk,tout+1)-csf(i).Emin_snew(kk,tout);
                if p>=0
                    csf(i).Pc_snew(kk,tout)=p*4;
                    csf(i).Pc_snewlow(kk,tout)=p*4;
                    csf(i).Pd_snew(kk,tout)=0;
                    csf(i).Pd_snewlow(kk,tout)=0;

                else
                    csf(i).Pc_snew(kk,tout)=0;
                    csf(i).Pc_snewlow(kk,tout)=0;
                    csf(i).Pd_snew(kk,tout)=-p*4;
                    csf(i).Pd_snewlow(kk,tout)=-p*4;
                end
            end
            for tout=tl_0:tl_i
                if tout==tl_i
                    csf(i).Pc_snew(kk,tout)=0;
                    csf(i).Pc_snewlow(kk,tout)=0;
                    csf(i).Pd_snew(kk,tout)=0;
                    csf(i).Pd_snewlow(kk,tout)=0;
                    break
                end
                p=csf(i).Emin_snew(kk,tout+1)-csf(i).Emin_snew(kk,tout);
                if p>=0
                    csf(i).Pc_snew(kk,tout)=p*4;
                    csf(i).Pc_snewlow(kk,tout)=p*4;
                    csf(i).Pd_snew(kk,tout)=0;
                    csf(i).Pd_snewlow(kk,tout)=0;
                else
                    csf(i).Pc_snew(kk,tout)=0;
                    csf(i).Pc_snewlow(kk,tout)=0;
                    csf(i).Pd_snew(kk,tout)=-p*4;
                    csf(i).Pd_snewlow(kk,tout)=-p*4;
                end
            end

            kk=kk+1;
        end
    end
end

%内接优化
[objective,pc_opf_in,pd_opf_in,E_opf_in,opf_yalmiptime,opf_solvertime]=opff(csf);

%disagg
[disresultopf]=disopff(csf,pc_opf_in,pd_opf_in);

%% 绘图
% % % figure
% % % hold on
% % % %x轴设置
% % % xlabel('Time');
% % % set(gca,'XLim',[0 15]);
% % % set(gca,'XTick',[0,4,8,12]);
% % % set(gca, 'XTicklabel',{'0','1','2','3'});
% % % %原有域
% % % clsize=size(csf(i).Emax_snew);
% % % numk=clsize(1,1);
% % % T=clsize(1,2);
% % % 
% % % for i=1
% % %     %original region
% % %     for n=1:numk
% % %         x=[1:T,fliplr(1:T)]';
% % %         y=[csf(i).Emax_sold(n,1:T),fliplr(csf(i).Emin_sold(n,1:T))]';
% % %         fill(x,y,[1.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.1);
% % % 
% % %         %new region
% % %         y=[csf(i).Emax_snew(n,1:T),fliplr(csf(i).Emin_snew(n,1:T))]';
% % %         fill(x,y,[0.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.5);
% % %     end
% % % end
% % % hold off

% % % %切片图
% % % 
% % % %energy
% % % T=192;
% % % figure
% % % hold on
% % % % ('Color','none')
% % % set(groot,'defaultAxesFontName','Times New Roman');
% % % set(gca,'FontWeight','bold','FontAngle','italic');
% % % set(gcf,'Position',[100 100 260 220]);
% % % set(gca,'Position',[.13 .17 .80 .74]);
% % % set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
% % % figure_FontSize=8;
% % % box on
% % % grid on
% % % %x轴设置
% % % xlabel('EV Number');
% % % set(gca,'XLim',[0 2]);
% % % set(gca,'XTick',[0,1,2]);
% % % set(gca, 'XTicklabel',{'EV1','EV2','Basic'});
% % % 
% % % %y轴设置
% % % ylabel('Time');
% % % set(gca,'YLim',[0 12]);
% % % set(gca,'YTick',[0,4,8,12]);
% % % set(gca, 'YTicklabel',{'8:00','9:00','10:00','11:00'});
% % %         
% % % %z轴设置
% % %         zlabel('Energy (KWh)');
% % % %         set(gca,'ZLim',[0 300]);
% % % %         set(gca,'ZTick',[0,100,200,300]);
% % % %         set(gca, 'ZTicklabel',{'','100','200','300'}); 
% % % %         set(gca, 'FontSize',10);
% % % 
% % % %绘制Basic
% % % t1=2;t2=9;
% % % xsize=(t2-t1+1)*2;
% % % x=2*ones(xsize,1);
% % % y=[t1:t2,fliplr(t1:t2)]';
% % % z=[csf(i).set0(t1:t2,3)',fliplr(csf(i).set0(t1:t2,4)')]';
% % % fill3(x,y,z,[0.85,0.33,0.10],'MarkerEdgeColor','k','EdgeColor',[0.85,0.33,0.10]);
% % % alpha(0.001);
% % % 
% % % for i=1:1
% % %     clsize=size(csf(i).classevnew);
% % %     numk=clsize(1,1);
% % %     for n=1:numk
% % %         %new region
% % %         ppp=find(csf(i).Emax_snew(n,:)~=0);
% % %         xxx=size(ppp);
% % %         t1=2;t2=9;
% % %         xsize=(t2-t1+1)*2;
% % %         x=(n-1)*ones(xsize,1);
% % %         y=[t1:t2,fliplr(t1:t2)]';
% % %         z=[csf(i).Emax_snew(n,t1:t2),fliplr(csf(i).Emin_snew(n,t1:t2))]';
% % % 
% % %         fill3(x,y,z,[0.5,0.18,0.56],'MarkerEdgeColor','k','EdgeColor',[0.85,0.33,0.10]);
% % %         alpha(0.001);
% % % 
% % %         %original region
% % %         ppp=find(csf(i).Emax_sold(n,:)~=0);
% % %         xxx=size(ppp);
% % %         t1=ppp(1);t2=ppp(xxx(2));
% % %         xsize=(t2-t1+1)*2;
% % %         x=(n-1)*ones(xsize,1);
% % %         y=[t1:t2,fliplr(t1:t2)]';
% % %         z=[csf(i).Emax_sold(n,t1:t2),fliplr(csf(i).Emin_sold(n,t1:t2))]';
% % %         %                     e=cs*0.2;
% % %         fill3(x,y,z,[0.5,0.18,0.56],'MarkerEdgeColor','k','EdgeColor','none');
% % %         alpha(0.2);
% % % 
% % %     end
% % % end
% % % %power切片
% % % T=192;
% % % figure
% % % hold on
% % % % ('Color','none')
% % % set(groot,'defaultAxesFontName','Times New Roman');
% % % set(gca,'FontWeight','bold','FontAngle','italic');
% % % set(gcf,'Position',[100 100 260 220]);
% % % set(gca,'Position',[.13 .17 .80 .74]);
% % % set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
% % % figure_FontSize=8;
% % % box on
% % % grid on
% % % %x轴设置
% % % xlabel('EV Number');
% % % set(gca,'XLim',[0 2]);
% % % set(gca,'XTick',[0,1,2]);
% % % set(gca, 'XTicklabel',{'EV1','EV2','Basic'});
% % % 
% % % %y轴设置
% % % ylabel('Time');
% % % set(gca,'YLim',[0 12]);
% % % set(gca,'YTick',[0,4,8,12]);
% % % set(gca, 'YTicklabel',{'8:00','9:00','10:00','11:00'});
% % %         
% % % %z轴设置
% % %         zlabel('Power (KWh)');
% % % %         set(gca,'ZLim',[0 300]);
% % % %         set(gca,'ZTick',[0,100,200,300]);
% % % %         set(gca, 'ZTicklabel',{'','100','200','300'}); 
% % % %         set(gca, 'FontSize',10);
% % % %绘制Basic
% % % 
% % % t1=2;t2=9;
% % % xsize=(t2-t1+1)*2;
% % % x=2*ones(xsize,1);
% % % y=[t1:t2,fliplr(t1:t2)]';
% % % z=[csf(i).set0(t1:t2,5)',fliplr(-csf(i).set0(t1:t2,6)')]';
% % % fill3(x,y,z,[0.85,0.33,0.10],'MarkerEdgeColor','k','EdgeColor',[0.85,0.33,0.10]);
% % % alpha(0.001);
% % % 
% % % for i=1:1
% % %     clsize=size(csf(i).classevnew);
% % %     numk=clsize(1,1);
% % %     for n=1:numk
% % %         %new region
% % %         ppp=find(csf(i).Emax_snew(n,:)~=0);
% % %         xxx=size(ppp);
% % %         t1=2;t2=8;
% % %         xsize=(t2-t1+1)*2;
% % %         x=(n-1)*ones(xsize,1);
% % %         y=[t1:t2,fliplr(t1:t2)]';
% % %         z=[csf(i).Pc_snew(n,t1:t2),fliplr(-csf(i).Pd_snew(n,t1:t2))]';
% % % 
% % %         fill3(x,y,z,[0.5,0.18,0.56],'MarkerEdgeColor','k','EdgeColor',[0.85,0.33,0.10]);
% % %         alpha(0.2);
% % % 
% % %         %original region
% % %         ppp=find(csf(i).Emax_sold(n,:)~=0);
% % %         xxx=size(ppp);
% % %         t1=ppp(1);t2=ppp(xxx(2))-1;
% % %         xsize=(t2-t1+1)*2;
% % %         x=(n-1)*ones(xsize,1);
% % %         y=[t1:t2,fliplr(t1:t2)]';
% % %         z=[csf(i).Pc_sold(n,t1:t2),fliplr(-csf(i).Pd_sold(n,t1:t2))]';
% % %         %                     e=cs*0.2;
% % %         fill3(x,y,z,[0.5,0.18,0.56],'MarkerEdgeColor','k','EdgeColor','none');
% % %         alpha(0.2);
% % % 
% % %     end
% % % end
% % % 
% % % 
% % % 
% % % %power
% % % 
% % % figure
% % % hold on
% % % %x轴设置
% % % xlabel('Time');
% % % set(gca,'XLim',[0 15]);
% % % set(gca,'XTick',[0,4,8,12]);
% % % set(gca, 'XTicklabel',{'0','1h','2h','3h'});
% % % %原有域
% % % clsize=size(csf(i).Emax_snew);
% % % numk=clsize(1,1);
% % % T=clsize(1,2);
% % % 
% % % for i=1
% % %     %original region
% % %     for n=1:numk
% % %         x=[1:T,fliplr(1:T)]';
% % %         %         y=[csf(i).Pc_sold(n,1:T),fliplr(-csf(i).Pd_sold(n,1:T))]';
% % %         %         fill(x,y,[0.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.1);
% % % 
% % %         %new region
% % %         y=[csf(i).Pc_snew(n,1:T),fliplr(-csf(i).Pd_snew(n,1:T))]';
% % %         fill(x,y,[0.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.5);
% % %     end
% % % end
% % % hold off

%偏差
%直接聚合
y1cd=disresult(1).Pc_opfdis(1,:);y1dd=disresult(1).Pd_opfdis(1,:);
y2cd=disresult(1).Pc_opfdis(2,:);y2dd=disresult(1).Pd_opfdis(1,:);
y12ed=disresult(1).PCsum(1,:);y12dd=disresult(1).PDsum(1,:);
y12eod=pc_opf;y12dopd=pd_opf;
% 内接聚合
y1ci=disresultopf(1).Pc_opfdis(1,:);y1di=disresultopf(1).Pd_opfdis(1,:);
y2ci=disresultopf(1).Pc_opfdis(2,:);y2di=disresultopf(1).Pd_opfdis(1,:);
y12ei=disresultopf(1).PCsum(1,:);y12di=disresultopf(1).PDsum(1,:);
y12eoi=pc_opf_in;y12dopi=pd_opf_in;

dev(1,:)=(y12ed-y12eod)./y12eod;
dev(2,:)=(y12dd-y12dopd)./y12dopd;
%绘制解聚合后轨迹
figure

hold on
set(groot,'defaultAxesFontName','Times New Roman');
set(gca,'FontWeight','bold');
set(gcf,'Position',[100 100 260 220]);
set(gca,'Position',[.13 .17 .80 .74]);
set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
figure_FontSize=8;
box on
grid on
%x轴设置
xlabel('Time');
set(gca,'XLim',[1 10]);
set(gca,'XTick',[1,3,5,7,9]);
set(gca, 'XTicklabel',{'8:00','8:30','9:00','9:30','10:00'});

ylabel('Charging power(KW)');
set(gca,'YLim',[0 150]);
set(gca,'YTick',[0,25,50,75,100,125,150]);
set(gca, 'YTicklabel',{'0','25','50','75','100','125','150'});

x=(1:192);
%直接聚合轨迹
% y1c=disresult(1).Pc_opfdis(1,:);
% y2c=disresult(1).Pc_opfdis(2,:);
yc_dr=disresult(1).PCsum(1,:);
yc_do=pc_opf;
% plot(x,y1c,'Color',[0.49,0.18,0.56],'linewidth',0.5);plot(x,y2c,'Color',[0.49,0.18,0.56],'linewidth',0.5);
% plot(x,-y1d,'Color',[0.49,0.18,0.56],'linewidth',0.5);plot(x,-y2d,'Color',[0.49,0.18,0.56],'linewidth',0.5);
% bar(x,yc_dr,0.7);
% bar(x,yc_do,0.25);
% 内接聚合轨迹
% y1c=disresultopf(1).Pc_opfdis(1,:);
% y2c=disresultopf(1).Pc_opfdis(2,:);
yc_ir=disresultopf(1).PCsum(1,:);
yc_io=pc_opf_in;

x1=[x,fliplr(x)]';
y=[yc_do,fliplr(yc_dr)]';
fill(x1,y,[0.49,0.18,0.56],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
plot(x,yc_do,'Color',[0.49,0.18,0.56],'LineWidth',1.2);
plot(x,yc_dr,'Color',[0.49,0.18,0.56],'LineStyle','--','LineWidth',1.5);
plot(x,yc_ir,'Color',[0.85,0.33,0.10],'LineWidth',1.2);
plot(x,yc_io,'Color',[0.85,0.33,0.10],'LineWidth',1.5);

% plot(x,y1c,'Color',[0.85,0.33,0.10]);plot(x,y2c,'Color',[0.85,0.33,0.10]);
% plot(x,-y1d,'Color',[0.85,0.33,0.10]);plot(x,-y2d,'Color',[0.85,0.33,0.10]);
% bar(x,yc_do,0.88,'FaceColor',[0.49,0.18,0.56],'FaceAlpha',0.3);
% bar(x,yc_dr,0.6,'Facecolor',[0.49,0.18,0.56],'FaceAlpha',0.7);
% bar(x,yc_ir,0.35,'FaceColor',[0.97,0.81,0.74]);
% bar(x,yc_io,0.15,'FaceColor',[0.76,0.33,0.19]);
%非聚合直接参与
% y1c=pc_d(1,:);y1d=pd_d(1,:);
% y2c=pc_d(2,:);y2d=pd_d(2,:);
% y12c=sum(pc_d);y12d=sum(pd_d);
% plot(x,y1c,'Color',[1.00,0.45,0.4]);plot(x,y2c,'Color',[1.00,0.45,0.4]);
% plot(x,-y1d,'Color',[1.00,0.45,0.4]);plot(x,-y2d,'Color',[1.00,0.45,0.4]);
% plot(x,y12c,'Color',[1.00,0.45,0.4]);plot(x,-y12d,'Color',[1.00,0.45,0.4]);
hold off

%放电
figure
hold on
set(groot,'defaultAxesFontName','Times New Roman');
set(gca,'FontWeight','bold');
set(gcf,'Position',[100 100 260 220]);
set(gca,'Position',[.13 .17 .80 .74]);
set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
figure_FontSize=8;
box on
grid on
%x轴设置
xlabel('Time');
set(gca,'XLim',[1 10]);
set(gca,'XTick',[1,3,5,7,9]);
set(gca, 'XTicklabel',{'8:00','8:30','9:00','9:30','10:00'});

ylabel('Discharging power(KW)');
set(gca,'YLim',[0 150]);
set(gca,'YTick',[0,25,50,75,100,125,150]);
set(gca, 'YTicklabel',{'0','25','50','75','100','125','150'});

x=(1:192);
% y1d=disresult(1).Pd_opfdis(1,:);
% y2d=disresult(1).Pd_opfdis(1,:);
yr_dr=disresult(1).PDsum(1,:);
ys_dr=pd_opf;
% plot(x,y1c,'Color',[0.49,0.18,0.56],'linewidth',0.5);plot(x,y2c,'Color',[0.49,0.18,0.56],'linewidth',0.5);
% plot(x,-y1d,'Color',[0.49,0.18,0.56],'linewidth',0.5);plot(x,-y2d,'Color',[0.49,0.18,0.56],'linewidth',0.5);
% bar(x,-y12d);
% bar(x,-y12dop);
% 内接聚合轨迹
% y1d=disresultopf(1).Pd_opfdis(1,:);
% y2d=disresultopf(1).Pd_opfdis(1,:);
yr_in=disresultopf(1).PDsum(1,:);
ys_in=pd_opf_in;
% plot(x,y1c,'Color',[0.85,0.33,0.10]);plot(x,y2c,'Color',[0.85,0.33,0.10]);
% plot(x,-y1d,'Color',[0.85,0.33,0.10]);plot(x,-y2d,'Color',[0.85,0.33,0.10]);
% y=[ys_in;yr_in;yr_dr;ys_dr];
% bar(x,y);
% bar(x,ys_dr,0.88,'Facecolor',[0.49,0.18,0.56],'FaceAlpha',0.3);
% bar(x,yr_dr,0.7,'FaceColor',[0.49,0.18,0.56],'FaceAlpha',0.7);
% bar(x,ys_in,0.35,'FaceColor',[0.97,0.81,0.74]);
% bar(x,yr_in,0.15,'FaceColor',[0.76,0.33,0.19]);
x1=[x,fliplr(x)]';
y=[ys_dr,fliplr(yr_dr)]';
fill(x1,y,[0.49,0.18,0.56],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
plot(x,ys_dr,'Color',[0.49,0.18,0.56],'LineWidth',1.2);
plot(x,yr_dr,'Color',[0.49,0.18,0.56],'LineStyle','--','LineWidth',1.5);
plot(x,ys_in,'Color',[0.85,0.33,0.10],'LineWidth',1.2);
plot(x,yr_in,'Color',[0.85,0.33,0.10],'LineWidth',1.5);

% bar(x,y12dop);
hold off


% % figure
% % 
% % hold on
% % set(groot,'defaultAxesFontName','Times New Roman');
% % set(gca,'FontWeight','bold','FontAngle','italic');
% % set(gcf,'Position',[100 100 260 220]);
% % set(gca,'Position',[.13 .17 .80 .74]);
% % set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
% % figure_FontSize=8;
% % box on
% % grid on
% % %x轴设置
% % xlabel('Time');
% % set(gca,'XLim',[0 11]);
% % set(gca,'XTick',[1,5,9]);
% % set(gca, 'XTicklabel',{'8:00','9:00','10:00'});
% % x=(1:192);
% % %直接聚合轨迹
% % y12e=sum(disresult(1).E_opfdis);
% % y12eo=E_opf;
% % % plot(x,y1c,'Color',[0.49,0.18,0.56],'linewidth',0.5);plot(x,y2c,'Color',[0.49,0.18,0.56],'linewidth',0.5);
% % % plot(x,-y1d,'Color',[0.49,0.18,0.56],'linewidth',0.5);plot(x,-y2d,'Color',[0.49,0.18,0.56],'linewidth',0.5);
% % plot(x,y12e,'Color',[0.49,0.18,0.56],'linewidth',1.5);
% % plot(x,y12eo,'Color',[0.49,0.18,0.56],'linewidth',1.5,'LineStyle','--');
% % % 内接聚合轨迹
% % y12e=sum(disresultopf(1).E_opfdis);
% % y12eo=E_opf_in;
% % % plot(x,y1c,'Color',[0.85,0.33,0.10]);plot(x,y2c,'Color',[0.85,0.33,0.10]);
% % % plot(x,-y1d,'Color',[0.85,0.33,0.10]);plot(x,-y2d,'Color',[0.85,0.33,0.10]);
% % plot(x,y12e,'Color',[0.85,0.33,0.10],'linewidth',1.5);
% % plot(x,y12eo,'Color',[0.85,0.33,0.10],'linewidth',1.5,'LineStyle','--');
% % %非聚合直接参与
% % % y1c=pc_d(1,:);y1d=pd_d(1,:);
% % % y2c=pc_d(2,:);y2d=pd_d(2,:);
% % % y12c=sum(pc_d);y12d=sum(pd_d);
% % % plot(x,y1c,'Color',[1.00,0.45,0.4]);plot(x,y2c,'Color',[1.00,0.45,0.4]);
% % % plot(x,-y1d,'Color',[1.00,0.45,0.4]);plot(x,-y2d,'Color',[1.00,0.45,0.4]);
% % % plot(x,y12c,'Color',[1.00,0.45,0.4]);plot(x,-y12d,'Color',[1.00,0.45,0.4]);
% % hold off


function [objective,pc_opf,pd_opf,E_opf,opf_yalmiptime,opf_solvertime]=opf(cs,Ea_single,El_single,Emax_single,Emin_single,Pc_single,Pd_single)

Emax_all(:,:)=Emax_single;
Emin_all(:,:)=Emin_single;

Ea(:,:)=Ea_single;
El(:,:)=El_single;

Pcmax_all(:,:)=Pc_single;
Pdmax_all(:,:)=Pd_single;

Pcmin_all(:,:)=Pc_single-Pc_single;
Pdmin_all(:,:)=Pc_single-Pc_single;

Ea_all(:,:)=[Ea(:,2:192),zeros(2,1)];
El_all(:,:)=El(:,1:192);

price=[0.5,0.5,0.5,0.5,1,1,1,0.5,0.5,0.5,99*ones(1,182)];

Msize=size(Pcmax_all);
M1=Msize(1,1);
M2=Msize(1,2);

Pcall_opf=sdpvar(M1,M2,'full');
Pdall_opf=sdpvar(M1,M2,'full');

Eall_opf=sdpvar(M1,M2,'full');

X=intvar(M1,M2,'full');
m=999999999999;

Constraints=[];Objective=0;

for t=1:M2

    for i=1:M1

        %在聚合调度时间内的约束
        ta_i=2;
        tl_i=9;
        nch_i=cs(1).classev(i,10);ndis_i=cs(1).classev(i,11);

        Constraints=[Constraints,Eall_opf(i,t)<=Emax_all(i,t)];
        Constraints=[Constraints,Eall_opf(i,t)>=Emin_all(i,t)];

        Constraints=[Constraints,Pcall_opf(i,t)<=Pcmax_all(i,t)];
        Constraints=[Constraints,Pdall_opf(i,t)<=Pdmax_all(i,t)];
        Constraints=[Constraints,Pcall_opf(i,t)>=Pcmin_all(i,t)];
        Constraints=[Constraints,Pdall_opf(i,t)>=Pdmin_all(i,t)];

        if t==M2
            break
        end

        if t>=ta_i&&t<tl_i
            Constraints=[Constraints,Eall_opf(i,t+1)==Eall_opf(i,t)+Pcall_opf(i,t)*nch_i/4-Pdall_opf(i,t)/4/ndis_i+Ea_all(i,t)-El_all(i,t)];
            Constraints=[Constraints,Pcall_opf(i,t)<=m*X(i,t)];
            Constraints=[Constraints,Pdall_opf(i,t)<=m*(1-X(i,t))];
        end


        Objective=Objective+price(t)*Pcall_opf(i,t)-Pdall_opf(i,t)*price(t);

    end
end

ops=sdpsettings('solver','gurobi');
sol = optimize(Constraints,Objective,ops)
objective=double(Objective);
pc_opf=double(Pcall_opf);
pd_opf=double(Pdall_opf);
E_opf=double(Eall_opf);
opf_yalmiptime=sol.yalmiptime;
opf_solvertime=sol.solvertime;
end


function [objective,pc_opf,pd_opf,E_opf,opf_yalmiptime,opf_solvertime]=diropf(Ea_single,El_single,Emax_single,Emin_single,Pc_single,Pd_single)
for i=1:1
    Emax_all(i,:)=sum(Emax_single);
    Emin_all(i,:)=sum(Emin_single);

    Ea(i,:)=sum(Ea_single);
    El(i,:)=sum(El_single);

    Pcmax_all(i,:)=sum(Pc_single);
    Pdmax_all(i,:)=sum(Pd_single);

    Pcmin_all(i,:)=sum(Pc_single)-sum(Pc_single);
    Pdmin_all(i,:)=sum(Pc_single)-sum(Pc_single);

    Ea_all(i,:)=[Ea(i,2:192),0];
    El_all(i,:)=El(i,1:192);
end
price=[0.5,0.5,0.5,0.5,1,1,1,0.5,0.5,0.5,99*ones(1,182)];

Msize=size(Pcmax_all);
M1=Msize(1,1);
M2=Msize(1,2);

Pcall_opf=sdpvar(M1,M2,'full');
Pdall_opf=sdpvar(M1,M2,'full');

Eall_opf=sdpvar(M1,M2,'full');

X=sdpvar(M1,M2,'full');
m=999999999999;

Constraints=[];Objective=0;

for t=1:M2

    for i=1:M1

        %在聚合调度时间内的约束
        ta_i=2;
        tl_i=9;
        nch_i=0.9250;ndis_i=0.8250;

        Constraints=[Constraints,Eall_opf(i,t)<=Emax_all(i,t)];
        Constraints=[Constraints,Eall_opf(i,t)>=Emin_all(i,t)];

        Constraints=[Constraints,Pcall_opf(i,t)<=Pcmax_all(i,t)];
        Constraints=[Constraints,Pdall_opf(i,t)<=Pdmax_all(i,t)];
        Constraints=[Constraints,Pcall_opf(i,t)>=Pcmin_all(i,t)];
        Constraints=[Constraints,Pdall_opf(i,t)>=Pdmin_all(i,t)];

        if t==M2
            break
        end

        if t>=ta_i&&t<tl_i
            Constraints=[Constraints,Eall_opf(i,t+1)==Eall_opf(i,t)+Pcall_opf(i,t)*nch_i/4-Pdall_opf(i,t)/4/ndis_i+Ea_all(i,t)-El_all(i,t)];
            Constraints=[Constraints,Pcall_opf(i,t)<=m*X(i,t)];
            Constraints=[Constraints,Pdall_opf(i,t)<=m*(1-X(i,t))];
        end


        Objective=Objective+price(t)*Pcall_opf(i,t)-Pdall_opf(i,t)*price(t);

    end
end

ops=sdpsettings('solver','gurobi');
sol = optimize(Constraints,Objective,ops)
objective=double(Objective);
pc_opf=double(Pcall_opf);
pd_opf=double(Pdall_opf);
E_opf=double(Eall_opf);
opf_yalmiptime=sol.yalmiptime;
opf_solvertime=sol.solvertime;
end

function [disresult]=disreopf(cs,Ea_single,El_single,Emax_single,Emin_single,Pc_single,Pd_single,pc_opf,pd_opf)
for i=1:1

    numk=2;
    %     T=clsize(1,2);
    T=192;
    m=9999999999999999;

    cons=[];obj=0;

    %定义决策变量
    Pc_opfdis=sdpvar(numk,T,'full');
    Pd_opfdis=sdpvar(numk,T,'full');
    E_opfdis=sdpvar(numk,T,'full');
    E_ldis=sdpvar(numk,T,'full');
    X=intvar(numk,T,'full');
    pcall=sdpvar(1,T,'full');
    pdall=sdpvar(1,T,'full');

    cons=[cons,pdall(:,:)==sum(Pd_opfdis(:,:))];
    cons=[cons,pcall(:,:)==sum(Pc_opfdis(:,:))];
    cons=[cons,Emin_single(:,1:T)<=E_opfdis(:,1:T)<=Emax_single(:,1:T)];

    %     cons=[cons,Pc_opfdis(:,1:T)==pc_opf(:,1:T)];
    %     cons=[cons,Pd_opfdis(:,1:T)==pd_opf(:,1:T)];

    cons=[cons,0<=Pc_opfdis(:,1:T)<=Pc_single(:,1:T)];
    cons=[cons,0<=Pd_opfdis(:,1:T)<=Pd_single(:,1:T)];

    for t=1:T-1
        for n=1:2

            nch_i=cs(i).classev(n,10);
            ndis_i=cs(i).classev(n,11);
            ta_i=cs(i).classev(n,4);
            tl_i=cs(i).classev(n,5);
            Ea_i=[Ea_single(n,2:T),0];
            if t<T
                cons=[cons,E_opfdis(n,1)==Ea_single(n,1)];
                if t==tl_i
                    cons=[cons,E_ldis(n,tl_i)==E_opfdis(n,tl_i)];
                else
                    cons=[cons,E_ldis(n,t)==0];
                end
                if t>=ta_i&&t<tl_i
                    cons=[cons,E_opfdis(n,t+1)==E_opfdis(n,t)+nch_i*Pc_opfdis(n,t)/4-Pd_opfdis(n,t)/4/ndis_i+Ea_i(1,t)-E_ldis(n,t)];
                    cons=[cons,Pc_opfdis(n,t)<=m*X(n,t)];
                    cons=[cons,Pd_opfdis(n,t)<=m*(1-X(n,t))];
                end
            end
        end
        aa=(pc_opf(i,t)-pcall(1,t))^2+(pd_opf(i,t)-pdall(1,t))^2;
        obj=obj+aa;
    end
    % warning('off','YALMIP:strict');
    options=sdpsettings('solver','gurobi');
    sol = optimize(cons,obj,options)

    disresult(i).objective=double(obj);
    disresult(i).Pc_opfdis=double(Pc_opfdis);
    disresult(i).Pd_opfdis=double(Pd_opfdis);
    disresult(i).PCsum=double(pcall);
    disresult(i).PDsum=double(pdall);
    disresult(i).E_opfdis=double(E_opfdis);

end
end



%opf
function [objective,pc_opf,pd_opf,E_opf,opf_yalmiptime,opf_solvertime]=opff(csf)
for i=1:length(csf)
    Emax_all(i,:)=sum(csf(i).Emax_snew);
    Emin_all(i,:)=sum(csf(i).Emin_snew);

    Ea(i,:)=sum(csf(i).Ea_s);
    El(i,:)=sum(csf(i).El_s);

    Pcmax_all(i,:)=sum(csf(i).Pc_snew);
    Pdmax_all(i,:)=sum(csf(i).Pd_snew);

    Pcmin_all(i,:)=sum(csf(i).Pc_snewlow);
    Pdmin_all(i,:)=sum(csf(i).Pd_snewlow);

    Ea_all(i,:)=[Ea(i,2:192),0];
    El_all(i,:)=El(i,1:192);
end
price=[0.5,0.5,0.5,0.5,1,1,1,0.5,0.5,0.5,99*ones(1,182)];

Msize=size(Pcmax_all);
M1=Msize(1,1);
M2=Msize(1,2);

Pcall_opf=sdpvar(M1,M2,'full');
Pdall_opf=sdpvar(M1,M2,'full');

Eall_opf=sdpvar(M1,M2,'full');

X=sdpvar(M1,M2,'full');
m=999999999999;

Constraints=[];Objective=0;

for t=1:M2

    for i=1:M1

        %在聚合调度时间内的约束
        ta_i=csf(i).classt(1,1);
        tl_i=csf(i).classt(1,2);
        nch_i=csf(i).nch;ndis_i=csf(i).ndis;

        Constraints=[Constraints,Eall_opf(i,t)<=Emax_all(i,t)];
        Constraints=[Constraints,Eall_opf(i,t)>=Emin_all(i,t)];

        Constraints=[Constraints,Pcall_opf(i,t)<=Pcmax_all(i,t)];
        Constraints=[Constraints,Pdall_opf(i,t)<=Pdmax_all(i,t)];
        Constraints=[Constraints,Pcall_opf(i,t)>=Pcmin_all(i,t)];
        Constraints=[Constraints,Pdall_opf(i,t)>=Pdmin_all(i,t)];

        if t==M2
            break
        end

        if t>=ta_i&&t<tl_i
            Constraints=[Constraints,Eall_opf(i,t+1)==Eall_opf(i,t)+Pcall_opf(i,t)*nch_i/4-Pdall_opf(i,t)/4/ndis_i+Ea_all(i,t)-El_all(i,t)];
            Constraints=[Constraints,Pcall_opf(i,t)<=m*X(i,t)];
            Constraints=[Constraints,Pdall_opf(i,t)<=m*(1-X(i,t))];
        else
            Constraints=[Constraints,Eall_opf(i,t+1)==Eall_opf(i,t)+Pcall_opf(i,t)/4-Pdall_opf(i,t)/4+Ea_all(i,t)-El_all(i,t)];
        end


        Objective=Objective+price(t)*Pcall_opf(i,t)-Pdall_opf(i,t)*price(t);

    end
end

ops=sdpsettings('solver','gurobi');
sol = optimize(Constraints,Objective,ops)
objective=double(Objective);
pc_opf=double(Pcall_opf);
pd_opf=double(Pdall_opf);
E_opf=double(Eall_opf);
opf_yalmiptime=sol.yalmiptime;
opf_solvertime=sol.solvertime;
end

function [disresultopf]=disopff(csf,pc_opf,pd_opf)
for i=1:length(csf)

    clsize=size(csf(i).Emax_snew);
    numk=clsize(1,1);
    %     T=clsize(1,2);
    T=192;
    m=9999999999999999;

    ta_0=csf(i).classt(1,1);
    tl_0=csf(i).classt(1,2);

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

    cons=[cons,csf(i).Pc_snewlow(:,1:T)<=Pc_opfdis(:,1:T)<=csf(i).Pc_snew(:,1:T)];
    cons=[cons,csf(i).Pd_snewlow(:,1:T)<=Pd_opfdis(:,1:T)<=csf(i).Pd_snew(:,1:T)];

    for t=1:T-1
        for n=1:1

            nch_i=csf(i).classevnew(n,10);
            ndis_i=csf(i).classevnew(n,11);
            ta_i=csf(i).classevnew(n,4);
            tl_i=csf(i).classevnew(n,5);
            Ea_i=[csf(i).Ea_s(n,2:T),0];
            if t<T
                cons=[cons,E_opfdis(n,1)==csf(i).Ea_s(n,1)];
                if t==tl_i
                    cons=[cons,E_ldis(n,tl_i)==E_opfdis(n,tl_i)];
                else
                    cons=[cons,E_ldis(n,t)==0];
                end
                if t>=ta_0&&t<tl_0
                    cons=[cons,E_opfdis(n,t+1)==E_opfdis(n,t)+nch_i*Pc_opfdis(n,t)/4-Pd_opfdis(n,t)/4/ndis_i+Ea_i(1,t)-E_ldis(n,t)];
                    cons=[cons,Pc_opfdis(n,t)<=m*X(n,t)];
                    cons=[cons,Pd_opfdis(n,t)<=m*(1-X(n,t))];
                else
                    cons=[cons,E_opfdis(n,t+1)==E_opfdis(n,t)+Pc_opfdis(n,t)/4-Pd_opfdis(n,t)/4+Ea_i(1,t)-E_ldis(n,t)];
                end
            end
        end
        aa=(pc_opf(i,t)-pcall(1,t))^2+(pd_opf(i,t)-pdall(1,t))^2;
        obj=obj+aa;
    end
    % warning('off','YALMIP:strict');
    options=sdpsettings('solver','gurobi');
    sol = optimize(cons,obj,options)

    disresultopf(i).objective=double(obj);
    disresultopf(i).Pc_opfdis=double(Pc_opfdis);
    disresultopf(i).Pd_opfdis=double(Pd_opfdis);
    disresultopf(i).PCsum=double(pcall);
    disresultopf(i).PDsum=double(pdall);
    disresultopf(i).E_opfdis=double(E_opfdis);

end
end
