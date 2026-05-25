% 画功率图
% load('resultOPF_100%.mat');
evsize=size(Pcall_opf);
TT=evsize(2)/2;
for i=1:evsize(1)

    for t=1:evsize(2)/2
        if Pcall_opf(i,t)==0
            Pcall_opf(i,t)=Pcall_opf(i,t+evsize(2)/2);
        end
        if Pdall_opf(i,t)==0
            Pdall_opf(i,t)=Pdall_opf(i,t+evsize(2)/2);
        end

    end 
end

c=[0.00,0.45,0.74;0.85,0.33,0.10;0.93,0.69,0.13;0.95,0.73,0.54;0.47,0.67,0.19];
c=[c;0.30,0.75,0.93;0.92,0.48,0.56;0.76,0.70,0.90;0.49,0.52,0.90;0.88,0.87,0.46];

for numcluster=4:4
figure(numcluster)
hold on

%     bar(sum(Pcall_opf(:,1:96)),'stacked','EdgeColor','none');
%     bar(-sum(Pdall_opf(:,1:96)),'stacked','EdgeColor','none');
% for i=19:28
%     ll=ll+1;
%     bar(Pcall_opf(i,1:96),'stacked','EdgeColor','none','FaceColor',c(ll,:),'FaceAlpha',0.8);
%     bar(-Pdall_opf(i,1:96),'stacked','EdgeColor','none','FaceColor',c(ll,:),'FaceAlpha',0.8);
% end
a1=(numcluster-1)*18+1;a2=numcluster*18;

    bc=bar(1:TT,Pcall_opf(a1:a2,1:TT),'stacked','EdgeColor','none');
    bd=bar(1:TT,-Pdall_opf(a1:a2,1:TT),'stacked','EdgeColor','none');
%     for i=1:length(a1:a2)
%         set(bc(i),'facecolor',c(i,:));
%         set(bd(i),'facecolor',c(i,:));
%     end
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
        'power(MW)'],Position=[-0.863999999999997,2385.250670010926,-1]);
if numcluster==1
    set(gca,'YLim',[-2000 8000]);
    set(gca,'YTick',[-2000,-1000,0,2000,4000,6000,8000]);
    set(gca, 'YTicklabel',{'2','1','0','2','4','6','8'});
elseif numcluster==2
    set(gca,'YLim',[-10000 12000]);
    set(gca,'YTick',[-10000,-7500,-5000,-2500,0,3000,6000,9000,12000]);
    set(gca, 'YTicklabel',{'10','7.5','5','2.5','0','3','6','9','12'});
elseif numcluster==3
    set(gca,'YLim',[-3000 8000]);
    set(gca,'YTick',[-3000,-2000,-1000,0,2000,4000,6000,8000]);
    set(gca, 'YTicklabel',{'3','2','1','0','2','4','6','8'});
elseif numcluster==4
    set(gca,'YLim',[-4000 6000]);
    set(gca,'YTick',[-4000,-2000,0,2000,4000,6000]);
    set(gca, 'YTicklabel',{'4','2','0','2','4','6'});
elseif numcluster==5
    set(gca,'YLim',[-4000 8000]);
    set(gca,'YTick',[-4000,-2000,0,2000,4000,6000,8000]);
    set(gca, 'YTicklabel',{'4','2','0','2','4','6','8'});
end
    %x轴设置
    xlabel('Time');
    set(gca,'XLim',[0 TT]);
    set(gca,'XTick',[0,TT/4,TT/2,TT*3/4,TT]);
    set(gca, 'XTicklabel',{'00:00','6:00','12:00','18:00','24:00'});
%     legend
hold off

end




