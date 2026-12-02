% The function Kauffman_bracket(K) returns the Kauffman bracket
% (or bracket polynomial) of the knot/link K.

% Input:
% K is a knot represented by a matrix with 4 columns, where each row is [i j k l], 
% corresponding to a crossing in the knot, X_i,j,k,l.
% The matrix can also represent a link in exactly the same way.
% A can be a symbolic variable or a number.

% The unknot can be represented as an empty array [] if it is in its
% simplest form (a circle with no crossings).

function bracket = Kauffman_bracket(A,K)
if isequal(K,[])
    bracket = 1;
% This is the 1st rule for the Kauffman bracket.
else
    % General method:
    % Turn knot K into K_1 and K_2 as in the 2nd rule for the Kauffman bracket
    % Set Kauffman_bracket(K) = A*Kauffman_bracket(K_1) + (A^(-1))*Kauffman_bracket(K_2)

    % Using the 2nd rule, the crossing X_i,j,k,l is removed by combining edges
    % In K_1: combine i and j, combine k and l
    % In K_2: combine i and l, combine k and j

    % If K is formed from at least 2 disconnected parts, K_a and K_b, need
    % to recognise when this is the case and use the 3rd rule for the Kauffman bracket:
    % Kauffman_bracket(K) = (-A^2 - A^(-2))*Kauffman_bracket(K_a)*Kauffman_bracket(K_b)

    i = K(1,1); j = K(1,2); k = K(1,3); l = K(1,4);
    first_row = K(1,:);
    if height(K) == 1
        % If there is only one crossing in the whole link, then there are
        % two cases: [i k k i] or [i i k k].
        % Using rules 2 and 3, we see that:
        % - [i i k k] has a Kauffman bracket of -A^3
        % - [i k k i] has a Kauffman bracket of -A^(-3)
        if isequal(first_row, [i i k k])
            bracket = (-A^3);
        elseif isequal(first_row, [i k k i])
            bracket = (-A^(-3));
        else
            error(['Error: A link was reduced to one crossing in an invalid way. ' ...
                'Check that the input link is valid.'])
        end
    else
        % If there are two completely disconnected links, then the code eventually
        % reaches a point where the top row is the only crossing of a link, while
        % the other link(s) will have one or more crossings remaining.
        % When this happens, the top row is always in one of two forms:
        % - [i i k k] (which has a Kauffman bracket of -A^3)
        % - [i k k i] (which has a Kauffman bracket of -A^(-3))
        % So we can remove row 1 from K and get the remaining knot K_0, where:
        % Kauffman_bracket(K) = -A^(+-3)*(-A^2 - A^(-2))*Kauffman_bracket(K_0)
        % (using the 3rd rule).
        if isequal(first_row, [i i k k])
            K(1,:) = [];
            bracket = (-A^2 - A^(-2))*(-A^3)*Kauffman_bracket(A,K);
        elseif isequal(first_row, [i k k i])
            K(1,:) = [];
            bracket = (-A^2 - A^(-2))*(-A^(-3))*Kauffman_bracket(A,K);
        else
            % If there is a twist (as in Reidemeister Type I) then either K_1 or K_2
            % will have a disconnected circle (unknot) which needs to be accounted for.
            % There are two cases which are solved using rules 2 and 3:
            % - X_i,j,k,k or X_i,i,k,l (so i==j or k==l)
            %   We combine i with j and k with l, then remove this crossing
            %   This gives a final answer of -A^(3)*Kauffman_bracket(K_0)
            % - X_i,k,k,l or X_i,j,k,i (so i==l or k==j)
            %   We combine i with l and k with j, then remove this crossing
            %   This gives a final answer of -A^(-3)*Kauffman_bracket(K_0)
            % (Where K_0 is K with the first crossing, [i j k l], removed)
            if isequal(first_row, [i j k k]) | isequal(first_row, [i i k l])
                j_pos = K==K(1,2);
                K(j_pos) = i;
                l_pos = K==K(1,4);
                K(l_pos) = k;
                K(1,:) = [];
                bracket = (-A^3)*Kauffman_bracket(A,K);
            elseif isequal(first_row, [i k k l]) | isequal(first_row, [i j k i])
                j_pos = K==K(1,2);
                K(j_pos) = k;
                l_pos = K==K(1,4);
                K(l_pos) = i;
                K(1,:) = [];
                bracket = (-A^(-3))*Kauffman_bracket(A,K);
            % From here we just use the general method as described earlier.
            else
                K_1 = K;
                j_pos_1 = K_1==K_1(1,2);
                K_1(j_pos_1) = i;
                l_pos_1 = K_1==K_1(1,4);
                K_1(l_pos_1) = k;
                K_1(1,:) = [];
                K_2 = K;
                j_pos_2 = K_2==K_2(1,2);
                K_2(j_pos_2) = k;
                l_pos_2 = K_2==K_2(1,4);
                K_2(l_pos_2) = i;
                K_2(1,:) = [];
                bracket = A*Kauffman_bracket(A,K_1) + (A^(-1))*Kauffman_bracket(A,K_2);
            end
        end 
    end
end
% This makes the final output symbolic if it wasn't already,
% then simplifies the answer.
bracket = sym(bracket);
bracket = expand(bracket);
end


% % Examples:
% 
% syms A
% 
% Unknot = [];
% Kauffman_bracket(A,Unknot)
% % = 1
% 
% Trefoil = [1 4 2 5;
%            3 6 4 1;
%            5 2 6 3];
% Kauffman_bracket(A,Trefoil)
% % = A^7 - A^3 - A^(-5)
% 
% Hopf_Link = [1 4 2 3;
%              3 2 4 1];
% Kauffman_bracket(A,Hopf_Link)
% % = -A^4 - A^(-4)
% 
% Cinquefoil = [1 6 2 7;
%               3 8 4 9;
%               5 10 6 1;
%               7 2 8 3;
%               9 4 10 5];
% Kauffman_bracket(A,Cinquefoil)
% % = A^13 - A^9 + A^5 - A - A^(-7)