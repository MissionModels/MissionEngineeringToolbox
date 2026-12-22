classdef SimulationSettings < handle

    properties

        simulationName;

        dateTimeOrigin;

        latitudeOrigin_deg;
        longitudeOrigin_deg;

        timeStart_s;
        timeEnd_s;

        timeStepPlatform_s;
        timeStepFlightpath_s;

        displayTimeStep_s;

    end

end