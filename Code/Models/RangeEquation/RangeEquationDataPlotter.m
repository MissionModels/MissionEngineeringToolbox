classdef RangeEquationDataPlotter < handle

    properties

        inputs;
        dataTable;

        extraDisplayNameText;

    end

    properties

        displayName;

    end

    methods

        %%
        function this = RangeEquationDataPlotter()

            this.extraDisplayNameText = "";

        end

        %%
        function PlotData(this, figureNumberOffset)

            this.displayName = this.inputs.rfSystemName + this.extraDisplayNameText;

            this.PlotSNRVsRange_dB               (figureNumberOffset + 11);
            this.PlotPowerVsRange_dBW            (figureNumberOffset + 12);
            this.PlotPowerVsRange_dBmW           (figureNumberOffset + 13);
            this.PlotAtmosphericLossVsRange_dB   (figureNumberOffset + 14);

            this.PlotSNRVsLogRange_dB            (figureNumberOffset + 21);
            this.PlotPowerVsLogRange_dBW         (figureNumberOffset + 22);
            this.PlotPowerVsLogRange_dBmW        (figureNumberOffset + 23);
            this.PlotAtmosphericLossVsLogRange_dB(figureNumberOffset + 24);

            PlotFunctions.ShowLegends();

        end

        %%
        function PlotSNRVsRange_dB(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Signal To Noise Ratio Vs Range - dBW");

            PlotFunctions.TiledLayout(1, 1, "");

            PlotFunctions.NextTile(1);

            [rangeData, rangeLabel]  = this.GetRangeData();

            yData = this.dataTable.SignalToNoiseRatio_dBW;

            plot(rangeData, yData, DisplayName=this.displayName);

            xlabel(rangeLabel);
            ylabel("Signal To Noise Ratio (dBW)");
            title("Signal To Noise Ratio vs Range - dBW");

        end

        %%
        function PlotPowerVsRange_dBW(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Powers Vs Range - dBW");

            PlotFunctions.TiledLayout(1, 1, "");

            PlotFunctions.NextTile(1);

            [rangeData, rangeLabel]  = this.GetRangeData();

            yData1 = this.dataTable.SignalPower_dBW;
            yData2 = this.dataTable.NoisePower_dBW;

            displayName1 = this.displayName + " : Signal";
            displayName2 = this.displayName + " : Noise";

            plot(rangeData, yData1, DisplayName=displayName1);

            PlotFunctions.ColorOrderStepBack();

            plot(rangeData, yData2, DisplayName=displayName2, LineStyle="--");

            xlabel(rangeLabel);
            ylabel("Power (dBW)");
            title("Power vs Range - dBW");

        end

        %%
        function PlotPowerVsRange_dBmW(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Powers Vs Range - dBmW");

            PlotFunctions.TiledLayout(1, 1, "");

            PlotFunctions.NextTile(1);

            [rangeData, rangeLabel]  = this.GetRangeData();

            yData1 = this.dataTable.SignalPower_dBmW;
            yData2 = this.dataTable.NoisePower_dBmW;

            displayName1 = this.displayName + " : Signal";
            displayName2 = this.displayName + " : Noise";

            plot(rangeData, yData1, DisplayName=displayName1);

            PlotFunctions.ColorOrderStepBack();

            plot(rangeData, yData2, DisplayName=displayName2, LineStyle="--");

            xlabel(rangeLabel);
            ylabel("Power (dBmW)");
            title("Power vs Range - dBmW");

        end

        %%
        function PlotAtmosphericLossVsRange_dB(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Atmospheric Loss Vs Range - dB");

            PlotFunctions.TiledLayout(1, 1, "");

            PlotFunctions.NextTile(1);

            [rangeData, rangeLabel]  = this.GetRangeData();

            yData1 = this.dataTable.AtmosphericLossTransmitToReceive_dB;
            yData2 = this.dataTable.AtmosphericLossTransmitToTarget_dB;
            yData3 = this.dataTable.AtmosphericLossTargetToReceive_dB;

            displayName1 = this.displayName + " : Total";
            displayName2 = this.displayName + " : Tx To Target";
            displayName3 = this.displayName + " : Target To Rx";

            plot(rangeData, yData1, DisplayName=displayName1);

            if (this.inputs.rfSystemType == RfSystemType.BistaticRadar)

                PlotFunctions.ColorOrderStepBack();

                plot(rangeData, yData2, DisplayName=displayName2, LineStyle="--");

                PlotFunctions.ColorOrderStepBack();

                plot(rangeData, yData3, DisplayName=displayName3, LineStyle="-.");

            end

            xlabel(rangeLabel);
            ylabel("Atmospheric Loss (dB)");
            title("Atmospheric Loss vs Range - dB");

        end

        %%
        function PlotSNRVsLogRange_dB(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Signal To Noise Ratio Vs Log Range - dBW");

            PlotFunctions.TiledLayout(1, 1, "");
            
            [rangeData, rangeLabel]  = this.GetRangeData();

            yData = this.dataTable.SignalToNoiseRatio_dBW;

            semilogx(rangeData, yData, DisplayName=this.displayName);

            hold on;
            grid on;

            xlabel(rangeLabel);
            ylabel("Signal To Noise Ratio (dBW)");
            title("Signal To Noise Ratio vs Log Range - dBW");

        end

        %%
        function PlotPowerVsLogRange_dBW(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Powers Vs Log Range - dBW");

            PlotFunctions.TiledLayout(1, 1, "");

            [rangeData, rangeLabel]  = this.GetRangeData();

            yData1 = this.dataTable.SignalPower_dBW;
            yData2 = this.dataTable.NoisePower_dBW;

            displayName1 = this.displayName + " : Signal";
            displayName2 = this.displayName + " : Noise";

            semilogx(rangeData, yData1, DisplayName=displayName1);

            hold on;
            grid on;

            PlotFunctions.ColorOrderStepBack();

            semilogx(rangeData, yData2, DisplayName=displayName2, LineStyle="--");

            xlabel(rangeLabel);
            ylabel("Power (dBW)");
            title("Power vs Log Range - dBW");

        end

        %%
        function PlotPowerVsLogRange_dBmW(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Powers Vs Log Range - dBmW");

            PlotFunctions.TiledLayout(1, 1, "");

            [rangeData, rangeLabel]  = this.GetRangeData();

            yData1 = this.dataTable.SignalPower_dBmW;
            yData2 = this.dataTable.NoisePower_dBmW;

            displayName1 = this.displayName + " : Signal";
            displayName2 = this.displayName + " : Noise";

            semilogx(rangeData, yData1, DisplayName=displayName1);

            hold on;
            grid on;

            PlotFunctions.ColorOrderStepBack();

            semilogx(rangeData, yData2, DisplayName=displayName2, LineStyle="--");

            xlabel(rangeLabel);
            ylabel("Power (dBmW)");
            title("Power vs Log Range - dBmW");

        end

        %%
        function PlotAtmosphericLossVsLogRange_dB(this, figureNumber)

            PlotFunctions.Figure(figureNumber, "Atmospheric Loss Vs Log Range - dB");

            PlotFunctions.TiledLayout(1, 1, "");

            [rangeData, rangeLabel]  = this.GetRangeData();

            yData1 = this.dataTable.AtmosphericLossTransmitToReceive_dB;
            yData2 = this.dataTable.AtmosphericLossTransmitToTarget_dB;
            yData3 = this.dataTable.AtmosphericLossTargetToReceive_dB;

            displayName1 = this.displayName + " : Total";
            displayName2 = this.displayName + " : Tx To Target";
            displayName3 = this.displayName + " : Target To Rx";

            semilogx(rangeData, yData1, DisplayName=displayName1);

            hold on;
            grid on;

            if (this.inputs.rfSystemType == RfSystemType.BistaticRadar)

                PlotFunctions.ColorOrderStepBack();

                semilogx(rangeData, yData2, DisplayName=displayName2, LineStyle="--");

                PlotFunctions.ColorOrderStepBack();

                semilogx(rangeData, yData3, DisplayName=displayName3, LineStyle="-.");

            end

            xlabel(rangeLabel);
            ylabel("Atmospheric Loss (dB)");
            title("Atmospheric Loss vs Log Range - dB");

        end

        %%
        function [rangeData, rangeLabel] = GetRangeData(this)

            rangeData  = this.dataTable.TargetToReceiveRange_m;
            rangeLabel = "Range (m)";

            isPlotRange_km = max(rangeData) > 5000;

            if (isPlotRange_km)
                rangeData = rangeData / 1000.0;
                rangeLabel = "Range (km)";
            end

        end

    end

end