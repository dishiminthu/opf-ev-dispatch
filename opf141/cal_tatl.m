function [ta,tl]=cal_tatl(n1,n2,datacs)
[nsort1,I1]=sort(datacs(n1:n2,4));
[nsort2,I2]=sort(datacs(n1:n2,5));
ta=nsort1(length(nsort1));
tl=nsort2(1);
end