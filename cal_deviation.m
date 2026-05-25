%% 计算偏差

len=length(Mi)/detaT0;

for nlen=1:len
    switch nlen
        case 2
            CoVar(detaT0*(nlen-1)+1:detaT0*nlen)=5;
        case 4
            CoVar(detaT0*(nlen-1)+1:detaT0*nlen)=5;
        case 5
            CoVar(detaT0*(nlen-1)+1:detaT0*nlen)=5;
        case 6
            CoVar(detaT0*(nlen-1)+1:detaT0*nlen)=5;
    end
end

