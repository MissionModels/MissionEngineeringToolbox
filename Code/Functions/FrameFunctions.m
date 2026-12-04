classdef FrameFunctions < handle

    methods (Static)

        %%
        function T = CalculateTransformationMatrixHeadingPitchBankRad(headingAngle_rad, pitchAngle_rad, bankAngle_rad)

            T1 = FrameFunctions.CalculateTransformationMatrixHeadingRad(headingAngle_rad);
            T2 = FrameFunctions.CalculateTransformationMatrixPitchRad(pitchAngle_rad);
            T3 = FrameFunctions.CalculateTransformationMatrixBankRad(bankAngle_rad);

            T = T3 * T2 * T1;

        end

        %%
        function T = CalculateTransformationMatrixHeadingPitchBankDeg(headingAngle_deg, pitchAngle_deg, bankAngle_deg)

            headingAngle_rad = headingAngle_deg * pi/180;
            pitchAngle_rad   = pitchAngle_deg   * pi/180;
            bankAngle_rad    = bankAngle_deg    * pi/180;

            T = FrameFunctions.CalculateTransformationMatrixHeadingPitchBankRad(headingAngle_rad, pitchAngle_rad, bankAngle_rad);

        end

        %%
        function [headingAngle_rad, pitchAngle_rad, bankAngle_rad] = CalculateHeadingPitchBankFromTransformationMatrixRad(T)

            %% http://www.kostasalexis.com/frame-rotations-and-representations.html
            
            headingAngle_rad = atan2(T(1,2), T(1,1));
            pitchAngle_rad   = -asin(T(1,3));
            bankAngle_rad    = atan2(T(2,3), T(3,3));

        end

        %%
        function [headingAngle_deg, pitchAngle_deg, bankAngle_deg] = CalculateHeadingPitchBankFromTransformationMatrixDeg(T)

            [headingAngle_rad, pitchAngle_rad, bankAngle_rad] = FrameFunctions.CalculateHeadingPitchBankFromTransformationMatrixRad(T);

            headingAngle_deg = headingAngle_rad * 180/pi;
            pitchAngle_deg   = pitchAngle_rad   * 180/pi;
            bankAngle_deg    = bankAngle_rad    * 180/pi;

        end

        %%
        function T = CalculateTransformationMatrixHeadingRad(headingAngle_rad)

            ct = cos(headingAngle_rad);
            st = sin(headingAngle_rad);

            T = [ct, st, 0; -st, ct, 0; 0, 0, 1];

        end

        %%
        function T = CalculateTransformationMatrixPitchRad(pitchAngle_rad)

            cp = cos(pitchAngle_rad);
            sp = sin(pitchAngle_rad);

            T = [cp, 0, -sp; 0, 1, 0; sp, 0, cp];

        end

        %%
        function T = CalculateTransformationMatrixBankRad(bankAngle_rad)

            ct = cos(bankAngle_rad);
            st = sin(bankAngle_rad);

            T = [1, 0, 0; 0, ct, st; 0, -st, ct];

        end

        %%
        function [headingAngle_rad, pitchAngle_rad, bankAngle_rad] = CalculateAttitudeAnglesFromVelocityVectorRad(velocityNED)

            totalSpeed = norm(velocityNED);

            if (totalSpeed < 0.001)
                headingAngle_rad = 0.0;
                pitchAngle_rad   = 0.0;
                bankAngle_rad    = 0.0;
            else
                headingAngle_rad = atan2(velocityNED(2), velocityNED(1));
                pitchAngle_rad   = -asin(velocityNED(3) / totalSpeed);
                bankAngle_rad    = 0.0;
            end

        end

        %%
        function [headingAngle_deg, pitchAngle_deg, bankAngle_deg] = CalculateAttitudeAnglesFromVelocityVectorDeg(velocityNED)

            [headingAngle_rad, pitchAngle_rad, bankAngle_rad] = FrameFunctions.CalculateAttitudeAnglesFromVelocityVectorRad(velocityNED);

            headingAngle_deg = headingAngle_rad * 180/pi;
            pitchAngle_deg   = pitchAngle_rad   * 180/pi;
            bankAngle_deg    = bankAngle_rad    * 180/pi;

        end

        %%
        function [attitude_rad] = CalculateAttitudeFromVelocityVectorRad(velocityNED)

            [headingAngle_rad, pitchAngle_rad, bankAngle_rad] = FrameFunctions.CalculateAttitudeAnglesFromVelocityVectorRad(velocityNED);

            attitude_rad = [headingAngle_rad, pitchAngle_rad, bankAngle_rad]';

        end

        %%
        function [attitude_deg] = CalculateAttitudeFromVelocityVectorDeg(velocityNED)

            [headingAngle_deg, pitchAngle_deg, bankAngle_deg] = FrameFunctions.CalculateAttitudeAnglesFromVelocityVectorDeg(velocityNED);

            attitude_deg = [headingAngle_deg, pitchAngle_deg, bankAngle_deg]';

        end

        %%
        function accelerationNED = CalculateAccelerationNED(attitude_deg, accelerationTBA)

            T = FrameFunctions.CalculateTransformationMatrixHeadingPitchBankDeg(attitude_deg(1), attitude_deg(2), attitude_deg(3));

            accelerationNED = T' * accelerationTBA;

            accelerationNED = MathFunctions.ZeroSmallValues(accelerationNED, 1e-6);

        end

        %%
        function accelerationTBA = CalculateAccelerationTBA(velocityNED, accelerationNED)

            [headingAngle_rad, pitchAngle_rad, bankAngle_rad] = FrameFunctions.CalculateAttitudeAnglesFromVelocityVectorRad(velocityNED);

            T = FrameFunctions.CalculateTransformationMatrixHeadingPitchBankRad(headingAngle_rad, pitchAngle_rad, bankAngle_rad);

            accelerationTBA = T * accelerationNED;

            accelerationTBA = MathFunctions.ZeroSmallValues(accelerationTBA, 1e-6);

        end

    end

end