classdef ClassTemplate_UnitTests < matlab.unittest.TestCase

    methods (TestMethodSetup)
        
        %%
        function CreateFixture(testCase)

            %%
            disp('Create Fixture');

        end

    end

    methods (TestMethodTeardown)

        %%
        function CleanupFixture(testCase)

            %%
            disp('Cleanup Fixture');

        end

    end

    methods (Test)

        %%
        function Test(testCase)

            %% Arrange
            x = 1;
            y = 2;

            zExpected = 3;

            %% Act
            z = x + y;

            %% Assert
            testCase.verifyEqual(z, zExpected);

        end

    end

end