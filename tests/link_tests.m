classdef link_tests < matlab.unittest.TestCase
    properties
        Hopf_Link
        Hopf_Link2
        L6a2
        L6a2_2
    end
    
    methods (TestMethodSetup)
        % create example knots from PD
        function create_knots(testCase)
            testCase.Hopf_Link = [1 4 2 3;
                3 2 4 1];
            testCase.Hopf_Link2 = [1 11 2 12;
                3 16 4 15;
                4 14 5 15;
                6 11 7 10;
                8 9 1 18;
                9 8 10 7;
                12 2 13 3;
                13 17 14 16;
                17 6 18 5];
            testCase.L6a2 = [8 2 9 1;
                12 6 7 5;
                10 4 11 3;
                4 12 5 11;
                2 8 3 7;
                6 10 1 9];
            testCase.L6a2_2 = [1 13 2 12;
                3 20 4 19;
                9 28 10 27;
                11 3 12 2;
                13 22 14 21;
                15 8 16 9;
                16 6 17 5;
                17 24 18 23;
                18 22 1 23;
                20 11 21 10;
                24 6 25 7;
                25 8 26 7;
                26 15 27 14;
                28 5 19 4];
            % check that all knot planar diagrams are valid
            testCase.assertTrue(verify_pd(testCase.Hopf_Link));
            testCase.assertTrue(verify_pd(testCase.Hopf_Link2));
            testCase.assertTrue(verify_pd(testCase.L6a2));
            testCase.assertTrue(verify_pd(testCase.L6a2_2));
        end
    end

    methods (Test)
        % kauffman tests
        function kauffman_hopf_link(testCase)
            syms A;
            p = kauffman_bracket(A, testCase.Hopf_Link);

            testCase.verifyTrue(isAlways(p == -A^4 - A^(-4)), ...
                "Polynomial " + string(p) + " is incorrect.");
        end

        % writhe tests
        function writhe_hopf_link(testCase)
            w = writhe(testCase.Hopf_Link);

            testCase.verifyEqual(w, 2);
        end

        % linking number tests
        function linking_number_hopf_link(testCase)
            lk = linking_number(testCase.Hopf_Link);

            testCase.verifyEqual(lk, 1);
        end
        function linking_number_l6a2(testCase)
            lk = linking_number(testCase.L6a2);

            testCase.verifyEqual(lk, 3);
        end
        
        % jones polynomial tests
        function jones_l6a2(testCase)
            % it fails on equivalent complex polynomials without the real
            syms t real;
            p = jones_polynomial(t, testCase.L6a2);

            testCase.verifyTrue(isAlways(p == -t^(15/2) + t^(13/2) - 2*t^(11/2) + 2*t^(9/2) - 2*t^(7/2) + t^(5/2) - t^(3/2)), ...
                "Polynomial " + string(p) + " is incorrect.");
        end

        % testing isotopic knots
        function linking_number_hopf_link_2(testCase)
            lk = linking_number(testCase.Hopf_Link2);

            testCase.verifyEqual(lk, 1);
        end
        function linking_number_l6a2_2(testCase)
            lk = linking_number(testCase.L6a2_2);

            testCase.verifyEqual(lk, 3);
        end
    end

end