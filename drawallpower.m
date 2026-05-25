% 画功率图
load('resultOPF_100%.mat');

for i=1:28

    for t=1:length(Pcall_opf)-96
        if Pcall_opf(i,t)==0
            Pcall_opf(i,t)=Pcall_opf(i,t+96);
        end
        if Pdall_opf(i,t)==0
            Pdall_opf(i,t)=Pdall_opf(i,t+96);
        end

    end 
end

c=[0.00,0.45,0.74;0.85,0.33,0.10;0.93,0.69,0.13;0.95,0.73,0.54;0.47,0.67,0.19];
c=[c;0.30,0.75,0.93;0.92,0.48,0.56;0.76,0.70,0.90;0.49,0.52,0.90;0.88,0.87,0.46];

figure
hold on

%     bar(sum(Pcall_opf(:,1:96)),'stacked','EdgeColor','none');
%     bar(-sum(Pdall_opf(:,1:96)),'stacked','EdgeColor','none');
% for i=19:28
%     ll=ll+1;
%     bar(Pcall_opf(i,1:96),'stacked','EdgeColor','none','FaceColor',c(ll,:),'FaceAlpha',0.8);
%     bar(-Pdall_opf(i,1:96),'stacked','EdgeColor','none','FaceColor',c(ll,:),'FaceAlpha',0.8);
% end
a1=9;a2=18;

    bc=bar(1:96,Pcall_opf(a1:a2,1:96),'stacked','EdgeColor','none');
    bd=bar(1:96,-Pdall_opf(a1:a2,1:96),'stacked','EdgeColor','none');
    for i=1:length(a1:a2)
        set(bc(i),'facecolor',c(i,:));
        set(bd(i),'facecolor',c(i,:));
    end
    set(groot,'defaultAxesFontName','Times New Roman');
    set(gca,'FontWeight','bold');
    set(gcf,'Position',[100 100 500 220]);
    set(gca,'Position',[.13 .17 .80 .74]);
    set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
    figure_FontSize=9;
    box on
    grid on
    %y轴设置
    ylabel(['Discharging & Charging ' ...
        'power(MW)']);
    set(gca,'YLim',[-4000 9000]);
    set(gca,'YTick',[-4000,-2000,0,4500,9000]);
    set(gca, 'YTicklabel',{'4','2','0','4.5','9'});

    %x轴设置
    xlabel('Time');
    set(gca,'XLim',[0 96]);
    set(gca,'XTick',[0,24,48,72,96]);
    set(gca, 'XTicklabel',{'00:00','6:00','12:00','18:00','24:00'});
%     legend
hold off






