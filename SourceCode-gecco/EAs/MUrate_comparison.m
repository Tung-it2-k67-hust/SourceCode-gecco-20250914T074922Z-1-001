clc,clear
addpath(genpath(pwd))

POP_SIZE = 40;
GENERATION = 100;
MAX_FEs = POP_SIZE * GENERATION;
M = 10;
K = 15;

D = 20;
dim = K*(M+1);

% for DE
P_BEST = 0.11;
MEM_SIZE = 6;  
ARC_RATE = 2.6;

UB = 7;
Results = zeros(UB,5);
GA = zeros(UB,3);
DE = zeros(UB,3);
BGA = zeros(UB,3);

cvg1 = zeros(UB,GENERATION);
cvg2 = zeros(UB,GENERATION);
cvg3 = zeros(UB,GENERATION);

for IterLarge = 1:UB
    disp(IterLarge);
    AP=unifrnd(-D/2,D/2,M,2);
    Ter=unifrnd(-D/2,D/2,K,2);

    obj = @(x)prod(x);
    obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
    obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
    
    Results(IterLarge,5) = Rate1(AP,Ter,M,K,obj);
    
    %% call algorithm to maximize the objective function
    % Binary GA
    [best_solu, cvg1(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, 1, 0.02);
    Results(IterLarge,1) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    [best_solu, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, 1, 0.05);
    Results(IterLarge,2) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    [best_solu, cvg3(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, 1, 0.1);
    Results(IterLarge,3) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    % DE
    %[best_solu, cvg1(IterLarge,:), best] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
    %Results(IterLarge,1) = best;
        % disp(convertToBinary(best_solu));
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % DE(IterLarge,:) = ratio(best_solu,K,M);
        
    % GA
    %[best_solu, cvg3(IterLarge,:), best] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, 1);
    %Results(IterLarge,3) = best;
        % disp(convertToBinary(best_solu));
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        %GA(IterLarge,:) = ratio(best_solu,K,M);
    
    
    %if Results(IterLarge,1) > Results(IterLarge,2) && Results(IterLarge,1) > Results(IterLarge,3)
        %Results(IterLarge,5) = 1;
    %elseif Results(IterLarge,2) > Results(IterLarge,3) && Results(IterLarge,2) > Results(IterLarge,1)
       % Results(IterLarge,5) = 2;
    %else 
        %Results(IterLarge,5) = 3;
    %end
    %fprintf("    DE = %d, BGA = %d, GA = %d\n", sum(Results(:,5) == 1), sum(Results(:,5) == 2), sum(Results(:,5) == 3));
    %fprintf('------------------------------------------------\n');
    
    
    if IterLarge == 2 || IterLarge ==3 || IterLarge == 5 || IterLarge == UB
        figure;
        x = 1 : GENERATION;
        plot(x,cvg1(IterLarge,:), 'r-', 'LineWidth', 2);
        hold on;
        plot(x,cvg2(IterLarge,:), 'g--', 'LineWidth', 2);
        plot(x,cvg3(IterLarge,:), 'b:', 'LineWidth', 2);

        title(sprintf('Đồ thị thứ %d', IterLarge));
        xlabel('Generation');
        ylabel('Value');
        legend('0.02', '0.05', '0.1');
        hold off;
    end
end
        
        %figure;
        %x = 1 : GENERATION;
        %plot(mean(cvg1(1:UB,x)), 'r-', 'LineWidth', 2);
        %%hold on;
        %plot(mean(cvg2(1:UB,x)), 'g--', 'LineWidth', 2);
        %hold on;
        %plot(mean(cvg3(1:UB,x)), 'b:', 'LineWidth', 2);
        %xlabel('Generation');
        %ylabel('Value');
        %title(sprintf("Trung bình cộng: M=%d, K=%d, Total generation = %d, Iterlarge = %d", M, K, GENERATION,UB));
        %legend('DE', 'BGA', 'GA');
        %hold off;
        

fprintf("M=%d, K=%d, Total generation = %d, Iterlarge = %d\n", M, K, MAX_FEs/POP_SIZE,UB);
fprintf("    DE       BGA       GA        alpha = 1\n");
disp(Results(:,1:4));

%fprintf("    DE = %d, BGA = %d, GA = %d\n", sum(Results(:,5) == 1), sum(Results(:,5) == 2), sum(Results(:,5) == 3));