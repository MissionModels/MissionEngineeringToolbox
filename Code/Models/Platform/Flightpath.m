classdef Flightpath < handle

    properties

        platformSettings;

        llaOrigin;

    end

    properties

        flightpathData;
        flightpathAutopilot;

    end

    methods

        %%
        function Initialise(this, time_s)

            this.InitialiseFlightpathData(time_s);
            this.InitialiseFlightpathAutopilot();

        end

        %%
        function InitialiseFlightpathData(this, time_s)

            this.flightpathData = FlightpathData();

            ps = this.platformSettings;
            fd = this.flightpathData;

            fd.platformId       = ps.platformId;
            fd.platformName     = ps.platformName;
            fd.simulationTime_s = time_s;
            fd.positionNED      = ps.initialPositionNED;
            fd.velocityNED      = ps.initialVelocityNED;
            fd.accelerationNED  = zeros(3,1);
            fd.accelerationTBA  = zeros(3,1);
            fd.attitudeAngles   = FrameFunctions.CalculateAttitudeFromVelocityVectorDeg(fd.velocityNED);
            fd.attitudeRates    = zeros(3,1);
            fd.positionLLA      = MappingFunctions.ConvertFlatEarthToLLA(this.llaOrigin, fd.positionNED);

        end

        %%
        function InitialiseFlightpathAutopilot(this)

            this.flightpathAutopilot = FlightpathAutopilot();

            this.flightpathAutopilot.flightpathData = this.flightpathData;

        end

        %%
        function Update(this, time_s)

            fd = this.flightpathData;

            dt = time_s - fd.simulationTime_s;

            accelerationTBA = this.flightpathAutopilot.GetAccelerationTBA();
            accelerationNED = FrameFunctions.CalculateAccelerationNED(fd.attitudeAngles, accelerationTBA);

            velocityNED = fd.velocityNED + accelerationNED * dt;
            positionNED = fd.positionNED + velocityNED * dt;

            attitudeAngles    = FrameFunctions.CalculateAttitudeFromVelocityVectorDeg(velocityNED);
            attitudeAngles(3) = this.GetBankAngle(accelerationTBA);

            attitudeRates = this.CalculateAttitudeRates(attitudeAngles, fd.attitudeAngles, dt);

            fd.simulationTime_s = time_s;       
            fd.positionNED      = positionNED;
            fd.velocityNED      = velocityNED;
            fd.accelerationTBA  = accelerationTBA;
            fd.accelerationNED  = accelerationNED;
            fd.attitudeAngles   = attitudeAngles;
            fd.attitudeRates    = attitudeRates;
            fd.positionLLA      = MappingFunctions.ConvertFlatEarthToLLA(this.llaOrigin, fd.positionNED);

        end

        %%
        function Finalise(this, time_s)

        end

    end

    methods

        %%
        function attitudeRates = CalculateAttitudeRates(this, attitudeAngles_old, attitudeAngles_new, dt)

            if (dt == 0.0)
                attitudeRates = zeros(3,1);
                return;
            end

            attitudeRates = (attitudeAngles_new - attitudeAngles_old) / dt;

        end

        %%
        function bankAngle_deg = GetBankAngle(this, accelerationTBA)

            bankAngle_deg = 0.0;

        end

    end

end