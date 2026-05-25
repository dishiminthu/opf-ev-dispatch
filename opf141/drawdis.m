% 绘制解聚合后的集合

% load('disre_DA.mat');



for i=83:83
    figure
    set(groot,'defaultAxesFontName','Times New Roman');
    set(gca,'FontWeight','bold');
    set(gcf,'Position',[100 100 260 220]);
    set(gca,'Position',[.13 .17 .80 .74]);
    set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
    figure_FontSize=8;
    box off
    grid on

    msize=size(disresultopf(i).Pc_opfdis);
    numk=msize(1,1);
    T=34;
    hold on
    for n=1:numk

        x1=(1:T);
        y1c=disresultopf(i).Pc_opfdis(n,1:T);
        y1d=disresultopf(i).Pd_opfdis(n,1:T);

        plot(x1,y1c,'Color',[0.64,0.08,0.18],'LineWidth',0.65);
        plot(x1,-y1d,'Color',[0.64,0.08,0.18],'LineWidth',0.65);

        load('disre%.mat');
        y2c=disresult(i).Pc_innerdis(n,1:T);
        y2d=disresult(i).Pd_innerdis(n,1:T);

        plot(x1,y2c,'Color',[0.00,0.45,0.74],'LineWidth',0.65);
        plot(x1,-y2d,'Color',[0.00,0.45,0.74],'LineWidth',0.65);

    end

    ylabel('Discharging & charging power(KW)');
    set(gca,'YLim',[-80 80]);
    set(gca,'YTick',[-80,-45,0,45,80]);
    set(gca, 'YTicklabel',{'80','40','0','40','80'});
    if i==18

        %x轴设置
        set(gca,'XLim',[10 18]);
        set(gca,'XTick',[10,12,14,16,18]);
        set(gca, 'XTicklabel',{'10:00','12:00','14:00','16:00','18:00'});
    elseif i==14
%         %y轴设置
%         set(gca,'YLim',[-80 80]);
%         set(gca,'YTick',[-80,-45,0,45,80]);
%         set(gca, 'YTicklabel',{'80','40','0','40','80'});
% 
%         %x轴设置
        xlabel('Time');
        set(gca,'XLim',[24 32]);
        set(gca,'XTick',[24,26,28,30,32]);
        set(gca, 'XTicklabel',{'00:00','02:00','04:00','06:00','08:00'});
    elseif i==53
        %x轴设置
        xlabel('Time');
        set(gca,'XLim',[22 31]);
        set(gca,'XTick',[22,25,28,31]);
        set(gca, 'XTicklabel',{'22:00','01:00','04:00','07:00'});
    elseif i==72
        xlabel('Time');
        set(gca,'XLim',[14 20]);
        set(gca,'XTick',[14,16,18,20]);
        set(gca, 'XTicklabel',{'14:00','16:00','18:00','20:00'});
        ylabel('Discharging & charging power(KW)');
        set(gca,'YLim',[-40 80]);
        set(gca,'YTick',[-40,-20,0,45,80]);
        set(gca, 'YTicklabel',{'40','20','0','40','80'});
    elseif i==83
        xlabel('Time');
        set(gca,'XLim',[8 16]);
        set(gca,'XTick',[8,10,12,14,16]);
        set(gca, 'XTicklabel',{'08:00','10:00','12:00','14:00','16:00'});

    end
    legend('DA','','APA','');
    legend('Color','none','EdgeColor','none','Orientation','horizontal','NumColumns',2);
    legend('Position',[0.204599524187153,0.833286412512218,0.656410256410256,0.075757575757576]);
    hold off
end

%% 绘制总轨迹对比图

for i=83:83
    figure
    hold on
    set(groot,'defaultAxesFontName','Times New Roman');
    set(gca,'FontWeight','bold');
    set(gcf,'Position',[100 100 260 220]);
    set(gca,'Position',[.13 .17 .80 .74]);
    set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
    figure_FontSize=8;
    box off
    grid on
    %DA
    load('disre_DA1.mat');
    load('resultOPFDA1%.mat');
    msize=size(disresultopf(i).Pc_opfdis);

    x1=(1:T);x2=(1:T);
    y1c=sum(disresultopf(i).Pc_opfdis);
    y1d=sum(disresultopf(i).Pd_opfdis);
    y1c_opf=Pcall_opf(i,(1:T));y1d_opf=Pdall_opf(i,(1:T));

    plot(x1,y1c(1:T),'Color',[0.64,0.08,0.18],'LineWidth',0.7);
    plot(x1,-y1d(1:T),'Color',[0.64,0.08,0.18],'LineWidth',0.7);
    plot(x2,y1c_opf(1:T),'Color',[0.64,0.08,0.18],'LineWidth',1,'LineStyle','--');
    plot(x2,-y1d_opf(1:T),'Color',[0.64,0.08,0.18],'LineWidth',1,'LineStyle','--');
% y1d(1:T)-y1d_opf(1:T) 
% y1c(1:T)-y1c_opf(1:T)
    %IA
    load('disre%.mat');
    load('resultOPF%.mat');
    y2c=sum(disresult(i).Pc_innerdis);
    y2d=sum(disresult(i).Pd_innerdis);
    y2c_opf=Pcall_opf(i,:);y2d_opf=Pdall_opf(i,:);
%     y2c_opf=y2c;y2d_opf=y2d;

    plot(x1,y2c(1:T),'Color',[0.00,0.45,0.74],'LineWidth',0.7);
    plot(x1,-y2d(1:T),'Color',[0.00,0.45,0.74],'LineWidth',0.7);
    plot(x1,y2c_opf(1:T),'Color',[0.00,0.45,0.74],'LineWidth',1,'LineStyle','--');
    plot(x1,-y2d_opf(1:T),'Color',[0.00,0.45,0.74],'LineWidth',1,'LineStyle','--');

%     devc(i,:)=(y1c_opf-y1c)/y1c;
%     devc1=(sum(Pcall_opf(i,:))-sum(disresultopf(i).PCsum))/sum(disresultopf(i).PCsum);
% 
%     devd(i,:)=(y1d_opf-y1d)/y1d;
%     devd2=sum(Pdall_opf(i,:))-sum(sum(disresultopf(i).Pd_opfdis))/sum(sum(disresultopf(i).Pd_opfdis));


end
%y轴设置
xlabel('Time');
ylabel('Discharging & charging power(MW)');
if i==28
    set(gca,'XLim',[10 18]);
    set(gca,'XTick',[10,12,14,16,18]);
    set(gca, 'XTicklabel',{'10:00','12:00','14:00','16:00','18:00'});

    set(gca,'YLim',[-1600 1600]);
    set(gca,'YTick',[-1600,-800,0,800,1600]);
    set(gca, 'YTicklabel',{'1.6','0.8','0','0.8','1.6'});
    legend('Position',[0.336650806238437,0.203740957966764,0.607692307692309,0.135606060606061]);
elseif i==14
    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-1200 2200]);
    set(gca,'YTick',[-1200,-600,0,1100,2200]);
    set(gca, 'YTicklabel',{'1.2','0.6','0','1.1','2.2'});
    %x轴设置

    xlabel('Time');
    set(gca,'XLim',[24 32]);
    set(gca,'XTick',[24,26,28,30,32]);
    set(gca, 'XTicklabel',{'00:00','02:00','04:00','06:00','08:00'});
elseif i==53
    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-500 800]);
    set(gca,'YTick',[-500,-250,0,400,800]);
    set(gca, 'YTicklabel',{'0.5','0.25','0','0.4','0.8'});
    %x轴设置

    xlabel('Time');
    set(gca,'XLim',[22 31]);
    set(gca,'XTick',[22,25,28,31]);
    set(gca, 'XTicklabel',{'22:00','01:00','04:00','07:00'});
elseif i==72
    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-1000 4000]);
    set(gca,'YTick',[-1000,-500,0,2000,4000]);
    set(gca, 'YTicklabel',{'1','0.5','0','2','4'});
    %x轴设置

    xlabel('Time');
    set(gca,'XLim',[14 20]);
    set(gca,'XTick',[14,16,18,20]);
    set(gca, 'XTicklabel',{'14:00','16:00','18:00','20:00'});
elseif i==83
    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-600 1000]);
    set(gca,'YTick',[-600,-300,0,500,1000]);
    set(gca, 'YTicklabel',{'0.6','0.3','0','0.5','1'});
    %x轴设置

    xlabel('Time');
    set(gca,'XLim',[8 16]);
    set(gca,'XTick',[8,10,12,14,16]);
    set(gca, 'XTicklabel',{'08:00','10:00','12:00','14:00','16:00'});

end

legend('DA(#1)','','DA(#2)','','APA(#1)','','APA(#2)');
legend('Color','none','EdgeColor','none','Orientation','horizontal','NumColumns',1);

hold off








