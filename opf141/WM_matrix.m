%形成WM参数
function [W,M]=WM_matrix(detaT1,nch,ndis,pcu,pdu,elow,eup)

%w里参数
E=eye(detaT1);
Ach=E;
Adis=E;
ZERO1=zeros(detaT1,detaT1);

%M参数
Pchup=pcu'*nch(1);
Pdisup=pdu'/ndis(1);
Elow=elow';
Eup=eup';
ZERO2=zeros(detaT1,1);

W=[-E ZERO1
    E ZERO1
    ZERO1 -E
    ZERO1 E
    -Ach Adis
    Ach -Adis];

M=[ZERO2
    Pchup
    ZERO2
    Pdisup
    Elow
    Eup];

end