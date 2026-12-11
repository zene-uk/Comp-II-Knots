function v = verify_pd(L)
    buffer = zeros(numel(L), 1);
    for i = 1:numel(L)
        buffer(L(i)) = buffer(L(i)) + 1;
    end

    v = all(buffer == 0 | buffer == 2);
end