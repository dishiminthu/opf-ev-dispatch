%绘制电压

% load('resultOPF_100%.mat');
a=size(BusV);
figure
set(groot,'defaultAxesFontName','Times New Roman');
set(gca,'FontWeight','bold');
set(gcf,'Position',[100 100 260 220]);
set(gca,'Position',[.13 .17 .80 .74]);
set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);
figure_FontSize=8;
box off
grid on

hold on
x=ones(a(1),a(2)).*[1:a(1)]';
y=ones(a(1),a(2)).*[1:a(2)];
% z1=[BusV(1:5,:);BusV(20:33,:);BusV(6:19,:)];
z1=BusV;
z2=ones(a(1),a(2))*1.05;
z3=ones(a(1),a(2))*0.95;

mesh(x,y,z1,'FaceColor','flat','EdgeColor',[0.07,0.27,0.40],'LineWidth',0.01);
mesh(x,y,z2,'FaceColor',[0.85,0.33,0.10],'EdgeColor','none','FaceAlpha','0.5');
mesh(x,y,z3,'FaceColor',[0.47,0.67,0.19],'EdgeColor','none','FaceAlpha','0.5');

zlabel('Voltage(pu)');

set(gca,'XLim',[0 a(1)]);

ylabel('Time');
set(gca,'YLim',[0 a(2)]);
set(gca,'YTick',[0,a(2)/4,a(2)/2,a(2)*3/4,a(2)]);
set(gca, 'YTicklabel',{'00:00','6:00','12:00','18:00','24:00'});


hold off

