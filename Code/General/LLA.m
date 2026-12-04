classdef LLA < handle

    properties

        latitude_deg;
        longitude_deg;
        altitude_m;

    end

    methods

        %%
        function this = LLA(latitude_deg, longitude_deg, altitude_m)

            if (nargin < 3)
                altitude_m = 0.0;
            end

            if (nargin < 2)
                longitude_deg = 0.0;
            end

            if (nargin < 1)
                latitude_deg = 0.0;
            end
            
            this.latitude_deg  = latitude_deg;
            this.longitude_deg = longitude_deg;
            this.altitude_m    = altitude_m;

        end

    end

end