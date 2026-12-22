classdef PlatformDataPlotter < handle

    properties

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

            this.numberOfPlatforms = numel(this.platformData);

            this.displayNames = this.GetDisplayNames();
            
            % this.PlotPlanViewLLA                  (figureNumberOffset +  1);
            % this.PlotPlanViewNED_m                (figureNumberOffset +  2);

            this.PlotPositionLLAVsTime            (figureNumberOffset + 11);
            % this.PlotPositionNEDVsTime            (figureNumberOffset + 12);
            % this.PlotAccelerationNEDVsTime        (figureNumberOffset + 13);
            % this.PlotAccelerationTBAVsTime        (figureNumberOffset + 14);
            % this.PlotAttitudeAnglesVsTime         (figureNumberOffset + 15);
            % this.PlotAttitudeRatesVsTime          (figureNumberOffset + 16);
            % 
            % this.PlotAutopilotAngleDemandsVsTime  (figureNumberOffset + 21);
            % this.PlotAutopilotAltitudeDemandVsTime(figureNumberOffset + 22);
            % this.PlotAutopilotSpeedDemandVsTime   (figureNumberOffset + 23);
            % 
            % this.PlotRangeToGoVsTime              (figureNumberOffset + 31);

            this.PlotPositionLLAVsDateTime        (figureNumberOffset + 101);

            %%PlotFunctions.ShowLegends();
            %%PlotFunctions.LinkAxes();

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

            PlotFunctions.Figure(figureNumber, 'Plan View - LLA');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotPlanViewLLASingle(data, displayName);

                hold on;

            end

            geobasemap('satellite');

            legend;

            title('Plan View - LLA');

        end

        %%
        function PlotPlanViewLLASingle(this, data, displayName)

            geoplot(data.Latitude_deg, data.Longitude_deg, 'DisplayName', displayName);

        end

        %%
        function PlotPlanViewNED_m(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Plan View - NED - m');

            subplot(1,1,1);
            hold on;
            grid on;

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotPlanViewNEDSingle_m(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

            xlabel('Position East (m)');
            ylabel('Position North (m)');
            title('Plan View - NED');

        end

        %%
        function PlotPlanViewNEDSingle_m(this, data, displayName)

            plot(data.PositionEast_m, data.PositionNorth_m, 'DisplayName', displayName);

        end

        %%
        function PlotPositionLLAVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Position LLA Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotPositionLLAVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotPositionLLAVsTimeSingle(this, data, displayName)

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.Latitude_deg, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Latitude (deg)');
            title('Latitude vs Time');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.Longitude_deg, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Longitude (deg)');
            title('Longitude vs Time');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.Altitude_m, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Altitude (m)');
            title('Altitude vs Time');

        end

        %%
        function PlotPositionNEDVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Position NED Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotPositionNEDVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotPositionNEDVsTimeSingle(this, data, displayName)

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.PositionNorth_m, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Position North (m)');
            title('Position North vs Time');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.PositionEast_m, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Position East (deg)');
            title('Position East vs Time');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.PositionDown_m, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Position Down (m)');
            title('Position Down vs Time');

        end

        %%
        function PlotAccelerationNEDVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Acceleration NED Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotAccelerationNEDVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotAccelerationNEDVsTimeSingle(this, data, displayName)

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.AccelerationNorth_ms2, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Acceleration North (m/s/s)');
            title('Acceleration North vs Time');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.AccelerationEast_ms2, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Acceleration East (m/s/s)');
            title('Acceleration East vs Time');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.AccelerationDown_ms2, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Acceleration Down (m/s/s)');
            title('Acceleration Down vs Time');

        end

        %%
        function PlotAccelerationTBAVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Acceleration TBA Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotAccelerationTBAVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotAccelerationTBAVsTimeSingle(this, data, displayName)

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.AccelerationAxial_ms2, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Acceleration Axial (m/s/s)');
            title('Acceleration Axial vs Time');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.AccelerationLateral_ms2, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Acceleration Lateral (m/s/s)');
            title('Acceleration Lateral vs Time');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.AccelerationVertical_ms2, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Acceleration Vertical (m/s/s)');
            title('Acceleration Vertical vs Time');

        end

        %%
        function PlotAttitudeAnglesVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Attitude Angles Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotAttitudeAnglesVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotAttitudeAnglesVsTimeSingle(this, data, displayName)

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.HeadingAngle_deg, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Heading Angle (deg)');
            title('Heading Angle vs Time');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.PitchAngle_deg, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Pitch Angle (deg)');
            title('Pitch Angle vs Time');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.BankAngle_deg, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Bank Angle (m)');
            title('Bank Angle vs Time');


        end

        %%
        function PlotAttitudeRatesVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Attitude Rates Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotAttitudeRatesVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotAttitudeRatesVsTimeSingle(this, data, displayName)

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.HeadingRate_degs, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Heading Rate (deg/s)');
            title('Heading Rate vs Time');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.PitchRate_degs, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Pitch Rate (deg)');
            title('Pitch Rate vs Time');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.BankRate_degs, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Bank Rate (m)');
            title('Bank Rate vs Time');


        end

        %%
        function PlotAutopilotAngleDemandsVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Autopilot Angle Demands Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotAutopilotAngleDemandsVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotAutopilotAngleDemandsVsTimeSingle(this, data, displayName)

            displayNameDemand = displayName + " : Demand";

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.HeadingAngle_deg      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.HeadingAngleDemand_deg, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Heading Angle (deg)');
            title('Heading Angle vs Time');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.PitchAngle_deg      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.PitchAngleDemand_deg, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Pitch Angle (deg)');
            title('Pitch Angle vs Time');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.BankAngle_deg      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.BankAngleDemand_deg, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Bank Angle (deg)');
            title('Bank Angle vs Time');

        end

        %%
        function PlotAutopilotAltitudeDemandVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Autopilot Altitude Demand Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotAutopilotAltitudeDemandVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotAutopilotAltitudeDemandVsTimeSingle(this, data, displayName)

            displayNameDemand = displayName + " : Demand";

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.Altitude_m      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.AltitudeDemand_m, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Altitude (m)');
            title('Altitude vs Time - m');

            axis([-inf,inf,0,inf]);

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.Altitude_ft      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.AltitudeDemand_ft, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Altitude (ft)');
            title('Altitude vs Time - ft');

            axis([-inf,inf,0,inf]);

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.Altitude_FL      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.AltitudeDemand_FL, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Altitude (Flight Level)');
            title('Altitude vs Time - Flight Level');

            axis([-inf,inf,0,inf]);

        end

        %%
        function PlotAutopilotSpeedDemandVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Autopilot Speed Demand Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotAutopilotSpeedDemandVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotAutopilotSpeedDemandVsTimeSingle(this, data, displayName)

            displayNameDemand = displayName + " : Demand";

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.TotalSpeed_ms      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.TotalSpeedDemand_ms, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Total Speed (m/s)');
            title('Total Speed vs Time - m/s');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.TotalSpeed_kph      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.TotalSpeedDemand_kph, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Total Speed (km/h)');
            title('Total Speed vs Time - kph');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.TotalSpeed_kts      , 'DisplayName', displayName);

            PlotFunctions.ColorOrderStepBack();

            plot(data.SimulationTime_s, data.TotalSpeedDemand_kts, 'DisplayName', displayNameDemand, 'LineStyle', '--');

            xlabel('Time (s)');
            ylabel('Total Speed (kts)');
            title('Total Speed vs Time - knots');

        end

        %%
        function PlotRangeToGoVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Range To Go Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotRangeToGoVsTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotRangeToGoVsTimeSingle(this, data, displayName)

            %%
            subplot(2,1,1);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.RangeToGo_m, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Range To Go (m)');
            title('Range To Go vs Time');

            %%
            subplot(2,1,2);
            hold on;
            grid on;

            plot(data.SimulationTime_s, data.TimeToGo_s, 'DisplayName', displayName);

            xlabel('Time (s)');
            ylabel('Time To Go (m)');
            title('Time To Go vs Time');

        end

    end

    methods

        %%
        function PlotPositionLLAVsDateTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, 'Position LLA Vs Time');

            for i=1:this.numberOfPlatforms

                data        = this.platformData{i}.platformDataTable;
                displayName = this.displayNames{i};

                this.PlotPositionLLAVsDateTimeSingle(data, displayName);

            end

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotPositionLLAVsDateTimeSingle(this, data, displayName)

            %%
            subplot(3,1,1);
            hold on;
            grid on;

            plot(data.SimulationDateTime_UTC, data.Latitude_deg, 'DisplayName', displayName);

            xlabel('Date Time');
            ylabel('Latitude (deg)');
            title('Latitude vs Time');

            %%
            subplot(3,1,2);
            hold on;
            grid on;

            plot(data.SimulationDateTime_UTC, data.Longitude_deg, 'DisplayName', displayName);

            xlabel('Date Time');
            ylabel('Longitude (deg)');
            title('Longitude vs Time');

            %%
            subplot(3,1,3);
            hold on;
            grid on;

            plot(data.SimulationDateTime_UTC, data.Altitude_m, 'DisplayName', displayName);

            xlabel('Date Time');
            ylabel('Altitude (m)');
            title('Altitude vs Time');

        end

    end

end