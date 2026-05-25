%内接获得新的可行域

clc
clear all
%生成W M
load('cs_1_area');
load('cs_1');

%计算基础集合set0 
for i=1:length(cs)
% for i=1:1
    clsize=size(cs(i).classev);
    numk=clsize(1,1);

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


    %% 构造M矩阵
    % set0
    detaT0=tl_0-ta_0+1;

    detaEmin0=0-Emin_0(1,ta_0:tl_0);
    detaEmax0=-0+Emax_0(1,ta_0:tl_0);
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
        Emin_i=cs_area(i).Emin_single(n,:);
        Emax_i=cs_area(i).Emax_single(n,:);
        Ea_i=cs_area(i).Ea_single(n,:);
%         El_i=cs_area(i).El_single(n,:);
        nch_i=cs(i).classev(n,10);
        ndis_i=cs(i).classev(n,11);
        Pc_i=cs(i).classev(n,9);
        Pd_i=cs(i).classev(n,9);

        %others
        ta_i=cs(i).classev(n,4);tl_i=cs(i).classev(n,5);
        detaEmini=-Emin_i(1,ta_0:tl_0);
        detaEmaxi=Emax_i(1,ta_0:tl_0);
        nchi=nch_i*ones(1,detaT0);ndisi=ndis_i*ones(1,detaT0);
        Pci=Pc_i*ones(1,detaT0);Pdi=Pd_i*ones(1,detaT0);
        [Wi,Mi]=WM_matrix(detaT0,nchi,ndisi,Pci,Pdi,detaEmini,detaEmaxi);

%         if M0(4*detaT0+1)>Mi(4*detaT0+1)
%             continue
%         end
        %开始内接  

        %% 解析解

        Vio_rate=0.01;
        CoVar=zeros(length(Mi),1); % Covariance matrix modeling the uncertain parameters.
        b1=0;b2=0;
        run('cal_deviation.m');
        nk=length(Mi);nocal=0;
        for k=1:nk
            if M0(k)>0
                if Mi(k)>0
                    b1(k)=(sqrt((1-Vio_rate)/Vio_rate) * sqrt(CoVar(k,1))+Mi(k))./M0(k);
                else
                    nocal=0;
                end
            else
                if Mi(k)<0
                    b2(k)=(-sqrt((1-Vio_rate)/Vio_rate) * sqrt(CoVar(k,1))+Mi(k))./M0(k);
                end
            end
        end
        [number1,fig1]=sort(b1);
        nbl1=find(number1>0);

        [number2,fig2]=sort(b2);
        nbl2=number2(length(number2));

        if number1(nbl1(1))<nbl2
            nocal = 0;
        end

        if nocal == 0
            Beta(n)=number1(nbl1(1));
        else
            Beta(n)=0;
        end

        %         run('inneropf.m');

        %筛选数据 把beta=0的剔除

        if Beta(n)~=0

            %             run('opf_individual.m');

            csf(i).Beta(kk)=Beta(n);
            csf(i).classevnew(kk,:)=cs(i).classev(n,:);
            csf(i).Emax_sold(kk,:)=Emax_i;
            csf(i).Emin_sold(kk,:)=Emin_i;
            csf(i).Pc_sold(kk,:)=cs_area(i).Pc_single(n,:);
            csf(i).Pd_sold(kk,:)=cs_area(i).Pd_single(n,:);

            detaEmaxi_new=Beta(n)*detaEmax0;
            detaEmini_new=Beta(n)*detaEmin0;
            csf(i).Emax_snew(kk,:)=zeros(1,192);csf(i).Emin_snew(kk,:)=zeros(1,192);
            csf(i).Emax_snew(kk,ta_0)=csf(i).Emax_sold(kk,ta_i);
            csf(i).Emin_snew(kk,ta_0)=csf(i).Emin_sold(kk,ta_i);
            csf(i).Emax_snew(kk,ta_0:tl_0)=detaEmaxi_new(1,:);
            csf(i).Emin_snew(kk,ta_0:tl_0)=-detaEmini_new(1,:);
%             for ll=1:length(detaEmin0)
%                 if detaEmin0(ll)>=0
%                     csf(i).Emin_snew(kk,ta_0+ll-1)=-detaEmini_new(ll);
%                 else
%                     csf(i).Emin_snew(kk,ta_0+ll-1)=-detaEmini_new(ll);
%                 end
%             end
            
            csf(i).Ea_s(kk,:)=zeros(1,192);
            csf(i).Ea_s(kk,ta_0)=csf(i).Emax_snew(1,ta_0);
            csf(i).Ea_sold(kk,:)=cs_area(i).Ea_single(n,:);
            csf(i).El_sold_up(kk,:)=cs_area(i).El_single_up(n,:);
            csf(i).El_sold_low(kk,:)=cs_area(i).El_single_low(n,:);

            csf(i).Pc_snew(kk,:)=zeros(1,192);
            csf(i).Pd_snew(kk,:)=zeros(1,192);
            csf(i).Pc_snew(kk,ta_0:tl_0)=csf(i).Beta(kk)*Pc_0(1,ta_0:tl_0);
            csf(i).Pd_snew(kk,ta_0:tl_0)=csf(i).Beta(kk)*Pd_0(1,ta_0:tl_0);

            csf(i).Pc_snewlow(kk,:)=zeros(1,length(cs_area(i).Pc_single(n,:)));
            csf(i).Pd_snewlow(kk,:)=zeros(1,length(cs_area(i).Pd_single(n,:)));

            kk=kk+1;
%             csf(i).El_s(kk,:)=elf;

        end
    end

end

% kk=csf;
% save('csfinal','csf');
% save('csfinal_20%','csf');
% save('csfinal_20%','csf');
% save('csfinal_90%','csf');
save('csfinal_1%2','csf');













