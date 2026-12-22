classdef TimeFunctions < handle

    methods (Static)

        %%
        function dateTime = GetSimulationDateTime(simulationTime_s)

            dateTimeOrigin = SystemGlobals.dateTimeOrigin.dateTime;

            dateTime = dateTimeOrigin + seconds(simulationTime_s);

        end

    end

end