clc,clear
addpath(genpath(pwd))

POP_SIZE = 30;
GENERATION = 100;
MAX_FEs = POP_SIZE * GENERATION;
M = 10;
K = 12;

D = 20;
dim = K*(M+1);

% for DE
P_BEST = 0.11;
MEM_SIZE = 6;  
ARC_RATE = 2.6;

UB = 10;
Results = zeros(UB,8);

cvg1 = zeros(UB,GENERATION);
cvg2 = zeros(UB,GENERATION);
cvg3 = zeros(UB,GENERATION);
cvg4 = zeros(UB,GENERATION);
cvg5 = zeros(UB,GENERATION);
cvg6 = zeros(UB,GENERATION);
cvg7 = zeros(UB,GENERATION);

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
    % Three Crossovers
    [~, cvg1(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, true, 0.1, 0.2);
    Results(IterLarge,1) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
       
    % Two Crossovers: Single and Double    
    [~, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, true, 0.5, 0.5);
    Results(IterLarge,2) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    % Two Crossovers: Single and Random    
    [~, cvg3(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, true, 0.5, 0);
    Results(IterLarge,3) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    % Two Crossovers: Double and Random    
    [~, cvg4(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, true, 0, 0.5);
    Results(IterLarge,4) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    % One Crossover: Single  
    [~, cvg5(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, true, 1, 0);
    Results(IterLarge,5) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    % One Crossover: Double
    [~, cvg6(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, true, 0, 1);
    Results(IterLarge,6) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
        
    % One Crossover: Random    
    [~, cvg7(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE, true, 0, 0);
    Results(IterLarge,7) = best;
        % disp(best_solu);
        % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
        % BGA(IterLarge,:) = ratio(best_solu,K,M);
    
    if IterLarge == 2 || IterLarge == 4 || IterLarge == 5 || IterLarge == 6 || IterLarge == 8
        %figure;
        %x = 1 : GENERATION;
        %plot(x,cvg1(IterLarge,:), 'r-', 'LineWidth', 2);
        %hold on;
        %plot(x,cvg2(IterLarge,:), 'g--', 'LineWidth', 2);
        %plot(x,cvg3(IterLarge,:), 'b:', 'LineWidth', 2);
        %plot(x, cvg4(IterLarge,:), 'm-.', 'LineWidth', 2)
        %plot(x, cvg5(IterLarge,:), 'c-', 'LineWidth', 2)
        %plot(x, cvg6(IterLarge,:), 'y--', 'LineWidth', 2)
        %plot(x, cvg7(IterLarge,:), 'k:', 'LineWidth', 2)

        %title(sprintf('Đồ thị thứ %d', IterLarge));
        %xlabel('Generation');
        %ylabel('Value');
        %legend('1-2-3', '1-2', '1-3', '2-3', '1', '2', '3');
        %hold off;
    end

    diary('OTP.txt');
    fprintf("M=%d, K=%d, Total generation = %d, Iterlarge = %d\n", M, K, MAX_FEs/POP_SIZE,IterLarge);
    fprintf("    1-2-3       1-2       1-3       2-3       1       2       3\n");
    disp(Results(IterLarge,1:7));
    diary off
    
end
        
        %figure;
        %x = 1 : GENERATION;
        %plot(mean(cvg1(1:UB,x)), 'r-', 'LineWidth', 2);
        %hold on;
        %plot(mean(cvg2(1:UB,x)), 'g--', 'LineWidth', 2);
        %hold on;
        %plot(mean(cvg3(1:UB,x)), 'b:', 'LineWidth', 2);
        %xlabel('Generation');
        %ylabel('Value');
        %title(sprintf("Trung bình cộng: M=%d, K=%d, Total generation = %d, Iterlarge = %d", M, K, GENERATION,UB));
        %legend('DE', 'BGA', 'GA');
        %hold off;
        
diary('OTP.txt');
fprintf("M=%d, K=%d, Total generation = %d, Iterlarge = %d\n", M, K, MAX_FEs/POP_SIZE,UB);
fprintf("    1-2-3       1-2       1-3       2-3       1       2       3\n");
disp(Results(:,1:7));
diary off