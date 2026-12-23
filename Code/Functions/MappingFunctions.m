classdef MappingFunctions

    methods (Static)

        %%
        function [latitude_rad, longitude_rad, altitude_m] = ConvertFlatEarthToLLARad(latitudeOrigin_rad, longitudeOrigin_rad, altitudeOrigin_m, positionNorth_m, positionEast_m, positionDown_m)

            R = PhysicalConstants.EarthRadiusEquatorial;
            f  = PhysicalConstants.EarthFlatteningFactor;

            u0 = latitudeOrigin_rad;
            l0 = longitudeOrigin_rad;

            dN = positionNorth_m;
            dE = positionEast_m;

            numerator   = 1 - (2*f - f^2);
            denominator = 1 - (2*f - f^2)*sin(u0)^2;

            Rn = R / sqrt(denominator);
            Rm = Rn * numerator / denominator;

            du = atan2(1, Rm)*dN;
            dl = atan2(1, (Rn*cos(u0)))*dE;

            u = u0 + du;
            l = l0 + dl;

            latitude_rad  = u;
            longitude_rad = l;
            altitude_m    = -positionDown_m - altitudeOrigin_m;

        end

        %%
        function [latitude_deg, longitude_deg, altitude_m] = ConvertFlatEarthToLLADeg(latitudeOrigin_deg, longitudeOrigin_deg, altitudeOrigin_m, positionNorth_m, positionEast_m, positionDown_m)

            latitudeOrigin_rad  = latitudeOrigin_deg  * pi/180;
            longitudeOrigin_rad = longitudeOrigin_deg * pi/180;

            [latitude_rad, longitude_rad, altitude_m] = MappingFunctions.ConvertFlatEarthToLLARad(latitudeOrigin_rad, longitudeOrigin_rad, altitudeOrigin_m, positionNorth_m, positionEast_m, positionDown_m);

            latitude_deg  = latitude_rad  * 180/pi;
            longitude_deg = longitude_rad * 180/pi;

        end

        %%
        function positionLLA = ConvertFlatEarthToLLA(positionNED)

            llaOrigin = SystemGlobals.llaOrigin.lla;

            [latitude_deg, longitude_deg, altitude_m] = MappingFunctions.ConvertFlatEarthToLLADeg(llaOrigin.latitude_deg, llaOrigin.longitude_deg, llaOrigin.altitude_m, positionNED(1), positionNED(2), positionNED(3));

            positionLLA = [latitude_deg, longitude_deg, altitude_m]';

        end

        %%
        function [positionNorth_m, positionEast_m, positionDown_m] = ConvertLLAToFlatEarthRad(latitudeOrigin_rad, longitudeOrigin_rad, altitudeOrigin_m, latitude_rad, longitude_rad, altitude_m)

            R = PhysicalConstants.EarthRadiusEquatorial;
            f  = PhysicalConstants.EarthFlatteningFactor;

            u0 = latitudeOrigin_rad;
            l0 = longitudeOrigin_rad;

            numerator   = 1 - (2*f - f^2);
            denominator = 1 - (2*f - f^2)*sin(u0)^2;

            Rn = R / sqrt(denominator);
            Rm = Rn * numerator / denominator;

            u = latitude_rad;
            l = longitude_rad;

            du = u - u0;
            dl = l - l0;

            dN = du / atan2(1, Rm);
            dE = dl / atan2(1, (Rn*cos(u0)));

            positionNorth_m = dN;
            positionEast_m  = dE;
            positionDown_m  = -(altitude_m - altitudeOrigin_m);

        end

        %%
        function [positionNorth_m, positionEast_m, positionDown_m] = ConvertLLAToFlatEarthDeg(latitudeOrigin_deg, longitudeOrigin_deg, altitudeOrigin_m, latitude_deg, longitude_deg, altitude_m)

            latitudeOrigin_rad  = latitudeOrigin_deg  * pi/180;
            longitudeOrigin_rad = longitudeOrigin_deg * pi/180;

            latitude_rad  = latitude_deg  * pi/180;
            longitude_rad = longitude_deg * pi/180;

            [positionNorth_m, positionEast_m, positionDown_m] = MappingFunctions.ConvertLLAToFlatEarthRad(latitudeOrigin_rad, longitudeOrigin_rad, altitudeOrigin_m, latitude_rad, longitude_rad, altitude_m);

        end

        %%
        function positionNED = ConvertLLAToFlatEarth(positionLLA)

            llaOrigin = SystemGlobals.llaOrigin.lla;

            [positionNorth_m, positionEast_m, positionDown_m] = MappingFunctions.ConvertLLAToFlatEarthDeg(llaOrigin.latitude_deg, llaOrigin.longitude_deg, llaOrigin.altitude_m, positionLLA(1), positionLLA(2), positionLLA(3));

            positionNED = [positionNorth_m, positionEast_m, positionDown_m]';

        end

    end

end