clc,clear
addpath(genpath(pwd))

POP_SIZE = 200;
GENERATION = 350;
MAX_FEs = POP_SIZE * GENERATION;
M = 14; %%%% APs
K = 10; %%% users

D = 20;
dim = K*(M+1);

% for DE
P_BEST = 0.11;
MEM_SIZE = 6;  
ARC_RATE = 2.6;

UB = 30;


% FUCTION
Results = zeros(UB,4);
cvg1 = zeros(UB,GENERATION);
cvg2 = zeros(UB,GENERATION);
cvg3 = zeros(UB,GENERATION);

fprintf("prod: \n");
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
    % DE
    [~, cvg1(IterLarge,:), best] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    Results(IterLarge,1) = best;

    % Binary GA
    [~, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
    Results(IterLarge,2) = best;
        
    % GA
    [~, cvg3(IterLarge,:), best] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
    Results(IterLarge,3) = best;
    
    [~, index] = max(Results(IterLarge,1:3));
    Results(IterLarge,4) = index;

    fprintf("    DE = %d, BGA = %d, GA = %d\n", sum(Results(:,4) == 1), sum(Results(:,4) == 2), sum(Results(:,4) == 3));
    fprintf("------------------------------------------------\n");

    if IterLarge == 2||IterLarge == 5 ||IterLarge == 8 ||IterLarge == 10||IterLarge == 13||IterLarge == 17||IterLarge == 20||IterLarge == 25 
        figure;
        x = 1 : GENERATION;
        plot(geomean(cvg1(1:IterLarge,x)), 'Color', 'r', 'LineWidth', 2);
        hold on;
        plot(geomean(cvg2(1:IterLarge,x)), 'Color', 'g', 'LineWidth', 2);
        plot(geomean(cvg3(1:IterLarge,x)), 'Color', 'b', 'LineWidth', 2);
        
        xlabel('Generation');  
        ylabel('Value');
        title(sprintf("Độ hội tụ - PROD: M=%d, K=%d, Total generation = %d, Iterlarge = %d, Pop size = %d", M, K, GENERATION,IterLarge, POP_SIZE));
        legend('DE', 'BGA', 'GA');
        hold off;
    end
end

figure;
x = 1 : GENERATION;
plot(geomean(cvg1(1:UB,x)), 'Color', 'r', 'LineWidth', 2);
hold on;
plot(geomean(cvg2(1:UB,x)), 'Color', 'g', 'LineWidth', 2);
plot(geomean(cvg3(1:UB,x)), 'Color', 'b', 'LineWidth', 2);

xlabel('Generation');  
ylabel('Value');
title(sprintf("Độ hội tụ - MIN: M=%d, K=%d, Total generation = %d, Iterlarge = %d, Pop size = %d", M, K, GENERATION,UB, POP_SIZE));
legend('DE', 'BGA', 'GA');
hold off;