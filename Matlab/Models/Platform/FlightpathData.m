classdef FlightpathData < handle

    properties

        platformId;
        platformName;

        simulationTime_s;

        positionLLA;
        positionNED;
        velocityNED;
        accelerationNED;
        accelerationTBA;
        attitudeAngles;
        attitudeRates;

    end

end