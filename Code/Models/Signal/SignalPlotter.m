classdef SignalPlotter < handle

    properties

        signal;

        weakDataThreshold_dB;

    end

    methods

        %%
        function this = SignalPlotter()
            
            this.weakDataThreshold_dB = 0.0; 

        end

        %%
        function PlotSignal(this, figureNumberOffset)

            this.PlotIQVsSampleNumber           (figureNumberOffset + 11);

            this.PlotIQVsTime                   (figureNumberOffset + 21);
            this.PlotMagnitudePhaseVsTime       (figureNumberOffset + 22);
            this.PlotMagnitudePhaseCleanedVsTime(figureNumberOffset + 23);
            this.PlotPowerVsTime                (figureNumberOffset + 24);

            this.PlotInstantaneousFrequencyIFVsTime       (figureNumberOffset + 31);
            this.PlotInstantaneousFrequencyRFVsTime       (figureNumberOffset + 32);
            this.PlotInstantaneousFrequencyIFCleanedVsTime(figureNumberOffset + 33);
            this.PlotInstantaneousFrequencyRFCleanedVsTime(figureNumberOffset + 34);

            this.PlotSpectrogram(figureNumberOffset + 41);

            PlotFunctions.ShowLegends();
            PlotFunctions.LinkAxes();

        end

        %%
        function PlotIQVsSampleNumber(this, figureNumber)

            n = 0:this.signal.numberOfSamples-1;

            PlotFunctions.Figure(figureNumber, "IQ vs Sample Number");

            PlotFunctions.TiledLayout(2, 1, "IQ vs Sample Rate");

            PlotFunctions.NextTile(1);
 
            plot(n, this.signal.I, "DisplayName", this.signal.signalName);

            xlabel("Sample Number");
            ylabel("I");

            PlotFunctions.NextTile(2);

            plot(n, this.signal.Q, "DisplayName", this.signal.signalName);

            xlabel("Sample Number");
            ylabel("Q");

            PlotFunctions.SetNumberFormatForFigure();

        end

        %%
        function PlotIQVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "IQ vs Time");

            PlotFunctions.TiledLayout(2, 1, "IQ vs Time");

            PlotFunctions.NextTile(1);
            hold on; 
            grid on;

            plot(this.signal.t, this.signal.I, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("I");

            PlotFunctions.NextTile(2);
            hold on; 
            grid on;

            plot(this.signal.t, this.signal.Q, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Q");

        end

        %%
        function PlotMagnitudePhaseVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Magnitude / Phase vs Time");

            PlotFunctions.TiledLayout(2, 1, "Magnitude / Phase vs Time");

            PlotFunctions.NextTile(1);

            plot(this.signal.t, this.signal.magnitude, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Magnitude");

            PlotFunctions.NextTile(2);

            plot(this.signal.t, this.signal.phase, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Phase");

        end

        %%
        function PlotMagnitudePhaseCleanedVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Magnitude / Phase Cleaned vs Time");

            PlotFunctions.TiledLayout(2, 1, "Magnitude / Phase Cleaned vs Time");

            PlotFunctions.NextTile(1);

            plot(this.signal.t, this.signal.magnitude, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Magnitude");

            PlotFunctions.NextTile(2);

            yData = this.signal.GetPhaseCleaned(this.weakDataThreshold_dB);

            plot(this.signal.t, yData, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Phase");

        end

        %%
        function PlotPowerVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Power vs Time");

            PlotFunctions.TiledLayout(2, 1, "Power vs Time");

            PlotFunctions.NextTile(1);

            plot(this.signal.t, this.signal.power_W, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Power (W)");

            PlotFunctions.NextTile(2);

            plot(this.signal.t, this.signal.power_dBW, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Power (dBW)");

        end

        %%
        function PlotInstantaneousFrequencyIFVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Instantaneous Frequency IF vs Time");

            PlotFunctions.TiledLayout(1, 1, "Instantaneous Frequency IF vs Time");

            xData = this.signal.t;
            yData = this.signal.GetInstantaneousFrequencyIF();
            yData = yData / 1.0e6;

            PlotFunctions.NextTile();

            plot(xData, yData, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Instantaneous Frequency IF (MHz)");

        end

        %%
        function PlotInstantaneousFrequencyRFVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Instantaneous Frequency RF vs Time");

            PlotFunctions.TiledLayout(1, 1, "Instantaneous Frequency RF vs Time");

            xData = this.signal.t;
            yData = this.signal.GetInstantaneousFrequencyRF();
            yData = yData / 1.0e6;

            PlotFunctions.NextTile();

            plot(xData, yData, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Instantaneous Frequency RF (MHz)");

        end

        %%
        function PlotInstantaneousFrequencyIFCleanedVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Instantaneous Frequency IF Cleaned vs Time");

            PlotFunctions.TiledLayout(1, 1, "Instantaneous Frequency IF Cleaned vs Time");

            xData = this.signal.t;
            yData = this.signal.GetInstantaneousFrequencyIFCleaned(this.weakDataThreshold_dB);
            yData = yData / 1.0e6;

            PlotFunctions.NextTile();

            plot(xData, yData, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Instantaneous Frequency IF (MHz)");

        end

        %%
        function PlotInstantaneousFrequencyRFCleanedVsTime(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Instantaneous Frequency RF Cleaned vs Time");

            PlotFunctions.TiledLayout(1, 1, "Instantaneous Frequency RF Cleaned vs Time");

            xData = this.signal.t;
            yData = this.signal.GetInstantaneousFrequencyRFCleaned(this.weakDataThreshold_dB);
            yData = yData / 1.0e6;

            PlotFunctions.NextTile();

            plot(xData, yData, "DisplayName", this.signal.signalName);

            xlabel("Time (s)");
            ylabel("Instantaneous Frequency RF (MHz)");

        end

        %%
        function PlotSpectrogram(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Spectrogram");

            fs = this.signal.sampleRate_Hz;

            nFFT    = 100;
            nWin    = nFFT;
            nOverlap = nFFT / 2;

            figure(figureNumber);

            spectrogram(this.signal.x, nWin, nOverlap, nFFT, this.signal.sampleRate_Hz, "power", "yaxis");

            clim([-30, inf]);

        end

    end

end