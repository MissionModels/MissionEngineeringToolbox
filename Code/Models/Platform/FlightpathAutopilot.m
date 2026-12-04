classdef FlightpathAutopilot < handle

    properties

        flightpathData;
        flightpathDemand;

    end

    methods

        %%
        function Intialise(this, time_s)

        end

        %%
        function accelerationTBA = GetAccelerationTBA(this)

            accelerationTBA = zeros(3,1);

        end

    end 

end