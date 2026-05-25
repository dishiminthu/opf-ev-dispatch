xlabel('Time');
if xl==11
    set(gca,'XLim',[76 92]);
    set(gca,'XTick',[76,84,92]);
    set(gca, 'XTicklabel',{'19:00','21:00','23:00'});

    ylabel('Energy(MWh)');
    set(gca,'YLim',[0 3200]);
    set(gca,'YTick',[0,1600,2400,3200]);
    set(gca, 'YTicklabel',{'0','1.6','2.4','3.2'});
elseif xl==12
    set(gca,'XLim',[76 92]);
    set(gca,'XTick',[76,84,92]);
    set(gca, 'XTicklabel',{'19:00','21:00','23:00'});

    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-1500 1500]);
    set(gca,'YTick',[-1500,-750,0,750,1500]);
    set(gca, 'YTicklabel',{'1.5','0.75','0','0.75','1.5'});
end
if xl==21
    set(gca,'XLim',[32 52]);
    set(gca,'XTick',[36,44,52]);
    set(gca, 'XTicklabel',{'09:00','11:00','13:00'});

    ylabel('Energy(MWh)');
    set(gca,'YLim',[0 3200]);
    set(gca,'YTick',[0,1600,2400,3200]);
    set(gca, 'YTicklabel',{'0','1.6','2.4','3.2'});
elseif xl==22
    set(gca,'XLim',[32 52]);
    set(gca,'XTick',[36,44,52]);
    set(gca, 'XTicklabel',{'09:00','11:00','13:00'});

    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-1500 1500]);
    set(gca,'YTick',[-1500,-750,0,750,1500]);
    set(gca, 'YTicklabel',{'1.5','0.75','0','0.75','1.5'});
end
if xl==31

    set(gca,'XLim',[52 56]);
    set(gca,'XTick',[52,54,56]);
    set(gca, 'XTicklabel',{'13:00','13:30','14:00'});

    ylabel('Energy(MWh)');
    set(gca,'YLim',[0 800]);
    set(gca,'YTick',[0,400,800]);
    set(gca, 'YTicklabel',{'0','0.4','0.8'});

elseif xl==32
    %     x轴设置
    xlabel('Time');
    set(gca,'XLim',[52 56]);
    set(gca,'XTick',[52,54,56]);
    set(gca, 'XTicklabel',{'13:00','13:30','14:00'});

    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-800 800]);
    set(gca,'YTick',[-800,-400,0,400,800]);
    set(gca, 'YTicklabel',{'0.8','0.4','0','0.4','0.8'});
%     set(gca,'YColor',[0.49,0.18,0.56]);
end

if xl==41
    xlabel('Time');
    set(gca,'XLim',[88 104]);
    set(gca,'XTick',[88,96,104]);
    set(gca, 'XTicklabel',{'22:00','24:00','02:00'});

    ylabel('Energy(MWh)');
    set(gca,'YLim',[0 20000]);
    set(gca,'YTick',[0,10000,20000]);
    set(gca, 'YTicklabel',{'0','10','20'});

elseif xl==42
    %     x轴设置
    xlabel('Time');
    set(gca,'XLim',[88 104]);
    set(gca,'XTick',[88,96,104]);
    set(gca, 'XTicklabel',{'22:00','24:00','02:00'});

    ylabel('Discharging & charging power(MW)');
%     set(gca,'YLim',[-800 800]);
%     set(gca,'YTick',[-800,400,0,400,800]);
%     set(gca, 'YTicklabel',{'0.8','0.4','0','0.4','0.8'});
%     set(gca,'YColor',[0.49,0.18,0.56]);
end
if xl==151
    xlabel('Time');
    set(gca,'XLim',[92 128]);
    set(gca,'XTick',[92,104,116,128]);
    set(gca, 'XTicklabel',{'23:00','02:00','05:00','08:00'});

    ylabel('Energy(MWh)');
    set(gca,'YLim',[0 2800]);
    set(gca,'YTick',[0,700,1400,2100,2800]);
    set(gca, 'YTicklabel',{'0','0.7','1.4','2.1','2.8'});

elseif xl==152
    %     x轴设置
    xlabel('Time');
    set(gca,'XLim',[92 128]);
    set(gca,'XTick',[92,104,116,128]);
    set(gca, 'XTicklabel',{'23:00','02:00','05:00','08:00'});

    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-1400 1400]);
    set(gca,'YTick',[-1400,-700,0,700,1400]);
    set(gca, 'YTicklabel',{'1.4','0.7','0','0.7','1.4'});
%     set(gca,'YColor',[0.49,0.18,0.56]);
end

if xl==121
    xlabel('Time');
    set(gca,'XLim',[92 108]);
    set(gca,'XTick',[92,96,100,104,108]);
    set(gca, 'XTicklabel',{'23:00','00:00','01:00','02:00','03:00'});

    ylabel('Energy(MWh)');
    set(gca,'YLim',[0 15000]);
    set(gca,'YTick',[0,5000,10000,15000]);
    set(gca, 'YTicklabel',{'0','5','10','15'});

elseif xl==122
    %     x轴设置
    xlabel('Time');
    set(gca,'XLim',[92 108]);
    set(gca,'XTick',[92,96,100,104,108]);
    set(gca, 'XTicklabel',{'23:00','00:00','01:00','02:00','03:00'});

    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-7000 7000]);
    set(gca,'YTick',[-7000,-3500,0,3500,7000]);
    set(gca, 'YTicklabel',{'7','3.5','0','3.5','7'});
%     set(gca,'YColor',[0.49,0.18,0.56]);
end
if xl==131
    xlabel('Time');
    set(gca,'XLim',[52 72]);
    set(gca,'XTick',[56,64,72]);
    set(gca, 'XTicklabel',{'14:00','16:00','18:00'});

    ylabel('Energy(MWh)');
    set(gca,'YLim',[0 9000]);
    set(gca,'YTick',[0,3000,6000,9000]);
    set(gca, 'YTicklabel',{'0','3','6','9'});

elseif xl==132
    %     x轴设置
    xlabel('Time');
    set(gca,'XLim',[52 72]);
    set(gca,'XTick',[56,64,72]);
    set(gca, 'XTicklabel',{'14:00','16:00','18:00'});

    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-4000 4000]);
    set(gca,'YTick',[-4000,-2000,0,2000,4000]);
    set(gca, 'YTicklabel',{'4','2','0','2','4'});
%     set(gca,'YColor',[0.49,0.18,0.56]);
end

if xl==1311
%     xlabel('Time');
    set(gca,'XLim',[60 64]);
    set(gca,'XTick',[60,62,64]);
    set(gca, 'XTicklabel',{'15:00','15:30','16:00'});

%     ylabel('Energy(MWh)');
    set(gca,'YLim',[5000 9000]);
    set(gca,'YTick',[5000,7000,9000]);
    set(gca, 'YTicklabel',{'5','7','9'});

elseif xl==1322
    %     x轴设置
%     xlabel('Time');
    set(gca,'XLim',[60 64]);
    set(gca,'XTick',[60,62,64]);
    set(gca, 'XTicklabel',{'15:00','15:30','16:00'});

%     ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[2000 4000]);
    set(gca,'YTick',[2000,3000,4000]);
    set(gca, 'YTicklabel',{'2','3','4'});
%     set(gca,'YColor',[0.49,0.18,0.56]);
end
if xl==1511
%     xlabel('Time');
    set(gca,'XLim',[100 106]);
    set(gca,'XTick',[100,102,104,106]);
    set(gca, 'XTicklabel',{'01:00','01:30','02:00','02:30'});

%     ylabel('Energy(MWh)');
    set(gca,'YLim',[1600 2800]);
    set(gca,'YTick',[1600,2000,2400,2800]);
    set(gca, 'YTicklabel',{'1.6','2','2.4','2.8'});

elseif xl==1522
    %     x轴设置
%     xlabel('Time');
    set(gca,'XLim',[100 106]);
    set(gca,'XTick',[100,102,104,106]);
    set(gca, 'XTicklabel',{'01:00','01:30','02:00','02:30'});

%     ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[600 1400]);
    set(gca,'YTick',[600,800,1000,1200,1400]);
    set(gca, 'YTicklabel',{'0.6','0.8','1','1.2','1.4'});
%     set(gca,'YColor',[0.49,0.18,0.56]);
end

if xl==251
    xlabel('Time');
    set(gca,'XLim',[8 36]);
    set(gca,'XTick',[8,16,24,32]);
    set(gca, 'XTicklabel',{'02:00','04:00','06:00','08:00'});

    ylabel('Energy(MWh)');
    set(gca,'YLim',[0 1200]);
    set(gca,'YTick',[0,400,800,1200]);
    set(gca, 'YTicklabel',{'0','0.4','0.8','1.2'});

elseif xl==252
    %     x轴设置
    xlabel('Time');
    set(gca,'XLim',[8 36]);
    set(gca,'XTick',[8,16,24,32]);
    set(gca, 'XTicklabel',{'02:00','04:00','06:00','08:00'});

    ylabel('Discharging & charging power(MW)');
    set(gca,'YLim',[-500 500]);
    set(gca,'YTick',[-500,-250,0,250,500]);
    set(gca, 'YTicklabel',{'0.5','0.25','0','0.25','0.5'});
%     set(gca,'YColor',[0.49,0.18,0.56]);
end

% if xl==1
% xlabel('Time');
% set(gca,'XLim',[38 44]);
% set(gca,'XTick',[38,40,42,44]);
% set(gca, 'XTicklabel',{'09:30','10:00','10:30','11:00'});
% 
% ylabel('Energy(MWh)');
% set(gca,'YLim',[0 3200]);
% set(gca,'YTick',[0,800,1600,2400,3200]);
% set(gca, 'YTicklabel',{'','0.8','1.6','2.4','3.2'});
% 
% elseif xl==2
%     ylabel('Discharging & charging power(MW)');
%     set(gca,'YLim',[700 1500]);
%     set(gca,'YTick',[750,1000,1250,1500]);
%     set(gca, 'YTicklabel',{'0.75','1','1.25','1.5'});
% %     set(gca,'YColor',[0.49,0.18,0.56]);
% 
% %     x轴设置
%      xlabel('Time');
%      set(gca,'XLim',[32 52]);
%      set(gca,'XTick',[32,36,40,44,48,52]);
%      set(gca, 'XTicklabel',{'08:00','09:00','10:00','11:00','12:00','13:00'});
% end


