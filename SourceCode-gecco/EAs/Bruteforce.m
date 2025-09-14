function [best_solu, maxVal] = Bruteforce(dim, obj_func)
    fprintf("BF running for maximization...\n")
    maxVal = -Inf;

    %dim = K*(M+1);
    x = zeros(1, dim);
    
    for i = 2^dim-1:-1:0
        binary = dec2bin(i, dim);
        for j = 1:dim
            x(j) = str2double(binary(j));
        end
        
        y = obj_func(x);

        if y > maxVal
            maxVal = y;
            %fprintf(binary,": ");
            %disp(maxVal);
            best_solu = str2num(binary')';
            % disp(best_solu);
        end
    end
    disp("Done: "+ maxVal);
end