function [w, signs] = writhe(PD)
% PD is an n-by-4 matrix, one row [i j k l] per crossing (labels listed anticlockwise, starting from the incoming under-strand i).
% w is the writhe
% signs(c) is the sign (+1 or -1) of crossing c.

n = size(PD, 1);
signs = zeros(n, 1);

for c = 1:n
    j = PD(c, 2);
    % one end of the over-strand
    l = PD(c, 4);
    % the other end
    if j == l + 1 || l > j + 1 % over-strand runs l -> j (l > j+1 is the wrap-around)
        signs(c) = 1;
    else % over-strand runs j -> l
        signs(c) = -1;
    end
end
w = sum(signs);
end


% % Examples:
% 
% writhe([1 5 2 4; 3 1 4 6; 5 3 6 2]) % trefoil   -> 3
% writhe([4 2 5 1; 8 6 1 5; 6 3 7 4; 2 7 3 8]) % figure-8  -> 0
% writhe([1 3 2 4; 3 1 4 2]) % Hopf link -> 2