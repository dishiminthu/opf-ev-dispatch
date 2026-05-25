% 绘制解聚合后的集合

load('disre_DA_15.mat');



for i=15:15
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
    T=124;
    hold on
    for n=1:numk

        x1=(1:T);
        y1c=disresultopf(i).Pc_opfdis(n,1:T);
        y1d=disresultopf(i).Pd_opfdis(n,1:T);

        plot(x1,y1c,'Color',[0.64,0.08,0.18],'LineWidth',0.65);
        plot(x1,-y1d,'Color',[0.64,0.08,0.18],'LineWidth',0.65);

        load('disre_100%2.mat');
        y2c=disresult(i).Pc_innerdis(n,1:T);
        y2d=disresult(i).Pd_innerdis(n,1:T);

        plot(x1,y2c,'Color',[0.00,0.45,0.74],'LineWidth',0.65);
        plot(x1,-y2d,'Color',[0.00,0.45,0.74],'LineWidth',0.65);

    end

    xlabel('Time');
    ylabel('Discharging & charging power(KW)');
    if i==2

        %y轴设置
        set(gca,'YLim',[-80 80]);
        set(gca,'YTick',[-80,-45,0,45,80]);
        set(gca, 'YTicklabel',{'80','40','0','40','80'});

        %x轴设置
        set(gca,'XLim',[32 52]);
        set(gca,'XTick',[36,44,52]);
        set(gca, 'XTicklabel',{'09:00','11:00','13:00'});
    elseif i==15
        %y轴设置
        set(gca,'YLim',[-80 80]);
        set(gca,'YTick',[-80,-45,0,45,80]);
        set(gca, 'YTicklabel',{'80','40','0','40','80'});

        %x轴设置
        xlabel('Time');
        set(gca,'XLim',[92 128]);
        set(gca,'XTick',[92,104,116,128]);
        set(gca, 'XTicklabel',{'23:00','02:00','05:00','08:00'});
    end
    legend('DA','','APA','');
    legend('Color','none','EdgeColor','none','Orientation','horizontal','NumColumns',2);
    legend('Position',[0.204599524187153,0.833286412512218,0.656410256410256,0.075757575757576]);
    hold off
end

%% 绘制总轨迹对比图

for i=15:15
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
    load('disre_DA_15.mat');
    load('resultOPF_DA2.mat');
    msize=size(disresultopf(i).Pc_opfdis);
    T=124;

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
    load('disre_100%2.mat');
    load('resultOPF_100%.mat');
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
if i==2
    set(gca,'XLim',[32 52]);
    set(gca,'XTick',[36,44,52]);
    set(gca, 'XTicklabel',{'09:00','11:00','13:00'});

    set(gca,'YLim',[-1500 1500]);
    set(gca,'YTick',[-1500,-750,0,750,1500]);
    set(gca, 'YTicklabel',{'1.5','0.75','0','0.75','1.5'});
    legend('Position',[0.336650806238437,0.203740957966764,0.607692307692309,0.135606060606061]);
elseif i==15
    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-1400 1400]);
    set(gca,'YTick',[-1400,-700,0,700,1400]);
    set(gca, 'YTicklabel',{'1.4','0.7','0','0.7','1.4'});
    %x轴设置
    xlabel('Time');
    set(gca,'XLim',[92 128]);
    set(gca,'XTick',[92,104,116,128]);
    set(gca, 'XTicklabel',{'23:00','02:00','05:00','08:00'});
end

legend('DA(Disaggregated results)','','DA(Schedule)','','APA(Disaggregated results)','','APA(Schedule)');
legend('Color','none','EdgeColor','none','Orientation','horizontal','NumColumns',1);

hold off








