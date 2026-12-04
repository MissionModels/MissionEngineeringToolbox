classdef FrameFunctions_UnitTests < matlab.unittest.TestCase

    methods (Test)

        %%
        function testCalculateAccelerationTBA(testCase)
           
            % Specify the inputs
            velocityNED     = [100.0, 0.0, 0.0]';
            accelerationNED =  [10.0, 0.0, 0.0]';

            % Specify the expected outputs
            expected_accelerationTBA = [10.0, 0.0, 0.0]';

            % Exercise the code
            actual_accelerationTBA = FrameFunctions.CalculateAccelerationTBA(velocityNED, accelerationNED);

            % Verify the result
            testCase.verifyEqual(actual_accelerationTBA, expected_accelerationTBA);

        end

        %%
        function testCalculateAccelerationNED(testCase)
            
            % Specify the inputs
            attitude_deg    = [ 0.0, 0.0, 0.0]';
            accelerationTBA = [10.0, 0.0, 0.0]';

            % Specify the expected outputs
            expected_accelerationNED = [10.0, 0.0, 0.0]'; 

            % Exercise the code
            actual_accelerationNED = FrameFunctions.CalculateAccelerationNED(attitude_deg, accelerationTBA);

            % Verify the result
            testCase.verifyEqual(actual_accelerationNED, expected_accelerationNED);

        end

        % %%
        % function testCalculateAttitudeFromVelocityVectorDeg(testCase)
        %     % Specify the inputs
        %     velocityNED = 
        % 
        %     % Specify the expected outputs
        %     expected_attitude_deg = 
        % 
        %     % Exercise the code
        %     actual_attitude_deg = FrameFunctions.CalculateAttitudeFromVelocityVectorDeg(velocityNED);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_attitude_deg, expected_attitude_deg);
        % end
        % 
        % %%
        % function testCalculateAttitudeFromVelocityVectorRad(testCase)
        %     % Specify the inputs
        %     velocityNED = 
        % 
        %     % Specify the expected outputs
        %     expected_attitude_rad = 
        % 
        %     % Exercise the code
        %     actual_attitude_rad = FrameFunctions.CalculateAttitudeFromVelocityVectorRad(velocityNED);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_attitude_rad, expected_attitude_rad);
        % end
        % 
        % %%
        % function testCalculateAttitudeAnglesFromVelocityVectorDeg(testCase)
        %     % Specify the inputs
        %     velocityNED = 
        % 
        %     % Specify the expected outputs
        %     expected_headingAngle_deg = 
        %     expected_pitchAngle_deg = 
        %     expected_bankAngle_deg = 
        % 
        %     % Exercise the code
        %     [actual_headingAngle_deg, actual_pitchAngle_deg, actual_bankAngle_deg] = FrameFunctions.CalculateAttitudeAnglesFromVelocityVectorDeg(velocityNED);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_headingAngle_deg, expected_headingAngle_deg);
        %     testCase.verifyEqual(actual_pitchAngle_deg, expected_pitchAngle_deg);
        %     testCase.verifyEqual(actual_bankAngle_deg, expected_bankAngle_deg);
        % end
        % 
        % %%
        % function testCalculateAttitudeAnglesFromVelocityVectorRad(testCase)
        %     % Specify the inputs
        %     velocityNED = 
        % 
        %     % Specify the expected outputs
        %     expected_headingAngle_rad = 
        %     expected_pitchAngle_rad = 
        %     expected_bankAngle_rad = 
        % 
        %     % Exercise the code
        %     [actual_headingAngle_rad, actual_pitchAngle_rad, actual_bankAngle_rad] = FrameFunctions.CalculateAttitudeAnglesFromVelocityVectorRad(velocityNED);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_headingAngle_rad, expected_headingAngle_rad);
        %     testCase.verifyEqual(actual_pitchAngle_rad, expected_pitchAngle_rad);
        %     testCase.verifyEqual(actual_bankAngle_rad, expected_bankAngle_rad);
        % end
        % 
        % %%
        % function testCalculateTransformationMatrixBankRad(testCase)
        %     % Specify the inputs
        %     bankAngle_rad = 
        % 
        %     % Specify the expected outputs
        %     expected_T = 
        % 
        %     % Exercise the code
        %     actual_T = FrameFunctions.CalculateTransformationMatrixBankRad(bankAngle_rad);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_T, expected_T);
        % end
        % 
        % %%
        % function testCalculateTransformationMatrixPitchRad(testCase)
        %     % Specify the inputs
        %     pitchAngle_rad = 
        % 
        %     % Specify the expected outputs
        %     expected_T = 
        % 
        %     % Exercise the code
        %     actual_T = FrameFunctions.CalculateTransformationMatrixPitchRad(pitchAngle_rad);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_T, expected_T);
        % end
        % 
        % function testCalculateTransformationMatrixHeadingRad(testCase)
        %     % Specify the inputs
        %     headingAngle_rad = 
        % 
        %     % Specify the expected outputs
        %     expected_T = 
        % 
        %     % Exercise the code
        %     actual_T = FrameFunctions.CalculateTransformationMatrixHeadingRad(headingAngle_rad);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_T, expected_T);
        % end
        % 
        % %%
        % function testCalculateHeadingPitchBankFromTransformationMatrixDeg(testCase)
        %     % Specify the inputs
        %     T = 
        % 
        %     % Specify the expected outputs
        %     expected_headingAngle_deg = 
        %     expected_pitchAngle_deg = 
        %     expected_bankAngle_deg = 
        % 
        %     % Exercise the code
        %     [actual_headingAngle_deg, actual_pitchAngle_deg, actual_bankAngle_deg] = FrameFunctions.CalculateHeadingPitchBankFromTransformationMatrixDeg(T);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_headingAngle_deg, expected_headingAngle_deg);
        %     testCase.verifyEqual(actual_pitchAngle_deg, expected_pitchAngle_deg);
        %     testCase.verifyEqual(actual_bankAngle_deg, expected_bankAngle_deg);
        % end
        % 
        % %%
        % function testCalculateHeadingPitchBankFromTransformationMatrixRad(testCase)
        %     % Specify the inputs
        %     T = 
        % 
        %     % Specify the expected outputs
        %     expected_headingAngle_rad = 
        %     expected_pitchAngle_rad = 
        %     expected_bankAngle_rad = 
        % 
        %     % Exercise the code
        %     [actual_headingAngle_rad, actual_pitchAngle_rad, actual_bankAngle_rad] = FrameFunctions.CalculateHeadingPitchBankFromTransformationMatrixRad(T);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_headingAngle_rad, expected_headingAngle_rad);
        %     testCase.verifyEqual(actual_pitchAngle_rad, expected_pitchAngle_rad);
        %     testCase.verifyEqual(actual_bankAngle_rad, expected_bankAngle_rad);
        % end
        % 
        % %%
        % function testCalculateTransformationMatrixHeadingPitchBankDeg(testCase)
        %     % Specify the inputs
        %     headingAngle_deg = 
        %     pitchAngle_deg = 
        %     bankAngle_deg = 
        % 
        %     % Specify the expected outputs
        %     expected_T = 
        % 
        %     % Exercise the code
        %     actual_T = FrameFunctions.CalculateTransformationMatrixHeadingPitchBankDeg(headingAngle_deg, pitchAngle_deg, bankAngle_deg);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_T, expected_T);
        % end
        % 
        % %%
        % function testCalculateTransformationMatrixHeadingPitchBankRad(testCase)
        %     % Specify the inputs
        %     headingAngle_rad = 
        %     pitchAngle_rad = 
        %     bankAngle_rad = 
        % 
        %     % Specify the expected outputs
        %     expected_T = 
        % 
        %     % Exercise the code
        %     actual_T = FrameFunctions.CalculateTransformationMatrixHeadingPitchBankRad(headingAngle_rad, pitchAngle_rad, bankAngle_rad);
        % 
        %     % Verify the result
        %     testCase.verifyEqual(actual_T, expected_T);
        % end

    end
end