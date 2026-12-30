classdef PulseEmitter < handle

    properties

        emitterId;
        emitterName;

        pulseWidths_s;
        pulseRepetitionFrequencies_Hz;
        pulsePowers_W;
        pulseFrequencyCentres_Hz;
        pulseBandwidths_Hz;
        pulseChirpDirections;

        pulseTimeOffset_s;

    end

    methods

        %%
        function this = PulseEmitter()

            this.pulseTimeOffset_s = 0.0;

        end

    end

end