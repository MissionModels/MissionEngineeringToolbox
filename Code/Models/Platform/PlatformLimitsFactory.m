classdef PlatformLimitsFactory

    methods (Static)

        %%
        function platformLimits = GetPlatformLimits(platformType)

            switch platformType

                case "Aircraft"
                    platformLimits = PlatformLimitsFactory.GetPlatformLimitsAircraft();

                otherwise
                    error("Platform type not supported: " + string(platformType));

            end
        end

        %%
        function p = GetPlatformLimitsAircraft()

            p = PlatformLimits();

            p.totalSpeedMax_ms          = 600.0; 

            p.axialAccelerationMax_g    = 30.0;
            p.lateralAccelerationMax_g  = 50.0;
            p.verticalAccelerationMax_g = 20.0;

            p.pitchAngleMax_deg         = 50.0;
            p.pitchAngleRateMax_degs    = 30.0;

            p.bankAngleMax_deg          = 70.0;
            p.bankAngleRateMax_degs     = 60.0;

        end

    end

end