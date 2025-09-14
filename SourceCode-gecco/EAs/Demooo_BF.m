clc,clear
addpath(genpath(pwd))

POP_SIZE = 30;
GENERATION = 200;
MAX_FEs = POP_SIZE * GENERATION;
M = 3;
K = 4;

D = 20;
dim = K*(M+1);

% for DE
P_BEST = 0.11;
MEM_SIZE = 6;  
ARC_RATE = 2.6;

UB = 3;

%%
disp("SUM");
Results = zeros(UB,4);

for IterLarge = 1:UB
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);
    
    obj = @(x)sum(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);

    Results(IterLarge,4) = Rate1(AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    [~, Results(IterLarge,1)] = Bruteforce(dim, obj_func);
    [~, ~, Results(IterLarge,2)] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    [~, ~, Results(IterLarge,3)] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);

end
diary('output.txt');
fprintf("M=%d, K=%d, Total generation = %d, Iterlarge = %d\n", M, K, MAX_FEs/POP_SIZE,UB);
fprintf("    BF       GA         BGA       alpha = 1 - SUM\n ");
disp(Results(:,1:4));

RSMeans = zeros(2, 4);

for col = 1:4
    RSMeans(1,col) = mean(Results(:, col));
end
for col = 1:4
    RSMeans(2,col) = RSMeans(1,col)*100 / RSMeans(1,1) ;
end
disp(RSMeans);
diary off;


%%
disp("PROD");
Results = zeros(UB,4);

for IterLarge = 1:UB
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);
    
    obj = @(x)prod(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);

    Results(IterLarge,4) = Rate1(AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    [~, Results(IterLarge,1)] = Bruteforce(dim, obj_func);
    [~, ~, Results(IterLarge,2)] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    [~, ~, Results(IterLarge,3)] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);

end
diary('output.txt');
fprintf("M=%d, K=%d, Total generation = %d, Iterlarge = %d\n", M, K, MAX_FEs/POP_SIZE,UB);
fprintf("    BF       GA         BGA       alpha = 1 - PROD\n");
disp(Results(:,1:4));

RSMeans = zeros(2, 4);

for col = 1:4
    RSMeans(1,col) = mean(Results(:, col));
end
for col = 1:4
    RSMeans(2,col) = RSMeans(1,col)*100 / RSMeans(1,1) ;
end
disp(RSMeans);
diary off;

%%
disp("MIN");
Results = zeros(UB,4);

for IterLarge = 1:UB
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);
    
    obj = @(x)min(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);

    Results(IterLarge,4) = Rate1(AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    [~, Results(IterLarge,1)] = Bruteforce(dim, obj_func);
    [~, ~, Results(IterLarge,2)] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    [~, ~, Results(IterLarge,3)] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);

end
diary('output.txt');
fprintf("M=%d, K=%d, Total generation = %d, Iterlarge = %d\n", M, K, MAX_FEs/POP_SIZE,UB);
fprintf("    BF       GA         BGA       alpha = 1 - MIN\n");
disp(Results(:,1:4));

RSMeans = zeros(2, 4);

for col = 1:4
    RSMeans(1,col) = mean(Results(:, col));
end
for col = 1:4
    RSMeans(2,col) = RSMeans(1,col)*100 / RSMeans(1,1) ;
end
disp(RSMeans);
diary off;

