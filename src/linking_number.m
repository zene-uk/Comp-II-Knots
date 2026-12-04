function [lk, L] = linking_number(PD)
% LINKING_NUMBER  Linking number of an oriented link from its PD.

[~, signs] = writhe(PD);

% Components: the understrand joins edges i and k, the overstrand joins j and l so the connected groups of edge labels are the components of the link.

G = graph([PD(:,1); PD(:,2)], [PD(:,3); PD(:,4)]);
comp = conncomp(G); % comp(e) = component containing edge e

m = max(comp);
L = zeros(m);
for c = 1:size(PD, 1)
    a = comp(PD(c, 1)); % component of the under-strand
    b = comp(PD(c, 2)); % component of the over-strand
    if a ~= b % mixed crossing: counts towards lk
        L(a, b) = L(a, b) + signs(c) / 2;
        L(b, a) = L(b, a) + signs(c) / 2;
    end
end

if m == 2
    lk = L(1, 2);
else
    lk = L;
end
end