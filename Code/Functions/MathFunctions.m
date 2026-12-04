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

    end

end