classdef AntennaPatternData < handle

    properties

        name;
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

        isAzimuthCutOnly;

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

            this.isAzimuthCutOnly     = false;
            this.normalisedGainMin_dB = -80.0;
            this.beamwidthLevel_dB    = -3;

        end

        %%
        function GenerateAntennaPatternData(this)

            this.maximumGain_dB = max(this.gain_dB(:));

            this.normalisedGain_dB = this.gain_dB - this.maximumGain_dB;

        end

        %%
        function PlotData(this, figureNumberOffset)

            plotter = AntennaPatternDataPlotter();

            plotter.antennaPatternData = this;

            plotter.PlotData(figureNumberOffset);

        end

    end

end