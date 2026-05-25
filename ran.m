function [x]=ran(nr,tdelay)
    r=rand(1,1);
    if r<=nr
        x=tdelay;
    else
        x=0;
    end
end