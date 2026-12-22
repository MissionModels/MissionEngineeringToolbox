classdef AngleFunctions_UnitTests < matlab.unittest.TestCase

    methods (Test)

        %%
        function AzimuthDifference_deg_Test_1(testCase)

            %% Arrange
            x = 100.0;
            y = 200.0;

            zExpected = -100.0;

            %% Act
            z = AngleFunctions.AzimuthDifference_deg(x, y);

            %% Assert
            testCase.verifyEqual(z, zExpected);

        end

        %%
        function AzimuthDifference_deg_Test_2(testCase)

            %% Arrange
            x = 100.0;
            y = -200.0;

            zExpected = -60.0;

            %% Act
            z = AngleFunctions.AzimuthDifference_deg(x, y);

            %% Assert
            testCase.verifyEqual(z, zExpected);

        end

    end

end