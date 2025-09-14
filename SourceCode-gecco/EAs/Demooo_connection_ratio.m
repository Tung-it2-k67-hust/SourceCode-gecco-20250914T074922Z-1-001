clc,clear
addpath(genpath(pwd))

POP_SIZE = 40;
GENERATION = 20;
MAX_FEs = POP_SIZE * GENERATION;
M = 2;
K = 3;
Seeds = 2;

D = 20;
dim = K*(M+1);

% for DE
P_BEST = 0.11;
MEM_SIZE = 6;  
ARC_RATE = 2.6;

Results = zeros(Seeds,4);
GA = zeros(Seeds,3);
DE = zeros(Seeds,3);
BGA = zeros(Seeds,3);

cvg1 = zeros(Seeds,GENERATION);
cvg2 = zeros(Seeds,GENERATION);
cvg3 = zeros(Seeds,GENERATION);

for IterLarge = 1:Seeds
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);
    
    obj = @(x)sum(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    Results(IterLarge,4) = Rate1(AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % Binary GA 2
    [best_solu, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    Results(IterLarge,2) = best;
    BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    % DE 1
    [best_solu, cvg1(IterLarge,:), best] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    Results(IterLarge,1) = best;
    DE(IterLarge,:) = ratio(best_solu,K,M);
        
    % GA 3
    [best_solu, cvg3(IterLarge,:), best] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    Results(IterLarge,3) = best;
    GA(IterLarge,:) = ratio(best_solu,K,M);
    
    [~, index] = max(Results(IterLarge,1:3));
    Results(IterLarge,6) = index;
  
    fprintf("    DE = %d, BGA = %d, GA = %d    \n", sum(Results(:,6) == 1), sum(Results(:,6) == 2), sum(Results(:,6) == 3));
    fprintf('    ------------------------------\n');
end

diary('output.txt');
fprintf("M=%d, K=%d, Total generation = %d, Seeds = %d, POP_SIZE = %d - SUM\n", M, K, GENERATION,Seeds,POP_SIZE);

fprintf("    DE - Satellite only : %f\n", mean(DE(:,1)));
fprintf("    DE - APs only       : %f\n", mean(DE(:,2)));
fprintf("    DE - both           : %f\n\n", mean(DE(:,3)));

fprintf("    BGA - Satellite only: %f\n", mean(BGA(:,1)));
fprintf("    BGA - APs only      : %f\n", mean(BGA(:,2)));
fprintf("    BGA - both          : %f\n\n", mean(BGA(:,3)));

fprintf("    GA - Satellite only : %f\n", mean(GA(:,1)));
fprintf("    GA - APs only       : %f\n", mean(GA(:,2)));
fprintf("    GA - both           : %f\n\n", mean(GA(:,3)));
diary off;

for IterLarge = 1:Seeds
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);
    
    obj = @(x)min(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    Results(IterLarge,4) = Rate1(AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % Binary GA 2
    [best_solu, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    Results(IterLarge,2) = best;
    BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    % DE 1
    [best_solu, cvg1(IterLarge,:), best] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    Results(IterLarge,1) = best;
    DE(IterLarge,:) = ratio(best_solu,K,M);
        
    % GA 3
    [best_solu, cvg3(IterLarge,:), best] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    Results(IterLarge,3) = best;
    GA(IterLarge,:) = ratio(best_solu,K,M);
    
    [~, index] = max(Results(IterLarge,1:3));
    Results(IterLarge,6) = index;
  
    fprintf("    DE = %d, BGA = %d, GA = %d    \n", sum(Results(:,6) == 1), sum(Results(:,6) == 2), sum(Results(:,6) == 3));
    fprintf('    ------------------------------\n');
end

diary('output2.txt');
fprintf("M=%d, K=%d, Total generation = %d, Seeds = %d, POP_SIZE = %d - MIN\n", M, K, GENERATION,Seeds,POP_SIZE);

fprintf("    DE - Satellite only : %f\n", mean(DE(:,1)));
fprintf("    DE - APs only       : %f\n", mean(DE(:,2)));
fprintf("    DE - both           : %f\n\n", mean(DE(:,3)));

fprintf("    BGA - Satellite only: %f\n", mean(BGA(:,1)));
fprintf("    BGA - APs only      : %f\n", mean(BGA(:,2)));
fprintf("    BGA - both          : %f\n\n", mean(BGA(:,3)));

fprintf("    GA - Satellite only : %f\n", mean(GA(:,1)));
fprintf("    GA - APs only       : %f\n", mean(GA(:,2)));
fprintf("    GA - both           : %f\n\n", mean(GA(:,3)));
diary off;