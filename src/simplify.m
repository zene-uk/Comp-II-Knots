function simplify(L)
while reduce(L)
end

% fix labels so that they are 1...n with no gaps
j = 1;
last = 0;
for i = 1:height(L)
    % will be in order, so first is the lowest
    if L(i, 1) > last
        relabel(L, L(i, 1), j);
        last = L(i, 1);
        j = j + 1;
    end
    % TODO: if there is an over twice in a row, the middle segment will be
    % missed

    % will hit every 
    if L(i, 3) > last
        relabel(L, L(i, 3), j);
        last = L(i, 3);
        j = j + 1;
    end
end
end

function c = reduce(L)
% simple twist in knot
X = 1;
while X <= height(L)
    if L(X, 1) == L(X, 4)
        relabel(L, L(X, 1), L(X, 2));
        relabel(L, L(X, 3), L(X, 2));
        c = true;
        L(X, :) = [];
    elseif L(X, 2) == L(X, 3)
        relabel(L, L(X, 2), L(X, 1));
        relabel(L, L(X, 4), L(X, 1));
        c = true;
        L(X, :) = [];
    else
        X = X + 1;
    end
end
% line over loop case
X = 1;
while X < height(L)
    if (L(X, 2) == L(X+1, 2) || L(X, 4) == L(X+1, 4)) && L(X, 3) == L(X+1, 1)
        relabel(L, L(X, 3), L(X, 1));
        relabel(L, L(X+1, 3), L(X, 1));

        relabel(L, L(X, 4), L(X, 2));
        relabel(L, L(X+1, 2), L(X, 2));
        relabel(L, L(X+1, 4), L(X, 2));
        c = true;
        L(X+1, :) = [];
        L(X, :) = [];
    else
        X = X + 1;
    end
end

end

% relabels all a's to b's
function relabel(L, a, b)
if a == b
    return
end
for i = 1:length(L)
    if L(i) == a
        L(i) = b;
    end
end
end