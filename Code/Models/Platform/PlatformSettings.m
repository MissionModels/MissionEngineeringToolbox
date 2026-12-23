classdef PlatformSettings < handle

    properties

        platformId;
        platformName;
        platformType;

        initialPositionLLA;
        initialPositionNED;
        initialVelocityNED;

        altitude_m;
        altitude_ft;
        altitude_FL;

        totalSpeed_ms;
        headingAngle_deg;
        pitchAngle_deg;

        platformIcon;
        platformColor;

    end

    methods

        %%
        function this = PlatformSettings()

            this.platformId   = 0;
            this.platformName = "Undefined";
            this.platformType = PlatformType.Undefined;

            this.initialPositionLLA = zeros(3,1);
            this.initialPositionNED = zeros(3,1);
            this.initialVelocityNED = zeros(3,1);

            this.altitude_m  = 0;
            this.altitude_ft = 0;
            this.altitude_FL = 0;

            this.totalSpeed_ms    = 0;
            this.headingAngle_deg = 0;
            this.pitchAngle_deg   = 0;

            this.platformIcon  = "Undefined";
            this.platformColor = "Undefined"; 

        end

        %%
        function UpdateSettings(this)

            if (all(this.altitude_m))
                this.SetAltitude();
            elseif (all(this.altitude_ft))
                this.altitude_m = this.altitude_ft * PhysicalConstants.FT_TO_M;
                this.SetAltitude();
            elseif (all(this.altitude_FL))
                this.altitude_m = MathFunctions.GetAltitudeInFeetFromFlightLevel(this.altitude_FL) * PhysicalConstants.FT_TO_M;
                this.SetAltitude();
            end

            if (all(this.initialPositionLLA))
                this.initialPositionNED = MappingFunctions.ConvertLLAToFlatEarth(this.initialPositionLLA);
                this.altitude_m         = this.initialPositionLLA(3);
            elseif (all(this.initialPositionNED))
                this.initialPositionLLA = MappingFunctions.ConvertFlatEarthToLLA(this.initialPositionNED);
                this.altitude_m         = -this.initialPositionNED(3);
            else
                error('Must specify initialPositionLLA or initialPositionNED');
            end

            if (all(this.initialVelocityNED))

                polars = CoordinateFunctions.CartesiansToPolarsDeg(this.initialVelocityNED);

                this.totalSpeed_ms    = polars(1);
                this.headingAngle_deg = polars(2);
                this.pitchAngle_deg   = polars(3);
                
            elseif (all(this.totalSpeed_ms))

                this.initialVelocityNED = CoordinateFunctions.PolarsToCartesiansDeg([this.totalSpeed_ms, this.headingAngle_deg, this.pitchAngle_deg]);

            else
                error('Must specify either initialVelocityNED or totalSpeed_ms/headingAngle_deg/pitchAngle_deg');
            end

            this.SetAltitude();

        end

        %%
        function SetAltitude(this)

            this.initialPositionLLA(3) =  this.altitude_m;
            this.initialPositionNED(3) = -this.altitude_m;

            this.altitude_ft = this.altitude_m * PhysicalConstants.M_TO_FT;
            this.altitude_FL = MathFunctions.GetFlightLevelFromAltitudeInFeet(this.altitude_ft);

        end

    end

end