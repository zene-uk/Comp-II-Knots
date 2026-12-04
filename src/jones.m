function jp = jones_polynomial(t, L)
    L = simplify_knot(L);
    syms A;
    kb = Kauffman_bracket(A, L);
    w = writhe(L);
    jp = simplify(-t^(-3/4*w) * subs(kb, A, t^(1/4)));
end

syms A t;

Trefoil = [1 4 2 5;
    3 6 4 1;
    5 2 6 3];
jones_polynomial(t, Trefoil)
% t + t^3 - t^4

Cinquefoil = [1 6 2 7;
              3 8 4 9;
              5 10 6 1;
              7 2 8 3;
              9 4 10 5];
jones_polynomial(t, Cinquefoil)
% t^2 + t^4 - t^5 + t^6 - t^7