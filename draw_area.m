%% 绘制图像


%% 单独的切片图
% % 
load('csfinal_100%.mat');
% % i=1;
% % % energy
% % figure (1)
% % hold on
% % %原有域
% % clsize=size(csf(i).Emax_snew);
% % numk=clsize(1,1);
% % T=clsize(1,2);
% % 
% % for i=1
% %     %original region
% %     for n=1:numk
% %         x=[1:T,fliplr(1:T)]';
% %         y=[csf(i).Emax_sold(n,1:T),fliplr(csf(i).Emin_sold(n,1:T))]';
% %         fill(x,y,[1.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.1);
% % 
% %         %new region
% %         y=[csf(i).Emax_snew(n,1:T),fliplr(csf(i).Emin_snew(n,1:T))]';
% %         fill(x,y,[0.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.5);
% %     end
% % end
% % hold off
% % 
% % %power
% % 
% % figure
% % hold on
% % %原有域
% % clsize=size(csf(i).Emax_snew);
% % numk=clsize(1,1);
% % T=clsize(1,2);
% % 
% % for i=1
% %     %original region
% %     for n=1:numk
% %         x=[1:T,fliplr(1:T)]';
% % %         y=[csf(i).Pc_sold(n,1:T),fliplr(-csf(i).Pd_sold(n,1:T))]';
% % %         fill(x,y,[0.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.1);
% % 
% %         %new region
% %         y=[csf(i).Pc_snew(n,1:T),fliplr(-csf(i).Pd_snew(n,1:T))]';
% %         fill(x,y,[0.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.5);
% %     end
% % end
% % hold off

%% 类别的切片图
%二维
Co1=[0.49,0.18,0.56];Co2=[0.93,0.69,0.13];Co3=[0.47,0.67,0.19];
T=192;c1=1;c2=30;
figure
hold on
% ('Color','none')
set(groot,'defaultAxesFontName','Times New Roman');
set(gca,'FontWeight','bold');
set(gcf,'Position',[100 100 260 220]);
set(gca,'Position',[.13 .17 .80 .74]);
set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
figure_FontSize=8;
box on
grid on
        
%y轴设置
        xlabel('Time');
        set(gca,'XLim',[8 108]);
        set(gca,'XTick',[24,48,72,96]);
        set(gca, 'XTicklabel',{'06:00','12:00','18:00','24:00'}); 
        
%z轴设置
        ylabel('Energy (MWh)');
        set(gca,'YLim',[0 28000]);
        set(gca,'YTick',[0,7000,14000,21000,28000]);
        set(gca, 'YTicklabel',{'0','7','14','21','28'}); 
        set(gca, 'FontSize',10);

for i=c1:c2
    clsize=size(csf(i).classevnew);
    t1=csf(i).classt(1,1);t2=csf(i).classt(1,2);
    x=[t1:t2,fliplr(t1:t2)]';
    y=[sum(csf(i).Emax_snew(:,t1:t2)),fliplr(sum(csf(i).Emin_snew(:,t1:t2)))]';
    if i>=1&&i<=10
        fill(x,y,Co1,'EdgeColor',Co1,'LineWidth',0.5,'LineStyle','-');
        alpha(0.2);
    elseif i>=11&&i<=20
        fill(x,y,Co2,'EdgeColor',Co2,'LineWidth',0.5,'LineStyle','-');
        alpha(0.2);
    elseif i>=21&&i<=30
        fill(x,y,Co3,'EdgeColor',Co3,'LineWidth',0.5,'LineStyle','-');
        alpha(0.2);
    end

end
hold off

% T=120;
figure
hold on
% ('Color','none')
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
        set(gca,'XLim',[8 108]);
        set(gca,'XTick',[24,48,72,96]);
        set(gca, 'XTicklabel',{'06:00','12:00','18:00','24:00'}); 
        
%z轴设置
        ylabel('Power (MW)');
        set(gca,'YLim',[-12000 12000]);
        set(gca,'YTick',[-10000,-5000,0,5000,10000]);
        set(gca, 'YTicklabel',{'10','5','0','5','10'}); 
        set(gca, 'FontSize',10);

for i=c1:c2
    clsize=size(csf(i).classevnew);
    x=[1:T,fliplr(1:T)]';
    y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';

    if i>=1&&i<=10
        fill(x,y,Co1,'EdgeColor',Co1,'LineWidth',0.5,'LineStyle','-');
        alpha(0.2);
    elseif i>=11&&i<=20
        fill(x,y,Co2,'EdgeColor',Co2,'LineWidth',0.5,'LineStyle','-');
        alpha(0.2);
    elseif i>=21&&i<=30
        fill(x,y,Co3,'EdgeColor',Co3,'LineWidth',0.5,'LineStyle','-');
        alpha(0.2);
    end

end
hold off




% % %三维
% % T=192;
% % figure
% % hold on
% % % ('Color','none')
% % set(groot,'defaultAxesFontName','Times New Roman');
% % set(gca,'FontWeight','bold','FontAngle','italic');
% % set(gcf,'Position',[100 100 260 220]);
% % set(gca,'Position',[.13 .17 .80 .74]);
% % set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
% % figure_FontSize=8;
% % box on
% % grid on
% % %x轴设置
% %         xlabel('EV Cluster');
% %         set(gca,'XLim',[0 1.1]);
% %         set(gca,'XTick',[0,0.5,1]);
% %         set(gca, 'XTicklabel',{'10','5',''}); 
% %         
% % %y轴设置
% %         ylabel('Time');
% %         set(gca,'YLim',[24 120]);
% %         set(gca,'YTick',[24,48,72,96,120]);
% %         set(gca, 'YTicklabel',{'6:00','12:00','18:00','00:00','6:00'}); 
% %         
% % %z轴设置
% %         zlabel('Energy (MWh)');
% %         set(gca,'ZLim',[0 22000]);
% %         set(gca,'ZTick',[0,5000,10000,15000,20000]);
% %         set(gca, 'ZTicklabel',{'','5','10','15','20'}); 
% % %         set(gca, 'FontSize',10);
% % 
% % il=1;
% % for i=c1:c2
% % 
% %     clsize=size(csf(i).classevnew);
% %     numk=clsize(1,1);
% %     %new region
% %     t1=csf(i).classt(1,1);t2=csf(i).classt(1,2);
% %     xsize=(t2-t1+1)*2;
% %     x=il*0.1*ones(xsize,1);
% %     y=[t1:t2,fliplr(t1:t2)]';
% %     z1=sum(csf(i).Emax_snew);z2=sum(csf(i).Emin_snew);
% %     z=[z1(1,t1:t2),fliplr(z2(1,t1:t2))]';
% % 
% %     fill3(x,y,z,[0.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74]);
% %     alpha(0.2);
% % 
% %     il=il+1;
% % 
% % end
% % hold off
% % 
% % % T=120;
% % figure
% % hold on
% % % ('Color','none')
% % set(groot,'defaultAxesFontName','Times New Roman');
% % set(gca,'FontWeight','bold','FontAngle','italic');
% % set(gcf,'Position',[100 100 260 220]);
% % set(gca,'Position',[.13 .17 .80 .74]);
% % set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
% % figure_FontSize=8;
% % box on
% % grid on
% % %x轴设置
% %         xlabel('EV Cluster');
% %         set(gca,'XLim',[0 1.1]);
% %         set(gca,'XTick',[0,0.5,1]);
% %         set(gca, 'XTicklabel',{'10','5',''}); 
% %         
% % %y轴设置
% %         ylabel('Time');
% %         set(gca,'YLim',[0 120]);
% %         set(gca,'YTick',[24,48,72,96,120]);
% %         set(gca, 'YTicklabel',{'6:00','12:00','18:00','00:00','6:00'}); 
% %         
% % %z轴设置
% %         zlabel('Power (MW)');
% %         set(gca,'ZLim',[-10000 10000]);
% %         set(gca,'ZTick',[-10000,-5000,0,5000,10000]);
% %         set(gca, 'ZTicklabel',{'10','5','0','5','10'}); 
% % %         set(gca, 'FontSize',10);
% % il=1;
% % for i=c1:c2
% %     clsize=size(csf(i).classevnew);
% %     numk=clsize(1,1);
% %     %new region
% %     t1=csf(i).classt(1,1);t2=csf(i).classt(1,2);
% %     xsize=(t2-t1+1)*2;
% %     x=il*0.1*ones(xsize,1);
% %     y=[t1:t2,fliplr(t1:t2)]';
% %     z1=sum(csf(i).Pc_snew);z2=sum(csf(i).Pd_snew);
% %     z=[z1(1,t1:t2),fliplr(-z2(1,t1:t2))]';
% % 
% %     fill3(x,y,z,[0.00,0.45,0.74],'EdgeColor',[0.00,0.45,0.74]);
% %     alpha(0.2);
% % 
% %     il=il+1;
% % 
% % end
% % hold off

% % for i=1:length(csf)
% %     clsize=size(csf(i).classevnew);
% %     numk=clsize(1,1);
% %     for n=1:numk
% %         %new region
% %         ppp=find(csf(i).Emax_snew(n,:)~=0);
% %         xxx=size(ppp);
% %         t1=ppp(1);t2=ppp(xxx(2));
% %         xsize=(t2-t1+1)*2;
% %         x=n*0.1*ones(xsize,1);
% %         y=[t1:t2,fliplr(t1:t2)]';
% %         z=[csf(i).Emax_snew(n,t1:t2),fliplr(csf(i).Emin_snew(n,t1:t2))]';
% % 
% %         fill3(x,y,z,[0.49+i*0.01,0.18,0.56],'MarkerEdgeColor','k','EdgeColor',[0.49,0.18,0.56]);
% %         alpha(0.001);
% % 
% %         %original region
% %         ppp=find(csf(i).Emax_sold(n,:)~=0);
% %         xxx=size(ppp);
% %         t1=ppp(1);t2=ppp(xxx(2));
% %         xsize=(t2-t1+1)*2;
% %         x=n*0.1*ones(xsize,1);
% %         y=[t1:t2,fliplr(t1:t2)]';
% %         z=[csf(i).Emax_sold(n,t1:t2),fliplr(csf(i).Emin_sold(n,t1:t2))]';
% %         %                     e=cs*0.2;
% %         fill3(x,y,z,[0.49+i*0.01,0.18,0.56],'MarkerEdgeColor','k','EdgeColor','none');
% %         alpha(0.1);
% % 
% %     end
% % end






