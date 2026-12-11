function jp = jones_polynomial(t, L)
    L = simplify_knot(L);
    syms A;
    kb = kauffman_bracket(A, L);
    w = writhe(L);
    jp = simplify((-t^(-3/4))^(-w) * subs(kb, A, t^(-1/4)));
end