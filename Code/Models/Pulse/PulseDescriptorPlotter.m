classdef PulseDescriptorPlotter < handle

    properties

        pulseEmitter;
        pulseDescriptorTable;

    end

    properties

        displayName;

    end

    methods

        %%
        function PlotData(this, figureNumberOffset)

            if (isempty(this.displayName))
                this.displayName = this.pulseEmitter.emitterName;
            end

            this.PlotPulsePowerVsPulseId    (figureNumberOffset + 11);
            this.PlotPulseFrequencyVsPulseId(figureNumberOffset + 12);

            this.PlotPulsePowerVsTime       (figureNumberOffset + 21);
            this.PlotPulseFrequencyTime     (figureNumberOffset + 22);

            PlotFunctions.ShowLegends();
            PlotFunctions.LinkAxes();

        end

        %%
        function PlotPulsePowerVsPulseId(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Pulse Power Vs Pulse Id");

            PlotFunctions.TiledLayout(1, 1, "");

            PlotFunctions.NextTile(1);

            xData = this.pulseDescriptorTable.PulseId;
            yData = this.pulseDescriptorTable.PulsePower_W;

            stem(xData, yData, "DisplayName", this.displayName);

            xlabel("Pulse Id");
            ylabel("Pulse Power (W)");
            title("Pulse Power vs Pulse Id");

        end

        %%
        function PlotPulseFrequencyVsPulseId(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Pulse Frequency Vs Pulse Id");

            PlotFunctions.TiledLayout(1, 1, "");

            PlotFunctions.NextTile(1);

            xData = this.pulseDescriptorTable.PulseId;
            yData = this.pulseDescriptorTable.PulseFrequencyCentre_Hz / 1.0e6;

            stem(xData, yData, "DisplayName", this.displayName);

            xlabel("Pulse Id");
            ylabel("Pulse Centre Frequency (MHz)");
            title("Pulse Centre Frequency vs Pulse Id");

        end

        %%
        function PlotPulsePowerVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Pulse Power Vs Time");

            PlotFunctions.TiledLayout(1, 1, "");

            PlotFunctions.NextTile(1);

            x1 = this.pulseDescriptorTable.PulseStartTime_s;
            x2 = this.pulseDescriptorTable.PulseEndTime_s;

            y1 = this.pulseDescriptorTable.PulsePower_W;
            y2 = this.pulseDescriptorTable.PulsePower_W;

            [xData, yData] = MathFunctions.GeneratePlotDataFromStartEndArrays(x1, x2, y1, y2, false);

            plot(xData, yData, "DisplayName", this.displayName);

            xlabel("Time (s)");
            ylabel("Pulse Power (W)");
            title("Pulse Power vs Time");

        end

        %%
        function PlotPulseFrequencyTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Pulse Frequency Vs Time");

            PlotFunctions.TiledLayout(1, 1, "");

            PlotFunctions.NextTile(1);

            x1 = this.pulseDescriptorTable.PulseStartTime_s;
            x2 = this.pulseDescriptorTable.PulseEndTime_s;

            y1 = this.pulseDescriptorTable.PulseFrequencyStart_Hz;
            y2 = this.pulseDescriptorTable.PulseFrequencyEnd_Hz;

            [xData, yData] = MathFunctions.GeneratePlotDataFromStartEndArrays(x1, x2, y1, y2, true);

            yData = yData / 1.0e6;

            plot(xData, yData, "DisplayName", this.displayName);

            xlabel("Time (s)");
            ylabel("Pulse Frequency (MHz)");
            title("Pulse Frequency vs Time");

        end

    end

end