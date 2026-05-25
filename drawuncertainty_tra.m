%% 总体调度轨迹
    load('csfinal_100%.mat');
    load('resultOPF_100%.mat');
% for t=1:length(price_dis)
%     if isnan(price_dis(t))
%         price_dis(t)=0;
%     end
%     if isnan(price_ch(t))
%         price_ch(t)=0;
%     end
% end


for i=15:15
    %energy
    figure
    hold on
    T=length(G1_Q);
    % ('Color','none')
    set(groot,'defaultAxesFontName','Times New Roman');
    set(gca,'FontWeight','bold');
    set(gcf,'Position',[100 100 260 220]);
    set(gca,'Position',[.13 .17 .80 .74]);
    set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
    figure_FontSize=8;
    box off
    grid on

     %% 总体可行域平面图
%      %100%
%      load('resultOPF_100%.mat');
% %      load('opf_inner%.mat');
%      x=(1:T);
%      y=Eall_opf(i,:);
%      plot(x,y,'Color',[0.49,0.18,0.56],'LineWidth',1);
%      hold on
% 
%      %90%
%      load('resultOPF_90%.mat');
% %      load('opf_inner_90%.mat');
%      x=(1:T);
%      y=Eall_opf(i,:);
%      plot(x,y,'Color',[0.49,0.18,0.56],'LineWidth',1);
% 
%      %50%
% %      load('opf_inner_50%.mat');
%      load('resultOPF_50%.mat');
%      x=(1:T);
%      y=Eall_opf(i,:);
%      plot(x,y,'Color',[0.67,0.34,0.74],'LineWidth',0.8);

%      %20%
% %      load('opf_inner_20%.mat');
%      load('resultOPF_20%.mat');
%      x=(1:T);
%      y=Eall_opf(i,:);
%      plot(x,y,'Color',[0.49,0.18,0.56],'LineWidth',1);

     %15%
%      load('opf_inner_20%.mat');
     load('resultOPF_15%.mat');
     x=(1:T);
     y=Eall_opf(i,:);
     plot(x,y,'Color',[0.49,0.18,0.56],'LineWidth',1.3);

     %10%
%      load('opf_inner_10%.mat');
     load('resultOPF_10%.mat');
     x=(1:T);
     y=Eall_opf(i,:);
     plot(x,y,'Color',[0.67,0.34,0.74],'LineWidth',1);

     %5%
%      load('opf_inner_10%.mat');
     load('resultOPF_5%.mat');
     x=(1:T);
     y=Eall_opf(i,:);
     plot(x,y,'Color',[0.82,0.57,0.88],'LineWidth',0.8);


     %1%
     load('resultOPF_1%.mat');
%      load('opf_inner_1%.mat');
     x=(1:T);
     y=Eall_opf(i,:);
     plot(x,y,'Color',[0.78,0.65,0.81],'LineWidth',0.7);

%      %100%
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[1.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
% 
%      %90%
%      hold on
%      load('csfinal_90%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[1.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.05);
% 
%      %50%
%      hold on
%      load('csfinal_50%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.05);
% 
%      %20%
%      load('csfinal_20%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.05);

     %15%
     load('csfinal_15%.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.08);

     %10%
     load('csfinal_10%.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.08);

     %5%
     load('csfinal_5%.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.08);

     %1%
     load('csfinal_1%.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.08);

     if i==1
         xl=11;
         run('setxylabel.m');
     elseif i==2
         xl=21;
         run('setxylabel.m');
     elseif i==3
         xl=31;
         run('setxylabel.m');
     elseif i==4
         xl=41;
         run('setxylabel.m');
     elseif i==12
         xl=121;
         run('setxylabel.m');
     elseif i==13
         xl=131;
         run('setxylabel.m');
     elseif i==15
         xl=151;
         run('setxylabel.m');
     elseif i==25
         xl=251;
         run('setxylabel.m');
     end
     hold off

    %power
    figure
    % ('Color','none')
    set(groot,'defaultAxesFontName','Times New Roman');
    set(gca,'FontWeight','bold');
    set(gcf,'Position',[100 100 260 220]);
    set(gca,'Position',[.13 .17 .80 .74]);
    set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
    figure_FontSize=8;
    box off
    grid on

%     load("csfinal%.mat");
%     ta=csf(i).classt(1,1);
%     tl=csf(i).classt(1,2);

%     yyaxis left    
     %% 总体可行域平面图
%      %100%
%      load('resultOPF_100%.mat');
% %      load('opf_inner%.mat');
%      x=(1:T);
%      y1=Pcall_opf(i,:);
%      y2=Pdall_opf(i,:);
%      hold on
% %      bar(x,y1,"FaceColor",[0.49,0.18,0.56]);bar(x,-y2,"FaceColor",[0.49,0.18,0.56]);
%      plot(x,y1,'Color',[0.49,0.18,0.56],'LineStyle','-','Marker','none','LineWidth',2);
%      plot(x,-y2,'Color',[0.49,0.18,0.56],'LineStyle','-','Marker','none','LineWidth',2);
% %      plot(price_dis*50/3);
% %      plot(price_ch*50/3);
% 
%      %90%
%      load('resultOPF_90%.mat');
% %      load('opf_inner_90%.mat');
%      x=(1:T);
%      y1=Pcall_opf(i,:);y2=Pdall_opf(i,:);
% %      bar(x,y1,"FaceColor",[0.0,0.18,0.56]);bar(x,-y2,"FaceColor",[0.0,0.18,0.56]);
%      hold on
%      plot(x,y1,'Color',[0.49,0.18,0.56],'LineStyle','-','Marker','none','LineWidth',1.5);
%      plot(x,-y2,'Color',[0.49,0.18,0.56],'LineStyle','-','Marker','none','LineWidth',1.5);
% 
%      %50%
% %      load('opf_inner_50%.mat');
%      load('resultOPF_50%.mat');
%      x=(1:T);
%      y1=Pcall_opf(i,:);y2=Pdall_opf(i,:);
% %      bar(x,y1,"FaceColor",[0.49,0.18,0]);bar(x,-y2,"FaceColor",[0.49,0.18,0]);
%      plot(x,y1,'Color',[0.67,0.34,0.74],'LineStyle','-','Marker','none','LineWidth',1.2);
%      plot(x,-y2,'Color',[0.67,0.34,0.74],'LineStyle','-','Marker','none','LineWidth',1.2);
% 
%      %20%
% %      load('opf_inner_20%.mat');
%      load('resultOPF_20%.mat');
%      x=(1:T);
%      y1=Pcall_opf(i,:);y2=Pdall_opf(i,:);
% %      bar(x,y1,"FaceColor",[0.49,0,0.56]);bar(x,-y2,"FaceColor",[0.49,0,0.56]);
%      plot(x,y1,'Color',[0.78,0.46,0.85],'LineStyle','-','Marker','none','LineWidth',1);
%      plot(x,-y2,'Color',[0.78,0.46,0.85],'LineStyle','-','Marker','none','LineWidth',1);
hold on
     %15%
%      load('opf_inner_10%.mat');
     load('resultOPF_15%.mat');
     x=(1:T);
     y1=Pcall_opf(i,:);y2=Pdall_opf(i,:);
%      bar(x,y1,"FaceColor",[0.9,0.18,0.56]);bar(x,-y2,"FaceColor",[0.9,0.18,0.56]);
     plot(x,y1,'Color',[0.49,0.18,0.56],'LineStyle','-','Marker','none','LineWidth',1.5);
     plot(x,-y2,'Color',[0.49,0.18,0.56],'LineStyle','-','Marker','none','LineWidth',1.5);

     %10%
%      load('opf_inner_10%.mat');
     load('resultOPF_10%.mat');
     x=(1:T);
     y1=Pcall_opf(i,:);y2=Pdall_opf(i,:);
%      bar(x,y1,"FaceColor",[0.9,0.18,0.56]);bar(x,-y2,"FaceColor",[0.9,0.18,0.56]);
     plot(x,y1,'Color',[0.82,0.57,0.88],'LineStyle','-','Marker','none','LineWidth',1.2);
     plot(x,-y2,'Color',[0.82,0.57,0.88],'LineStyle','-','Marker','none','LineWidth',1.2);

     %5%
%      load('opf_inner_10%.mat');
     load('resultOPF_5%.mat');
     x=(1:T);
     y1=Pcall_opf(i,:);y2=Pdall_opf(i,:);
%      bar(x,y1,"FaceColor",[0.9,0.18,0.56]);bar(x,-y2,"FaceColor",[0.9,0.18,0.56]);
     plot(x,y1,'Color',[0.67,0.34,0.74],'LineStyle','-','Marker','none','LineWidth',1);
     plot(x,-y2,'Color',[0.67,0.34,0.74],'LineStyle','-','Marker','none','LineWidth',1);

     %1%
%      load('opf_inner_1%.mat');
     load('resultOPF_1%.mat');
     x=(1:T);
     y1=Pcall_opf(i,:);y2=Pdall_opf(i,:);
%      bar(x,y1,"FaceColor",[0.49,0.8,0.56]);bar(x,-y2,"FaceColor",[0.49,0.8,0.56]);
     plot(x,y1,'Color',[0.78,0.65,0.81],'LineStyle','-','Marker','none','LineWidth',0.8);
     plot(x,-y2,'Color',[0.78,0.65,0.81],'LineStyle','-','Marker','none','LineWidth',0.8);

     
     
%      %100%
%      tt=192;
%      load('csfinal_100%.mat');
%      x=[1:tt,fliplr(1:tt)]';
%      y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[1.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none','Marker','none');alpha(0.2);
% 
% %      90%
%      load('csfinal_90%.mat');
%      x=[1:tt,fliplr(1:tt)]';
%      y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[1.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none','Marker','none');alpha(0.05);
% 
% %      50%
%      load('csfinal_50%.mat');
%      x=[1:tt,fliplr(1:tt)]';
%      y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none','Marker','none');alpha(0.05);
% 
% %      20%
%      load('csfinal_20%.mat');
%      x=[1:tt,fliplr(1:tt)]';
%      y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none','Marker','none');alpha(0.05);


%      15%
     load('csfinal_15%.mat');
     x=[1:tt,fliplr(1:tt)]';
     y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none','Marker','none');alpha(0.08);

%      10%
     load('csfinal_10%.mat');
     x=[1:tt,fliplr(1:tt)]';
     y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none','Marker','none');alpha(0.08);

     %      5%
     load('csfinal_5%.mat');
     x=[1:tt,fliplr(1:tt)]';
     y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none','Marker','none');alpha(0.08);

%      1%
     load('csfinal_1%.mat');
     x=[1:tt,fliplr(1:tt)]';
     y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none','Marker','none');alpha(0.08);
%      hold off
     if i==1
         xl=12;
         run('setxylabel.m');
     elseif i==2
         xl=22;
         run('setxylabel.m');
     elseif i==3
         xl=32;
         run('setxylabel.m');
     elseif i==4
         xl=42;
         run('setxylabel.m');
     elseif i==14
         xl=142;
         run('setxylabel.m');
     elseif i==15
         xl=152;
         run('setxylabel.m');
     elseif i==27
         xl=272;
         run('setxylabel.m');
     end

     hold off

%      yyaxis right
% %      %y轴设置
%      ylabel('Price($)');
%      load('resultOPF_100%.mat');
%      hold on
%      x=(1:T);
%      run('sys_33.m');
% %      plot(x,Eprice(1:T),'LineStyle','--','LineWidth',2,'Color',[0.64,0.08,0.18]);
%      plot(x,price_ch,'LineStyle','--','LineWidth',2,'Color',[0.64,0.08,0.18]);
%      set(gca,'YLim',[40,60]);
%      set(gca,'YTick',[40,50,60]);
%      set(gca, 'YTicklabel',{'40','50','60'});
%      set(gca,'YColor',[0.64,0.08,0.18]);
    


end
% figure
% xlabel('Time');
% set(gca,'XLim',[0 106]);
% set(gca,'XTick',[0,24,48,72,96]);
% set(gca, 'XTicklabel',{'00:00','06:00','12:00','18:00','24:00'});
% hold on
% plot(price_dis);
% plot(price_ch);
% hold off
%      y1=sum(Pcall_opf);y2=sum(Pdall_opf);
% %      bar(x,y1,"FaceColor",[0.49,0.18,0.56]);bar(x,-y2,"FaceColor",[0.49,0.18,0.56]);
%      plot(x,y1,'Color',[0.00,0.00,1.00],'LineWidth',1.5);plot(x,-y2,'Color',[0.00,0.00,1.00],'LineWidth',1.5);
%      y=y1-y2;
%      plot(x,y,'Color',[0.00,1,1.00],'LineWidth',1.5);
     

%      figure
%      hold on
%      for i=1:31
%          x1=x*i;
%          y1=Pcall_opf(i,:);
%          ribbon(x1,y1);
% 
%      end
%      hold off
