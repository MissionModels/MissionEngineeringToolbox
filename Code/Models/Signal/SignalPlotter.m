classdef SignalPlotter < handle

    properties

        signal;

    end

    methods

        %%
        function PlotSignal(this, figureNumberOffset)

            this.PlotIQVsSampleNumber(figureNumberOffset + 1);
            this.PlotIQVsTime        (figureNumberOffset + 2);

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

    end

end