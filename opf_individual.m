run('finalarea.m');

%有单独车优化的
if sum(double(Emax_new))~=0

    csf(i).Beta(kk)=Beta(n);
    csf(i).classevnew(kk,:)=cs(i).classev(n,:);
    csf(i).Emax_sold(kk,:)=Emax_i;
    csf(i).Emin_sold(kk,:)=Emin_i;
    csf(i).Pc_sold(kk,:)=cs_area(i).Pc_single(n,:);
    csf(i).Pd_sold(kk,:)=cs_area(i).Pd_single(n,:);
    csf(i).Ea_s(kk,:)=zeros(1,192);
    csf(i).Ea_s(kk,ta_i)=Ea_i(1,ta_i)+(sqrt((1-Vio_rate)/Vio_rate) * sqrt(0.5));

    csf(i).El_s(kk,:)=elf;

    csf(i).Emax_snew(kk,:)=double(Emax_new);
    csf(i).Emin_snew(kk,:)=double(Emin_new);

    csf(i).Pc_snew(kk,:)=cs_area(i).Pc_single(n,:);
    csf(i).Pd_snew(kk,:)=cs_area(i).Pd_single(n,:);

    csf(i).Pc_snewlow(kk,:)=zeros(1,length(cs_area(i).Pc_single(n,:)));
    csf(i).Pd_snewlow(kk,:)=zeros(1,length(cs_area(i).Pd_single(n,:)));

    csf(i).Pc_snew(kk,ta_0:tl_0)=csf(i).Beta(kk)*Pc_0(1,ta_0:tl_0);
    csf(i).Pd_snew(kk,ta_0:tl_0)=csf(i).Beta(kk)*Pd_0(1,ta_0:tl_0);

    %非聚合时间内的功率上下限值
    for tout=ta_i:ta_0
        if tout==ta_0
            break
        end

        p=csf(i).Emin_snew(kk,tout+1)-csf(i).Emin_snew(kk,tout);
        if p>=0
            csf(i).Pc_snew(kk,tout)=p*4;
            csf(i).Pc_snewlow(kk,tout)=p*4;
            csf(i).Pd_snew(kk,tout)=0;
            csf(i).Pd_snewlow(kk,tout)=0;

        else
            csf(i).Pc_snew(kk,tout)=0;
            csf(i).Pc_snewlow(kk,tout)=0;
            csf(i).Pd_snew(kk,tout)=-p*4;
            csf(i).Pd_snewlow(kk,tout)=-p*4;
        end
    end
    for tout=tl_0:tl_i
        if tout==tl_i
            csf(i).Pc_snew(kk,tout)=0;
            csf(i).Pc_snewlow(kk,tout)=0;
            csf(i).Pd_snew(kk,tout)=0;
            csf(i).Pd_snewlow(kk,tout)=0;
            break
        end
        p=csf(i).Emin_snew(kk,tout+1)-csf(i).Emin_snew(kk,tout);
        if p>=0
            csf(i).Pc_snew(kk,tout)=p*4;
            csf(i).Pc_snewlow(kk,tout)=p*4;
            csf(i).Pd_snew(kk,tout)=0;
            csf(i).Pd_snewlow(kk,tout)=0;
        else
            csf(i).Pc_snew(kk,tout)=0;
            csf(i).Pc_snewlow(kk,tout)=0;
            csf(i).Pd_snew(kk,tout)=-p*4;
            csf(i).Pd_snewlow(kk,tout)=-p*4;
        end
    end

    kk=kk+1;
end