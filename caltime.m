a=0;
for t=1:length(disresultopf)
    a=disresultopf(t).soltime.solvertime+disresultopf(t).soltime.yalmiptime+a;
end
    
