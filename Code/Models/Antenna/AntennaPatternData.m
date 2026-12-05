classdef AntennaPatternData < handle

    properties

        antennaName;
        antennaPatternType;

        azimuthsDeg;
        elevationsDeg;

        gain_dB;

    end

    properties

        gain;

        eField;
        magnitude;
        phase;
        phaseDeg;

        maximumGain_dB;
        normalisedGain_dB;

        normalisedGainMin_dB;
        beamwidthLevel_dB;

        azimuthCut_dB;
        elevationCut_dB;

        azimuthCut_Normalised_dB;
        elevationCut_Normalised_dB;

        azimuthBeamWidth;
        elevationBeamWidth;

        isShowAzimuthCut;
        isShowElevationCut;

        azimuthPSLR_dB;
        azimuthISLR_dB;

    end

    properties (Dependent)

        antennaPatternTypeName;

    end

    methods

        %%
        function value = get.antennaPatternTypeName(this)

            value = char(this.antennaPatternType);

        end

        %%
        function this = AntennaPatternData()

            this.isShowAzimuthCut     = true;
            this.isShowElevationCut   = true;
            this.normalisedGainMin_dB = -80.0;
            this.beamwidthLevel_dB    = -3;

        end

        %%
        function GenerateAntennaPatternData(this)

            this.maximumGain_dB = max(this.gain_dB(:));

            this.normalisedGain_dB = this.gain_dB - this.maximumGain_dB;

        end

        %%
        function PlotData(this, figureNumberOffset, figureNumberOffset2)

            plotter = AntennaPatternDataPlotter();

            plotter.antennaPatternData = this;

            plotter.PlotData(figureNumberOffset, figureNumberOffset2);

        end

    end

end