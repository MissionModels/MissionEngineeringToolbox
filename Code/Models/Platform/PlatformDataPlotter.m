classdef PlatformDataPlotter < handle

    properties

        simulationName;
        platformData;

    end

    properties

        numberOfPlatforms;
        displayNames;

    end

    methods

        %%
        function this = PlatformDataPlotter()

        end

        %%
        function PlotData(this, figureNumberOffset)

            %%
            this.numberOfPlatforms = numel(this.platformData);

            this.displayNames = this.GetDisplayNames();

            %% Plan Views
            this.PlotPlanViewLLA                  (figureNumberOffset +  1);
            this.PlotPlanViewNED_m                (figureNumberOffset +  2);

            %% Data vs Time
            this.PlotPositionLLAVsTime            (figureNumberOffset + 11);
            this.PlotPositionNEDVsTime            (figureNumberOffset + 12);
            this.PlotVelocityNEDVsTime            (figureNumberOffset + 13);
            this.PlotSpeedVsTime                  (figureNumberOffset + 14);
            this.PlotAccelerationNEDVsTime        (figureNumberOffset + 15);
            this.PlotAccelerationTBAVsTime        (figureNumberOffset + 16);
            this.PlotAttitudeAnglesVsTime         (figureNumberOffset + 17);
            this.PlotAttitudeRatesVsTime          (figureNumberOffset + 18);

            this.PlotAutopilotAngleDemandsVsTime  (figureNumberOffset + 21);
            this.PlotAutopilotAltitudeDemandVsTime(figureNumberOffset + 22);
            this.PlotAutopilotSpeedDemandVsTime   (figureNumberOffset + 23);

            this.PlotRangeToGoVsTime              (figureNumberOffset + 31);

            %% Data vs Date Time
            this.PlotPositionLLAVsDateTime        (figureNumberOffset + 101);

            this.PlotRangeToGoVsDateTime          (figureNumberOffset + 131);

            %% Link the x-axes across the subplots in each figure
            %%PlotFunctions.LinkAxes();

            %% Show the Plan View
            drawnow;
            PlotFunctions.Figure(figureNumberOffset +  1);

        end

        %%
        function displayNames = GetDisplayNames(this)

            displayNames = cell(this.numberOfPlatforms, 1);

            for i=1:this.numberOfPlatforms

                platformName = this.platformData{i}.platformSettings.platformName;

                displayNames{i} = platformName;

            end

        end

        %%
        function PlotPlanViewLLA(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Map View');

            PlotFunctions.TiledLayout(1, 1);
            
            %%
            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                geoplot(data.Latitude_deg, data.Longitude_deg, 'DisplayName', displayName);

                hold on;

            end

            geobasemap('satellite');

            title([this.simulationName, 'Map View']);

            legend('show');

        end

        %%
        function PlotPlanViewNED_m(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Plan View - m');

            PlotFunctions.TiledLayout(1, 1, this.simulationName);

            %%
            this.Plot('PositionEast_m', 'PositionNorth_m', 'Position East (m)', 'Position North (m)', 'Plan View - NED');

        end

        %%
        function PlotPositionLLAVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Position LLA Vs Time');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'Latitude_deg' , 'Time (s)', 'Latitude (deg)' , 'Latitude');
            this.Plot('SimulationTime_s', 'Longitude_deg', 'Time (s)', 'Longitude (deg)', 'Longitude');
            this.Plot('SimulationTime_s', 'Altitude_m'   , 'Time (s)', 'Altitude (m)'   , 'Altitude');

        end

        %%
        function PlotPositionNEDVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Position NED Vs Time');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'PositionNorth_m', 'Time (s)', 'Position North (m)', 'Position North');
            this.Plot('SimulationTime_s', 'PositionEast_m' , 'Time (s)', 'Position East (m)' , 'Position East');
            this.Plot('SimulationTime_s', 'PositionDown_m' , 'Time (s)', 'Position Down (m)' , 'Position Down');

        end

        %%
        function PlotVelocityNEDVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Velocity NED Vs Time - m/s');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'VelocityNorth_ms', 'Time (s)', 'Velocity North (m/s)', 'Velocity North');
            this.Plot('SimulationTime_s', 'VelocityEast_ms' , 'Time (s)', 'Velocity East (m/s)' , 'Velocity East');
            this.Plot('SimulationTime_s', 'VelocityDown_ms' , 'Time (s)', 'Velocity Down (m/s)' , 'Velocity Down');

        end

        %%
        function PlotSpeedVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Speed Vs Time - m/s');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'TotalSpeed_ms'   , 'Time (s)', 'Total Speed (m/s)'    , 'Total Speed');
            this.Plot('SimulationTime_s', 'GroundSpeed_ms'  , 'Time (s)', 'Ground Speed (m/s)'   , 'Ground Speed');
            this.Plot('SimulationTime_s', 'VerticalSpeed_ms', 'Time (s)', 'Vertical Speed (m/s)' , 'Vertical Speed');

        end

        %%
        function PlotAccelerationNEDVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Acceleration NED Vs Time - m/s/s');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'AccelerationNorth_ms2', 'Time (s)', 'Acceleration North (m/s/s)', 'Acceleration North');
            this.Plot('SimulationTime_s', 'AccelerationEast_ms2' , 'Time (s)', 'Acceleration East (m/s/s)' , 'Acceleration East');
            this.Plot('SimulationTime_s', 'AccelerationDown_ms2' , 'Time (s)', 'Acceleration Down (m/s/s)' , 'Acceleration Down');

        end

        %%
        function PlotAccelerationTBAVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Acceleration TBA Vs Time - m/s/s');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'AccelerationAxial_ms2'   , 'Time (s)', 'Acceleration Axial (m/s/s)'   , 'Acceleration Axial');
            this.Plot('SimulationTime_s', 'AccelerationLateral_ms2' , 'Time (s)', 'Acceleration Lateral (m/s/s)' , 'Acceleration Lateral');
            this.Plot('SimulationTime_s', 'AccelerationVertical_ms2', 'Time (s)', 'Acceleration Vertical (m/s/s)', 'Acceleration Vertical');

        end

        %%
        function PlotAttitudeAnglesVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Attitude Angles Vs Time');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'HeadingAngle_deg', 'Time (s)', 'Heading Angle (deg)', 'Heading Angle');
            this.Plot('SimulationTime_s', 'PitchAngle_deg'  , 'Time (s)', 'Pitch Angle (deg)'  , 'Pitch Angle');
            this.Plot('SimulationTime_s', 'BankAngle_deg'   , 'Time (s)', 'Bank Angle (deg)'   , 'Bank Angle');

        end

        %%
        function PlotAttitudeRatesVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Attitude Rates Vs Time');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'HeadingRate_degs', 'Time (s)', 'Heading Rate (deg/s)', 'Heading Rate');
            this.Plot('SimulationTime_s', 'PitchRate_degs'  , 'Time (s)', 'Pitch Rate (deg/s)'  , 'Pitch Rate');
            this.Plot('SimulationTime_s', 'BankRate_degs'   , 'Time (s)', 'Bank Rate (deg/s)'   , 'Bank Rate');

        end

        %%
        function PlotAutopilotAngleDemandsVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Autopilot Angle Demands Vs Time');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.PlotDemand('SimulationTime_s', 'HeadingAngle_deg', 'HeadingAngleDemand_deg', 'Time (s)', 'Heading Angle (deg)', 'Heading Angle');
            this.PlotDemand('SimulationTime_s', 'PitchAngle_deg'  , 'PitchAngleDemand_deg'  , 'Time (s)', 'Pitch Angle (deg)'  , 'Pitch Angle');
            this.PlotDemand('SimulationTime_s', 'BankAngle_deg'   , 'BankAngleDemand_deg'   , 'Time (s)', 'Bank Angle (deg)'   , 'Bank Angle');

        end

        %%
        function PlotAutopilotAltitudeDemandVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Autopilot Altitude Demands Vs Time');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.PlotDemand('SimulationTime_s', 'Altitude_m' , 'AltitudeDemand_m' , 'Time (s)', 'Altitude (m)' , 'Altitude (m)');
            axis([-inf,inf,0,inf]);

            this.PlotDemand('SimulationTime_s', 'Altitude_ft', 'AltitudeDemand_ft', 'Time (s)', 'Altitude (ft)', 'Altitude (ft)');
            axis([-inf,inf,0,inf]);

            this.PlotDemand('SimulationTime_s', 'Altitude_FL', 'AltitudeDemand_FL', 'Time (s)', 'Altitude (FL)', 'Altitude (Flight Level)');
            axis([-inf,inf,0,inf]);

        end

        %%
        function PlotAutopilotSpeedDemandVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Autopilot Speed Demands Vs Time');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.PlotDemand('SimulationTime_s', 'TotalSpeed_ms' , 'TotalSpeedDemand_ms' , 'Time (s)', 'Total Speed (m/s)', 'Total Speed (m/s)');
            this.PlotDemand('SimulationTime_s', 'TotalSpeed_kph', 'TotalSpeedDemand_kph', 'Time (s)', 'Total Speed (kph)', 'Total Speed (kph)');
            this.PlotDemand('SimulationTime_s', 'TotalSpeed_kts', 'TotalSpeedDemand_kts', 'Time (s)', 'Total Speed (kts)', 'Total Speed (kts)');

        end

        %%
        function PlotRangeToGoVsTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Range To Go Vs Time');

            PlotFunctions.TiledLayout(2, 1, this.simulationName);

            %%
            this.Plot('SimulationTime_s', 'RangeToGo_m', 'Time (s)', 'Range To Go (m)', 'Range To Go');
            this.Plot('SimulationTime_s', 'TimeToGo_s' , 'Time (s)', 'Time To Go (s)' , 'Time To Go');

        end

    end

    methods

        %%
        function PlotPositionLLAVsDateTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Position LLA Vs DateTime');

            PlotFunctions.TiledLayout(3, 1, this.simulationName);

            %%
            this.Plot('SimulationDateTime_UTC', 'Latitude_deg' , 'Date Time', 'Latitude (deg)' , 'Latitude');
            this.Plot('SimulationDateTime_UTC', 'Longitude_deg', 'Date Time', 'Longitude (deg)', 'Longitude');
            this.Plot('SimulationDateTime_UTC', 'Altitude_m'   , 'Date Time', 'Altitude (m)'   , 'Altitude');

        end

        %%
        function PlotRangeToGoVsDateTime(this, figureNumber)

            %%
            PlotFunctions.Figure(figureNumber, 'Range To Go Vs DateTime');

            PlotFunctions.TiledLayout(2, 1, this.simulationName);

            %%
            this.Plot('SimulationDateTime_UTC', 'RangeToGo_m', 'Date Time', 'Range To Go (m)', 'Range To Go');
            this.Plot('SimulationDateTime_UTC', 'TimeToGo_s' , 'Date Time', 'Time To Go (s)' , 'Time To Go');

        end

    end

    methods

        %%
        function Plot(this, xName, yName, xLabel, yLabel, titleString)

            %%
            PlotFunctions.NextTile();

            %%
            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                xData = data.(xName);
                yData = data.(yName);

                plot(xData, yData, 'DisplayName', displayName);

            end

            xlabel(xLabel);
            ylabel(yLabel);
            title(titleString);

            PlotFunctions.SetNumberFormatForFigure();

            legend('show');

        end

        %%
        function PlotDemand(this, xName, yName1, yName2, xLabel, yLabel, titleString)

            %%
            PlotFunctions.NextTile();

            %%
            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                displayNameDemand = displayName + " : Demand";

                xData = data.(xName);
                yData1 = data.(yName1);
                yData2 = data.(yName2);

                plot(xData, yData1, 'DisplayName', displayName);

                PlotFunctions.ColorOrderStepBack();

                plot(xData, yData2, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            end

            xlabel(xLabel);
            ylabel(yLabel);
            title(titleString);

            PlotFunctions.SetNumberFormatForFigure();

            legend('show');

        end

    end

end