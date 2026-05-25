%绘制机会约束 置信区间

for i=15

    %energy
    figure
    hold on
    T=csf(i).classt(1,2);
    % ('Color','none')
    set(groot,'defaultAxesFontName','Times New Roman');
    set(gca,'FontWeight','bold');
    set(gcf,'Position',[100 100 260 220]);
    set(gca,'Position',[.13 .17 .80 .74]);
    set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
    figure_FontSize=8;
    box off
    grid on

    load('csfinal_15%2.mat');

     if i==3
         xl=31;
         run('setxylabel.m');
     elseif i==4
         xl=41;
         run('setxylabel.m');
     elseif i==14
         xl=141;
         run('setxylabel.m');
     elseif i==15
         xl=151;
         run('setxylabel.m');
     end
    
     %% 总体可行域平面图
%      %100%
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[1.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
%      hold off
% 
%      %90%
%      hold on
%      load('csfinal_90%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[1.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
%      hold off
% 
%      %50%
%      hold on
%      load('csfinal_50%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
%      hold off
% 
%      %20%
%      hold on
%      load('csfinal_20%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
%      hold off

     %15%
     hold on
     load('csfinal_15%2.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
%      y=[csf(i).Emax_snew(:,1:T),fliplr(csf(i).Emin_snew(:,1:T))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
     hold off

     %10%
     hold on
     load('csfinal_10%2.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
     hold off

     %15%
     hold on
     load('csfinal_5%2.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
     hold off


     %1%
     hold on
     load('csfinal_1%2.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Emax_snew(:,1:T)),fliplr(sum(csf(i).Emin_snew(:,1:T)))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
     hold off




    %power
    figure
    hold on
    T=192;
    % ('Color','none')
    set(groot,'defaultAxesFontName','Times New Roman');
    set(gca,'FontWeight','bold');
    set(gcf,'Position',[100 100 260 220]);
    set(gca,'Position',[.13 .17 .80 .74]);
    set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
    figure_FontSize=8;
    box off
    grid on

    load("csfinal_15%2.mat");
    ta=csf(i).classt(1,1);
    tl=csf(i).classt(1,2);
    %y轴设置
%     ylabel('Discharging & charging power(MW)');
     if i==3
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
     end

    
     %% 总体可行域平面图
%      %100%
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[1.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
%      hold off
% 
%      %90%
%      hold on
%      load('csfinal_90%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[1.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
%      hold off
% 
%      %50%
%      hold on
%      load('csfinal_50%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
%      hold off

%      %20%
%      hold on
%      load('csfinal_20%.mat');
%      x=[1:T,fliplr(1:T)]';
%      y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
%      fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
%      hold off

     %15%
     hold on
     load('csfinal_15%2.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
     hold off

     %10%
     hold on
     load('csfinal_10%2.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
     hold off

     %5%
     hold on
     load('csfinal_5%2.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
     hold off

     %1%
     hold on
     load('csfinal_1%2.mat');
     x=[1:T,fliplr(1:T)]';
     y=[sum(csf(i).Pc_snew),fliplr(-sum(csf(i).Pd_snew))]';
     fill(x,y,[0.49,0.18,0.56],'EdgeColor',[0.00,0.45,0.74],'LineWidth',0.5,'LineStyle','none');alpha(0.2);
     hold off

end













