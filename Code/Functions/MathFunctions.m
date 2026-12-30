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

        %%
        function [x, y] = GeneratePlotDataFromStartEndArrays(x1, x2, y1, y2, isUseNaN, dx)

            if (nargin < 5)
                isUseNaN = false;
            end

            if (nargin < 6)
                dx = 1.0e-9;
            end

            x0 = x1 - dx;
            x3 = x2 + dx;

            if (isUseNaN)
                y0 = nan(size(y1));
                y3 = nan(size(y1));
            else
                y0 = zeros(size(y1));
                y3 = zeros(size(y1));
            end

            x = [x0, x1, x2, x3]';
            y = [y0, y1, y2, y3]';

            x = x(:);
            y = y(:);

        end

    end

end