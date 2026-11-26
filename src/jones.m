% The function Kauffman_knot(K) returns the Kauffman bracket
% (or bracket polynomial) of the knot K

% Input:
% K is a knot represented by a matrix with 4 columns, where each row is [i j k l], 
% corresponding to a crossing in the knot, X_i,j,k,l
% A can be a symbolic variable or a number

% The unknot can be represented as the empty array [] if it is in its
% simplest form (no crossings)

function bracket = Kauffman_knot(A,K)
if isequal(K,[])
    bracket = 1;
    % this is the 1st rule for the Kauffman bracket
else
    % Turn knot K into K_1 and K_2 as in the 2nd rule for the Kauffman bracket
    % Set Kauffman_knot(K) = A*Kauffman_knot(K_1) + (A^(-1))*Kauffman_knot(K_2)

    % Using the 2nd rule, the crossing X_i,j,k,l is removed by combining edges
    % In K_1: combine i and j, combine k and l
    % In K_2: combine i and l, combine k and j

    % For each crossing X_i,j,k,l in knot K, need to do:
    % Remove crossing X_i,j,k,l by setting the row equal to []
    % Get K_1 by replacing j with i and replacing l with k
    % Get K_2 by replacing l with i and replacing j with k

    i = K(1,1); j = K(1,2); k = K(1,3); l = K(1,4);
    K(1,:) = [];
    K_1 = K; K_2 = K;
    for row = 1:height(K)
        for col = 1:4
            if K(row,col) == j
                K_1(row,col) = i;
                K_2(row,col) = k;
            elseif K(row,col) == l
                K_1(row,col) = k;
                K_2(row,col) = i;
            end
            % Either K_1 or K_2 is split into 2 disconnected parts
            % Need to recognise when this happens
        end
    end
    bracket = A*Kauffman_knot(A,K_1) + (A^(-1))*Kauffman_knot(A,K_2);
end
end