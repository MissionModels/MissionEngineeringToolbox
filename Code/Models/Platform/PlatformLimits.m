classdef PlatformLimits < handle

    properties
        
        totalSpeedMax_ms;
        
        axialAccelerationMax_g;
        lateralAccelerationMax_g;
        verticalAccelerationMax_g;

        pitchAngleMax_deg;
        pitchAngleRateMax_degs;

        bankAngleMax_deg;
        bankAngleRateMax_degs;

    end

    methods

        %%
        function this = PlatformLimits()

        end

    end

end