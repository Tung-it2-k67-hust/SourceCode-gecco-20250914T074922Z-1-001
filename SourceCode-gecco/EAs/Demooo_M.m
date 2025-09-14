clc,clear
addpath(genpath(pwd))

POP_SIZE = 10;
GENERATION = 100;
MAX_FEs = POP_SIZE * GENERATION;
% M = 4;
K = 10;

D = 20;
%dim = K*(M+1);

% for DE
P_BEST = 0.11;
MEM_SIZE = 6;  
ARC_RATE = 2.6;

Seeds = 5;

Results = zeros(Seeds,6);
GA = zeros(Seeds,3);
DE = zeros(Seeds,3);
BGA = zeros(Seeds,3);

cvg1 = zeros(Seeds,GENERATION);
cvg2 = zeros(Seeds,GENERATION);
cvg3 = zeros(Seeds,GENERATION);
cvg4 = zeros(Seeds,GENERATION);

M_matrix = [];
M_value_GA = [];
M_value_DE = [];
M_value_BGA = [];

for M = 10 : 2 : 30
    disp("M = " + M);
    dim = K*(M+1);
    M_matrix = [M_matrix(1:end), M];
    for IterLarge = 1:Seeds
        disp("  Seed = " + IterLarge);
        AP=unifrnd(-D/2,D/2,M,2);
        Ter=unifrnd(-D/2,D/2,K,2);
        
        obj = @(x)sum(x);
        obj_func = @(x)Rate(x,AP,Ter,M,K,obj);
        obj_func_bga = @(x)-Rate_bga(x,AP,Ter,M,K,obj);
        
        % Results(IterLarge,5) = Rate1(AP,Ter,M,K,obj);
        % Results(IterLarge,4) = Rate1(AP,Ter,M,K,obj);
        
        %% call algorithm to maximize the objective function
        
        % Binary GA
        [best_solu, cvg2(IterLarge,:), best] = run_b_ga(dim, obj_func_bga, MAX_FEs, POP_SIZE);
        Results(IterLarge,2) = best;
            % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
            % BGA(IterLarge,:) = ratio(best_solu,K,M);
            
        % DE
        [best_solu, cvg1(IterLarge,:), best] = run_ide(dim, obj_func, MAX_FEs, POP_SIZE, P_BEST, MEM_SIZE, ARC_RATE, true);
        Results(IterLarge,1) = best;
            % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
            % DE(IterLarge,:) = ratio(best_solu,K,M);
            
        % GA
        [best_solu, cvg3(IterLarge,:), best] = run_ga(dim, obj_func, MAX_FEs, POP_SIZE, GENERATION);
        Results(IterLarge,3) = best;
            % disp(sprintf('%.2f ', ratio(best_solu,K,M)));
            % GA(IterLarge,:) = ratio(best_solu,K,M);
        
        %[~, index] = max(Results(IterLarge,1:4));
        %Results(IterLarge,6) = index;
        
        %fprintf("    DE = %d, BGA = %d, GA = %d, BF = %d\n", sum(Results(:,6) == 1), sum(Results(:,6) == 2), sum(Results(:,6) == 3), sum(Results(:,6) == 4));
        %fprintf('------------------------------------------------\n');
    
        %{
        if IterLarge > Seeds - 2
            figure;
            x = 1 : GENERATION;
            plot(x,cvg1(IterLarge,:), 'r-', 'LineWidth', 2);
            hold on;
            plot(x,cvg2(IterLarge,:), 'g--', 'LineWidth', 2);
            plot(x,cvg3(IterLarge,:), 'b:', 'LineWidth', 2);
    
            title(sprintf('Đồ thị thứ %d', IterLarge));
            xlabel('Generation');
            ylabel('Value');
            legend('DE', 'BGA', 'GA');
            hold off;
        end
    
        %}
    end
    M_value_GA = [M_value_GA(1:end), mean(Results(:,3))];
    M_value_DE = [M_value_DE(1:end), mean(Results(:,1))];
    M_value_BGA = [M_value_BGA(1:end), mean(Results(:,2))];
    disp(M_matrix);
    disp(M_value_GA);
    disp(M_value_DE);
    disp(M_value_BGA);
end
diary('output.txt');

diary off;

        figure;
        
        plot(M_matrix, M_value_GA, 'Color', 'r', 'LineWidth', 2);
        hold on;
        plot(M_matrix, M_value_DE, 'Color', 'g', 'LineWidth', 2);
        plot(M_matrix, M_value_BGA, 'Color', 'b', 'LineWidth', 2);

        xlabel('M');
        ylabel('Value');
        title(sprintf("Ba thuat toan GA, DE, BGA voi ung K = %d, M = %d : 2 : %d, Seeds = %d, Generation = %d", K, min(M_matrix), max(M_matrix), Seeds, GENERATION));
        legend('GA', 'DE', 'BGA');
        hold off;

        %{
        figure;
        x = 1 : GENERATION;
        plot(mean(cvg1(1:Seeds,x)), 'Color', 'r', 'LineWidth', 2);
        hold on;
        plot(mean(cvg2(1:Seeds,x)), 'Color', 'g', 'LineWidth', 2);
        plot(mean(cvg3(1:Seeds,x)), 'Color', 'b', 'LineWidth', 2);
        plot(mean(cvg4(1:Seeds,x)), 'Color', 'm', 'LineWidth', 2);

        xlabel('Generation');
        ylabel('Value');
        title(sprintf("Trung bình cộng: M=%d, K=%d, Total generation = %d, Iterlarge = %d", M, K, GENERATION,Seeds));
        legend('DE', 'BGA', 'GA', 'BF');
        hold off;
        %}

        %{
        figure;
        x = 1 : GENERATION;
        plot(geomean(cvg1(1:Seeds,x)), 'r-', 'LineWidth', 2);
        hold on;
        plot(geomean(cvg2(1:Seeds,x)), 'g--', 'LineWidth', 2);
        plot(geomean(cvg3(1:Seeds,x)), 'b:', 'LineWidth', 2);
        xlabel('Generation');
        ylabel('Value');
        title(sprintf("Trung bình nhân: M=%d, K=%d, Total generation = %d, Seeds = %d", M, K, GENERATION,Seeds));
        legend('DE', 'BGA', 'GA');
        hold off;      
        

fprintf("M=%d, K=%d, Total generation = %d, Iterlarge = %d\n", M, K, MAX_FEs/POP_SIZE,Seeds);
fprintf("    DE       BGA       GA        alpha = 1\n");
disp(Results(:,1:4));

fprintf("    DE = %d, BGA = %d, GA = %d\n", sum(Results(:,5) == 1), sum(Results(:,5) == 2), sum(Results(:,5) == 3));
        %}

%{
fprintf("    DE - Satellite only : %f\n", mean(DE(:,1)));
fprintf("    DE - APs only       : %f\n", mean(DE(:,2)));
fprintf("    DE - both           : %f\n\n", mean(DE(:,3)));

fprintf("    BGA - Satellite only: %f\n", mean(BGA(:,1)));
fprintf("    BGA - APs only      : %f\n", mean(BGA(:,2)));
fprintf("    BGA - both          : %f\n\n", mean(BGA(:,3)));

fprintf("    GA - Satellite only : %f\n", mean(GA(:,1)));
fprintf("    GA - APs only       : %f\n", mean(GA(:,2)));
fprintf("    GA - both           : %f\n\n", mean(GA(:,3)));
%}

    %{
    %% draw graph

    figure; 
    hold on; 
    plot(AP(:, 1), AP(:, 2), 'ro');  
    plot(Ter(:, 1), Ter(:, 2), 'bs'); 
    xlabel('X-axis');  
    ylabel('Y-axis'); 
    title('Users and Access points');
    legend('Access points', 'Users');
    hold off;
    %}