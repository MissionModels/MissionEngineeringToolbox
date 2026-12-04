classdef AngleFunctions < handle

    methods (Static)

        %%
        function az_rad = AzimuthDifference_rad(az1_rad, az2_rad)

            az_rad = az1_rad - az2_rad;

            az_rad = AngleFunctions.ConstrainAnglePlusMinusPI(az_rad);

        end

        %%
        function az_deg = AzimuthDifference_deg(az1_deg, az2_deg)

            az_deg = az1_deg - az2_deg;

            az_deg = AngleFunctions.ConstrainAnglePlusMinus180(az_deg);

        end

        %%
        function az_rad = AzimuthSum_rad(az1_rad, az2_rad)

            az_rad = az1_rad + az2_rad;

            az_rad = AngleFunctions.ConstrainAnglePlusMinusPI(az_rad);

        end

        %%
        function az_deg = AzimuthSum_deg(az1_deg, az2_deg)

            az_deg = az1_deg + az2_deg;

            az_deg = AngleFunctions.ConstrainAnglePlusMinus180(az_deg);

        end

        %%
        function az_rad = ConstrainAngle2PI(az_rad)

            az_rad = mod(az_rad, 2*pi);

        end

        %%
        function az_deg = ConstrainAngle360(az_deg)

            az_deg = mod(az_deg, 360);

        end

        %%
        function az_deg = ConstrainAngle360WithRounding(az_deg)

            az_deg = AngleFunctions.ConstrainAngle360(az_deg);

            az_deg = round(az_deg);

            az_deg = AngleFunctions.ConstrainAngle360(az_deg);

        end

        %%
        function az_rad = ConstrainAnglePlusMinusPI(az_rad)

            if (abs(az_rad) <= pi)
                return;
            end

            az_rad = az_rad + pi;

            az_rad = mod(az_rad, 2*pi);

            az_rad = az_rad - pi;

        end

        %%
        function az_deg = ConstrainAnglePlusMinus180(az_deg)

            if (abs(az_deg) <= 180)
                return;
            end

            az_deg = az_deg + 180;

            az_deg = mod(az_deg, 360);

            az_deg = az_deg - 180;

        end

    end

end