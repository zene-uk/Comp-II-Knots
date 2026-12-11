function ls = simplify_knot(L)
change = true;
while change
    [L, change] = reduce(L);
end

% fix labels so that they are 1...n with no gaps

% select which indices exist
buffer = zeros(height(L) * 2, 1);
for i = 1:numel(L)
    buffer(L(i)) = 1;
end
% then form a map of their relabels
j = 1;
for i = 1:numel(buffer)
    if buffer(i) == 1
        buffer(i) = j;
        j = j + 1;
    end
end
% apply new labels
for i = 1:numel(L)
    L(i) = buffer(L(i));
end

ls = L;
end

function [ls, c] = reduce(L)
% simple twist in knot
X = 1;
c = false;
while X <= height(L)
    if L(X, 1) == L(X, 4)
        L = relabel(L, L(X, 1), L(X, 2));
        L = relabel(L, L(X, 3), L(X, 2));
        c = true;
        L(X, :) = [];
    elseif L(X, 2) == L(X, 3)
        L = relabel(L, L(X, 2), L(X, 1));
        L = relabel(L, L(X, 4), L(X, 1));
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
        L = relabel(L, L(X, 3), L(X, 1));
        L = relabel(L, L(X+1, 3), L(X, 1));

        L = relabel(L, L(X, 4), L(X, 2));
        L = relabel(L, L(X+1, 2), L(X, 2));
        L = relabel(L, L(X+1, 4), L(X, 2));
        c = true;
        L(X+1, :) = [];
        L(X, :) = [];
    else
        X = X + 1;
    end
end

ls = L;
end

% relabels all a's to b's
function ls = relabel(L, a, b)
if a == b
    ls = L;
    return
end
for i = 1:numel(L)
    if L(i) == a
        L(i) = b;
    end
end
ls = L;
end