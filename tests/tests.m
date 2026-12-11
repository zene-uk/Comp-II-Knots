classdef tests < matlab.unittest.TestCase
    properties
        Unknot
        Trefoil
        Trefoil2
        Hopf_Link
        Cinquefoil
        Cinquefoil2
        Figure8
    end
    
    methods (TestMethodSetup)
        % create example knots from PD
        function create_knots(testCase)
            testCase.Unknot = [];
            % right handed trefoil
            testCase.Trefoil = [1 5 2 4;
                3 1 4 6;
                5 3 6 2];
            testCase.Trefoil2 = [1 5 2 4;
                2 8 3 7;
                5 1 6 8;
                6 4 7 3];
            testCase.Hopf_Link = [1 4 2 3;
                3 2 4 1];
            % mirrored cinquefoil
            testCase.Cinquefoil = [1 7 2 6;
                3 9 4 8;
                5 1 6 10;
                7 3 8 2;
                9 5 10 4];
            testCase.Cinquefoil2 = [2 18 3 17;
                4 16 5 15;
                5 1 6 22;
                10 11 11 12;
                12 9 13 10;
                14 8 15 7;
                16 2 17 1;
                18 4 19 3;
                19 8 20 9;
                20 14 21 13;
                21 7 22 6];
            testCase.Figure8 = [2 7 3 8;
                4 2 5 1;
                6 3 7 4;
                8 6 1 5];
            % check that all knot planar diagrams are valid
            testCase.assertTrue(verify_pd(testCase.Unknot));
            testCase.assertTrue(verify_pd(testCase.Trefoil));
            testCase.assertTrue(verify_pd(testCase.Trefoil2));
            testCase.assertTrue(verify_pd(testCase.Hopf_Link));
            testCase.assertTrue(verify_pd(testCase.Cinquefoil));
            testCase.assertTrue(verify_pd(testCase.Cinquefoil2));
            testCase.assertTrue(verify_pd(testCase.Figure8));
        end
        % so that functions in src can be called in tests
        function add_src(testCase)
            import matlab.unittest.fixtures.PathFixture
            testCase.applyFixture(PathFixture("../src"));
        end
    end

    methods (Test)
        % kauffman tests
        function kauffman_unknot(testCase)
            syms A;
            p = kauffman_bracket(A, testCase.Unknot);

            testCase.verifyTrue(isAlways(p == 1), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function kauffman_trefoil(testCase)
            syms A;
            p = kauffman_bracket(A, testCase.Trefoil);

            testCase.verifyTrue(isAlways(p == A^-7 - A^-3 - A^5), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function kauffman_cinquefoil(testCase)
            syms A;
            p = kauffman_bracket(A, testCase.Cinquefoil);

            testCase.verifyTrue(isAlways(p == A^-13 - A^-9 + A^-5 - A^-1 - A^7), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function kauffman_figure8(testCase)
            syms A;
            p = kauffman_bracket(A, testCase.Figure8);

            testCase.verifyTrue(isAlways(p == A^-8 - A^-4 + 1 - A^4 + A^8), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function kauffman_hopf_link(testCase)
            syms A;
            p = kauffman_bracket(A, testCase.Hopf_Link);

            testCase.verifyTrue(isAlways(p == -A^4 - A^(-4)), ...
                "Polynomial " + string(p) + " is incorrect.");
        end

        % writhe tests
        function writhe_trefoil(testCase)
            w = writhe(testCase.Trefoil);

            testCase.verifyEqual(w, 3);
        end
        function writhe_cinquefoil(testCase)
            w = writhe(testCase.Cinquefoil);

            testCase.verifyEqual(w, 5);
        end
        function writhe_figure8(testCase)
            w = writhe(testCase.Figure8);

            testCase.verifyEqual(w, 0);
        end
        function writhe_hopf_link(testCase)
            w = writhe(testCase.Hopf_Link);

            testCase.verifyEqual(w, 2);
        end
        
        % jones polynomial tests
        function jones_trefoil(testCase)
            syms t;
            p = jones_polynomial(t, testCase.Trefoil);

            testCase.verifyTrue(isAlways(p == t + t^3 - t^4), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function jones_cinquefoil(testCase)
            syms t;
            p = jones_polynomial(t, testCase.Cinquefoil);

            testCase.verifyTrue(isAlways(p == t^2 + t^4 - t^5 + t^6 - t^7), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function jones_figure8(testCase)
            syms t;
            p = jones_polynomial(t, testCase.Figure8);
            
            testCase.verifyTrue(isAlways(p == t^-2 - t^-1 + 1 - t + t^2), ...
                "Polynomial " + string(p) + " is incorrect.");
        end

        % braids tests
        function braids_trefoil(testCase)
            syms t;
            p = braid_jones(t, [1, 1, 1]);

            testCase.verifyTrue(isAlways(p == t + t^3 - t^4), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function braids_cinquefoil(testCase)
            syms t;
            p = braid_jones(t, [1, 1, 1, 1, 1]);

            testCase.verifyTrue(isAlways(p == t^2 + t^4 - t^5 + t^6 - t^7), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function braids_figure8(testCase)
            syms t;
            p = braid_jones(t, [1, -2, 1, -2]);

            testCase.verifyTrue(isAlways(p == t^-2 - t^-1 + 1 - t + t^2), ...
                "Polynomial " + string(p) + " is incorrect.");
        end

        % testing isotopic knots
        function jones_trefoil_2(testCase)
            syms t;
            p = jones_polynomial(t, testCase.Trefoil2);

            testCase.verifyTrue(isAlways(p == t + t^3 - t^4), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
        function jones_cinquefoil_2(testCase)
            syms t;
            p = jones_polynomial(t, testCase.Cinquefoil2);

            testCase.verifyTrue(isAlways(p == t^2 + t^4 - t^5 + t^6 - t^7), ...
                "Polynomial " + string(p) + " is incorrect.");
        end
    end

end