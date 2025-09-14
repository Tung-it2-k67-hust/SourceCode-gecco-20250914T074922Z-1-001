clc,clear
addpath(genpath(pwd))

diary("OTP3.txt");
fprintf("SUM ---------------------------------------------------------------------\n");
POP_SIZE = 600;
GENERATION = 600;
MAX_FEs = POP_SIZE * GENERATION;
M = 34;
K = 20;

D = 20;
dim = K*(M+1);

% for DE
P_BEST = 0.11;
MEM_SIZE = 6;  
ARC_RATE = 2.6;

UB = 1;
GA = zeros(UB,3);
DE = zeros(UB,3);
BGA = zeros(UB,3);

rng(1);
AP=unifrnd(-D/2,D/2,M,2);
Ter=unifrnd(-D/2,D/2,K,2);

for IterLarge = 1:UB
    disp(IterLarge);

    obj = @(x)sum(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % DE
    %[best_solu, ~, ~] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, 1);
    % RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    % DE(IterLarge, 2) = sum(RateCF);
    % DE(IterLarge, 1) = min(RateCF);
    
    % Binary GA
    %[best_solu, ~, ~] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    %RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    % BGA(IterLarge, 2) = sum(RateCF);
    % BGA(IterLarge, 1) = min(RateCF);
    %disp(RateCF);
        
    % GA
     [best_solu, ~, ~] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, 1);
     RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    % GA(IterLarge, 2) = sum(RateCF);
    % GA(IterLarge, 1) = min(RateCF);
    disp(RateCF);

    % fprintf('\nSum Throughput Ergodic - SUM:\n');
    % fprintf("    DE = %d, BGA = %d, GA = %d\n", DE(IterLarge, 2), BGA(IterLarge, 2), GA(IterLarge, 2));
    % fprintf('Sum Throughput Ergodic - MIN:\n');
    % fprintf("    DE = %d, BGA = %d, GA = %d\n", DE(IterLarge, 1), BGA(IterLarge, 1), GA(IterLarge, 1));
    fprintf('\n');

end
        
fprintf("MIN ---------------------------------------------------------------------\n");
POP_SIZE = 700;
GENERATION = 900;
MAX_FEs = POP_SIZE * GENERATION;

GA = zeros(UB,3);
DE = zeros(UB,3);
BGA = zeros(UB,3);

for IterLarge = 1:UB
    disp(IterLarge);

    obj = @(x)min(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % Binary GA
    [best_solu, ~, ~] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    % BGA(IterLarge, 2) = K*min(RateCF);
    % BGA(IterLarge, 1) = min(RateCF);
    disp(RateCF);
        
    % DE
    % [best_solu, ~, ~] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    % RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    % DE(IterLarge, 2) = K*min(RateCF);
    % DE(IterLarge, 1) = min(RateCF);
        
    % GA
    % [best_solu, ~, ~] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, 1);
    % RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    % GA(IterLarge, 2) = K*min(RateCF);
    % GA(IterLarge, 1) = min(RateCF);

    % fprintf('\nMin Throughput Ergodic - SUM:\n');
    % fprintf("    DE = %d, BGA = %d, GA = %d\n", DE(IterLarge, 2), BGA(IterLarge, 2), GA(IterLarge, 2));
    % fprintf('Min Throughput Ergodic - MIN:\n');
    % fprintf("    DE = %d, BGA = %d, GA = %d\n", DE(IterLarge, 1), BGA(IterLarge, 1), GA(IterLarge, 1));
    fprintf('\n');

end

fprintf("PROD ---------------------------------------------------------------------\n");
POP_SIZE = 600;
GENERATION = 700;
MAX_FEs = POP_SIZE * GENERATION;

%GA = zeros(UB,3);
%DE = zeros(UB,3);
%BGA = zeros(UB,3);

for IterLarge = 1:UB
 %   disp(IterLarge);

    obj = @(x)prod(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % Binary GA
    [best_solu, ~, ~] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    %BGA(IterLarge, 2) = K*prod(RateCF)^(1/K);
    %BGA(IterLarge, 1) = min(RateCF);
    disp(RateCF);
        
    % DE
    % [best_solu, ~, ~] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    % RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    % DE(IterLarge, 2) = K*prod(RateCF)^(1/K);
    % DE(IterLarge, 1) = min(RateCF);
        
    % GA
    % [best_solu, ~, ~] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, 1);
    % RateCF = Rate_3Comparison(best_solu,AP,Ter,M,K,obj);
    % GA(IterLarge, 2) = K*prod(RateCF)^(1/K);
    % GA(IterLarge, 1) = min(RateCF);

    % fprintf('\nGeometric Throughput Ergodic - SUM:\n');
    % fprintf("    DE = %d, BGA = %d, GA = %d\n", DE(IterLarge, 2), BGA(IterLarge, 2), GA(IterLarge, 2));
    % fprintf('Geometric Throughput Ergodic - MIN:\n');
    % fprintf("    DE = %d, BGA = %d, GA = %d\n", DE(IterLarge, 1), BGA(IterLarge, 1), GA(IterLarge, 1));
    %fprintf('\n');

end

diary off;