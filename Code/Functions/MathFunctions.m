classdef MathFunctions < handle

    methods (Static)

        %%
        function result = ZeroSmallValues(value, threshold)

            result = value;
    
            indices = abs(value) < threshold;
    
            result(indices) = 0.0;

        end

        %%
        function value = GetTotalSpeed(vx, vy, vz)

            value = sqrt(vx * vx + vy * vy + vz * vz);

        end

        %%
        function value = GetGroundSpeed(vx, vy)

            value = sqrt(vx * vx + vy * vy);

        end

        %%
        function value = GetFlightLevelFromAltitudeInFeet(altitude_ft)

            value = round(altitude_ft / 100.0);

        end

        %%
        function value = GetAltitudeInFeetFromFlightLevel(altitude_FL)

            value = altitude_FL * 100.0;

        end

        %%
        function y = GetModValue(x, index)

            nValues = numel(x);

            modIndex = mod(index-1, nValues) + 1;

            y = x(modIndex);

        end

    end

end