classdef AntennaPatternDataPlotter < handle

    properties

        antennaPatternData;

    end

    properties

    end

    methods

        %%
        function PlotData(this, figureNumberOffset, figureNumberOffset2)

            if (nargin < 3)
                figureNumberOffset2 = 0;
            end

            if (nargin < 2)
                figureNumberOffset  = 0;
            end

            this.PlotAntennaGainContour(figureNumberOffset2+1);

            if (this.antennaPatternData.isShowAzimuthCut)
                %%this.PlotAntennaGainAzimuthCut          (figureNumberOffset+2);
                this.PlotAntennaGainAzimuthCutNormalised(figureNumberOffset+3);
                %%this.PlotAntennaPhaseAzimuthCut         (figureNumberOffset+4);
            end

            if (this.antennaPatternData.isShowElevationCut)
                %%this.PlotAntennaGainElevationCut          (figureNumberOffset+5);
                this.PlotAntennaGainElevationCutNormalised(figureNumberOffset+6);
                %%this.PlotAntennaPhaseElevationCut         (figureNumberOffset+7);
            end

        end

        %%
        function PlotAntennaGainContour(this, figureNumber)

            %%
            ap = this.antennaPatternData;

            %%
            PlotFunctions.Figure(figureNumber, '3D Gain - Normalised');

            contourLevels = ap.normalisedGainMin_dB:3:0;

            %%
            contourf(ap.azimuthsDeg, ap.elevationsDeg, ap.normalisedGain_dB, contourLevels);
            colorbar();

            %%
            xlabel('Azimuth (deg)');
            ylabel('Elevation (deg)');

            titleString{1} = this.antennaPatternData.antennaName;
            titleString{2} = StringFunctions.FormatString('Normalised Gain (dB), Maximum Gain = {1}dB', ap.maximumGain_dB);

            title(titleString);

        end

        %%
        function PlotAntennaGainAzimuthCut(this, figureNumber)

            %%
            ap = this.antennaPatternData;

            %%
            PlotFunctions.Figure(figureNumber, 'Azimuth Cut');
            subplot(1,1,1);
            hold on;
            grid on;

            elevationIndex = (numel(this.antennaPatternData.elevations)+1) / 2;

            azimuthData = ap.gain_dB(elevationIndex, :);

            displayName = this.antennaPatternData.antennaName;

            plot(this.antennaPatternData.azimuths, azimuthData, 'DisplayName', displayName);

            xlabel('Azimuth (deg)');
            ylabel('Gain (dB)');
            title(['Gain (dB) - ', this.antennaPatternData.antennaPatternTypeName]);

        end

        %%
        function PlotAntennaGainAzimuthCutNormalised(this, figureNumber)

            %%
            ap = this.antennaPatternData;

            %%
            PlotFunctions.Figure(figureNumber, 'Azimuth Cut - Normalised');
            subplot(1,1,1);
            hold on;
            grid on;

            elevationIndex = (numel(this.antennaPatternData.elevationsDeg)+1) / 2;

            azimuthData = this.antennaPatternData.normalisedGain_dB(elevationIndex, :);

            displayName = StringFunctions.FormatString('{1}, Max Gain = {2}dB', {this.antennaPatternData.antennaName, this.antennaPatternData.maximumGain_dB});

            plot(ap.azimuthsDeg, azimuthData, 'DisplayName', displayName);

            xlabel('Azimuth (deg)');
            ylabel('Gain (dB)');
            title('Azimuth Cut - Normalised Gain (dB)');

        end

        %%
        function PlotAntennaPhaseAzimuthCut(this, figureNumber)

            %%
            ap = this.antennaPatternData;

            %%
            PlotFunctions.Figure(figureNumber, 'Azimuth Cut - Phase (Deg)');
            subplot(1,1,1);
            hold on;
            grid on;

            elevationIndex = (numel(ap.elevations)+1) / 2;

            azimuthData = ap.phaseDeg(elevationIndex, :);

            displayName = ap.name;

            plot(ap.azimuths, azimuthData, 'DisplayName', displayName);

            xlabel('Azimuth (deg)');
            ylabel('Phase (Deg)');
            title(['Phase - ', ap.antennaPatternTypeName]);

        end

        %%
        function PlotAntennaGainElevationCut(this, figureNumber)

            %%
            ap = this.antennaPatternData;

            %%
            PlotFunctions.Figure(figureNumber, 'Elevation Cut');
            subplot(1,1,1);
            hold on;
            grid on;

            azimuthIndex = (numel(ap.azimuths)+1) / 2;

            elevationData = ap.gain_dB(:, azimuthIndex);

            displayName = ap.name;

            plot(ap.elevations, elevationData, 'DisplayName', displayName);

            xlabel('Elevation (deg)');
            ylabel('Gain (dB)');
            title(['Gain (dB) - ', ap.antennaPatternTypeName]);

        end

        %%
        function PlotAntennaGainElevationCutNormalised(this, figureNumber)

            %%
            ap = this.antennaPatternData;

            %%
            PlotFunctions.Figure(figureNumber, 'Elevation Cut - Normalised');
            subplot(1,1,1);
            hold on;
            grid on;

            azimuthIndex = (numel(ap.azimuthsDeg)+1) / 2;

            elevationData = ap.normalisedGain_dB(:, azimuthIndex);

            displayName = StringFunctions.FormatString('{1}, Max Gain = {2}dB', {ap.antennaName, ap.maximumGain_dB});

            plot(ap.elevationsDeg, elevationData, 'DisplayName', displayName);

            xlabel('Elevation (deg)');
            ylabel('Gain (dB)');
            title('Elevation Cut - Normalised Gain (dB)');

        end

        %%
        function PlotAntennaPhaseElevationCut(this, figureNumber)

            %%
            ap = this.antennaPatternData;

            %%
            PlotFunctions.Figure(figureNumber, 'Elevation Cut - Phase (rad)');
            subplot(1,1,1);
            hold on;
            grid on;

            azimuthIndex = (numel(ap.azimuths)+1) / 2;

            elevationData = ap.eField(:, azimuthIndex);

            phase = angle(elevationData);

            displayName = ap.antennaName;

            plot(ap.elevations, phase, 'DisplayName', displayName);

            xlabel('Elevation (deg)');
            ylabel('Phase (rad)');
            title(['Phase - ', ap.antennaPatternTypeName]);

        end

    end

end