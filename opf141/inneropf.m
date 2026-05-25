        %% 内接

        %计算偏差

        Vio_rate=1;
        CoVar=zeros(length(Mi),1); % Covariance matrix modeling the uncertain parameters.
        Deviation=0.5; 

        
%         Deviation((Time_horizon*4+1):(Time_horizon*5))=Dev_rate*A_inverse*C;
%         Deviation((Time_horizon*5+1):(Time_horizon*6))=Dev_rate*A_inverse*C;
%         Deviation((Time_horizon*8+1):(Time_horizon*9))=Dev_rate*(h_R/Deta_T)*A_inverse*C;
%         Deviation((Time_horizon*9+1):(Time_horizon*10))=Dev_rate*(h_R/Deta_T)*A_inverse*C;

        for k=4*length(Mi)/6+1:length(Mi)
            CoVar(k,1)=Deviation^2;
        end

        %Define the decision variables
        beta = sdpvar(1,1,'full');
        
        %Define the operational constraints
        Constraints=[];
        Constraints = [Constraints, beta > 0];

        for k=1:size(Mi,1)
            Constraints = [Constraints, -sqrt((1-Vio_rate)/Vio_rate) * sqrt(CoVar(k,1))- Mi(k) + M0(k)*beta <= 0];

        end
%         for k=1:size(W,1)
%             xxx(k,:)= U(k,:) * M0 ;
%         end
        % Define the objective function
%         Objective = 0;
        Objective =  - beta;
        
        % Compute the optimization problem using Cplex
        warning('off','YALMIP:strict');
        ops=sdpsettings('verbose',2,'debug',1,'solver','CPLEX');
        sol=optimize(Constraints,Objective,ops)
        Opt_flag=sol.problem;
        Beta(n)=double(beta);
