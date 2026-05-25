clc
clear all

aaa=0;
%% 100%
load('resultOPF%.mat');
load('csfinal%.mat');
run('disopf.m');
save('disre%','disresult');

% %% 90%
% load('resultOPF_90%.mat');
% load('csfinal_90%.mat');
% run('disopf.m');
% save('disre_90%2','disresult');
% 
% %% 50%
% load('resultOPF_50%.mat');
% load('csfinal_50%.mat');
% run('disopf.m');
% save('disre_50%2','disresult');
% 
% %% 20%
% load('resultOPF_20%.mat');
% load('csfinal_20%.mat');
% run('disopf.m');
% save('disre_20%2','disresult');
% 
% %% 10%
% load('resultOPF_10%.mat');
% load('csfinal_10%.mat');
% run('disopf.m');
% save('disre_10%2','disresult');
% 
% %% 1%
% load('resultOPF_1%.mat');
% load('csfinal_1%.mat');
% run('disopf.m');
% save('disre_1%2','disresult');

%% DA
load('resultOPFDA1%.mat');
aaa=1;
load('csfinal%.mat');
run('disopf.m');
save('disre_DA1','disresultopf');







