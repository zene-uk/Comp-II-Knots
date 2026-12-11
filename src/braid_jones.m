function jp = braid_jones(t, word)
    L = simplify_knot(braid_to_pd(word));
    syms A;
    kb = kauffman_bracket(A, L);
    w = braid_writhe(word);
    jp = simplify((-t^(-3/4))^(-w) * subs(kb, A, t^(-1/4)));
end