clc,clear
addpath(genpath(pwd))

POP_SIZE = 5;
GENERATION = 150;
MAX_FEs = POP_SIZE * GENERATION;
M = 3;
K = 1;

D = 20;
dim = K*(M+1);

% for DE
P_BEST = 0.11;
MEM_SIZE = 6;  
ARC_RATE = 2.6;

UB = 2;

% MIN
Results = zeros(UB,4);
cvg1 = zeros(UB,GENERATION);
cvg2 = zeros(UB,GENERATION);
cvg3 = zeros(UB,GENERATION);

fprintf("MIN: \n");
for IterLarge = 1:UB
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);
    
    obj = @(x)min(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % Binary GA
    [~, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    Results(IterLarge,2) = best;
        
    % DE
    [~, cvg1(IterLarge,:), best] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    Results(IterLarge,1) = best;
        
    % GA
    [~, cvg3(IterLarge,:), best] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    Results(IterLarge,3) = best;
    
    [~, index] = max(Results(IterLarge,1:3));
    Results(IterLarge,4) = index;

    fprintf("    DE = %d, BGA = %d, GA = %d\n", sum(Results(:,4) == 1), sum(Results(:,4) == 2), sum(Results(:,4) == 3));
    fprintf("------------------------------------------------\n");
end
diary('output.txt');
fprintf("MIN: \n");
disp("DE: "); disp(mean(cvg1(1:UB,1:GENERATION)));
disp("BGA: "); disp(mean(cvg2(1:UB,1:GENERATION)));
disp("GA: "); disp(mean(cvg3(1:UB,1:GENERATION)));
diary off;

figure;
x = 1 : GENERATION;
plot(mean(cvg1(1:UB,x)), 'Color', 'r', 'LineWidth', 2);
hold on;
plot(mean(cvg2(1:UB,x)), 'Color', 'g', 'LineWidth', 2);
plot(mean(cvg3(1:UB,x)), 'Color', 'b', 'LineWidth', 2);

xlabel('Generation');
ylabel('Value');
title(sprintf("Độ hội tụ - MIN: M=%d, K=%d, Total generation = %d, Iterlarge = %d, Pop size = %d", M, K, GENERATION,UB, POP_SIZE));
legend('DE', 'BGA', 'GA');
hold off;

% SUM
Results = zeros(UB,4);
cvg1 = zeros(UB,GENERATION);
cvg2 = zeros(UB,GENERATION);
cvg3 = zeros(UB,GENERATION);

fprintf("SUM: \n");
for IterLarge = 1:UB
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);
    
    obj = @(x)sum(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    % Results(IterLarge,5) = Rate1(AP,Ter,M,K,obj);
    % Results(IterLarge,4) = Rate1(AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % Binary GA
    [~, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    Results(IterLarge,2) = best;
        
    % DE
    [~, cvg1(IterLarge,:), best] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    Results(IterLarge,1) = best;
        
    % GA
    [~, cvg3(IterLarge,:), best] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    Results(IterLarge,3) = best;
    
    [~, index] = max(Results(IterLarge,1:3));
    Results(IterLarge,4) = index;

    fprintf("    DE = %d, BGA = %d, GA = %d\n", sum(Results(:,4) == 1), sum(Results(:,4) == 2), sum(Results(:,4) == 3));
    fprintf("------------------------------------------------\n");
end
diary('output.txt');
fprintf("SUM: \n");
disp("DE: "); disp(mean(cvg1(1:UB,1:GENERATION)));
disp("BGA: "); disp(mean(cvg2(1:UB,1:GENERATION)));
disp("GA: "); disp(mean(cvg3(1:UB,1:GENERATION)));
diary off;

figure;
x = 1 : GENERATION;
plot(mean(cvg1(1:UB,x)), 'Color', 'r', 'LineWidth', 2);
hold on;
plot(mean(cvg2(1:UB,x)), 'Color', 'g', 'LineWidth', 2);
plot(mean(cvg3(1:UB,x)), 'Color', 'b', 'LineWidth', 2);

xlabel('Generation');
ylabel('Value');
title(sprintf("Độ hội tụ - SUM: M=%d, K=%d, Total generation = %d, Iterlarge = %d, Pop size = %d", M, K, GENERATION,UB, POP_SIZE));
legend('DE', 'BGA', 'GA');
hold off;

% PROD
Results = zeros(UB,4);
cvg1 = zeros(UB,GENERATION);
cvg2 = zeros(UB,GENERATION);
cvg3 = zeros(UB,GENERATION);

fprintf("PROD: \n");
for IterLarge = 1:UB
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);
    
    obj = @(x)prod(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    % Results(IterLarge,5) = Rate1(AP,Ter,M,K,obj);
    % Results(IterLarge,4) = Rate1(AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % Binary GA
    [~, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    Results(IterLarge,2) = best;
        
    % DE
    [~, cvg1(IterLarge,:), best] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    Results(IterLarge,1) = best;
        
    % GA
    [~, cvg3(IterLarge,:), best] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    Results(IterLarge,3) = best;
    
    [~, index] = max(Results(IterLarge,1:3));
    Results(IterLarge,4) = index;

    fprintf("    DE = %d, BGA = %d, GA = %d\n", sum(Results(:,4) == 1), sum(Results(:,4) == 2), sum(Results(:,4) == 3));
    fprintf("------------------------------------------------\n");
end
diary('output.txt');
fprintf("PROD: \n");
disp("DE: "); disp(mean(cvg1(1:UB,1:GENERATION)));
disp("BGA: "); disp(mean(cvg2(1:UB,1:GENERATION)));
disp("GA: "); disp(mean(cvg3(1:UB,1:GENERATION)));
diary off;

figure;
x = 1 : GENERATION;
plot(mean(cvg1(1:UB,x)), 'Color', 'r', 'LineWidth', 2);
hold on;
plot(mean(cvg2(1:UB,x)), 'Color', 'g', 'LineWidth', 2);
plot(mean(cvg3(1:UB,x)), 'Color', 'b', 'LineWidth', 2);

xlabel('Generation');  
ylabel('Value');
title(sprintf("Độ hội tụ - PROD: M=%d, K=%d, Total generation = %d, Iterlarge = %d, Pop size = %d", M, K, GENERATION,UB, POP_SIZE));
legend('DE', 'BGA', 'GA');
hold off;