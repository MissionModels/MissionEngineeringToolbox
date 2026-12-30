classdef PulseGenerator < handle

    properties

        pulseEmitter;

        firstPulseTime_s;
        lastPulseTime_s;

    end

    properties

        pulseIndex;
        pulseStartTime_s;

        numberOfPulses;

        pulseDescriptors;

        pulseDescriptorTable;

    end
    
    methods
        
        %%
        function this = PulseGenerator()

        end

        %%
        function Run(this)

            this.pulseIndex       = 0;
            this.pulseStartTime_s = this.firstPulseTime_s + this.pulseEmitter.pulseTimeOffset_s;

            this.pulseDescriptors = cell(10000, 1);

            this.GeneratorPulses();

            this.GeneratePulseTable();

        end

        %%
        function GeneratorPulses(this)

            while (true)

                if (this.pulseStartTime_s > this.lastPulseTime_s)
                    break;
                end
            
                this.GetNextPulse();

            end

            this.pulseDescriptors(this.pulseIndex+1:end) = [];

            this.numberOfPulses = numel(this.pulseDescriptors);

        end

        %%
        function GetNextPulse(this)

            this.pulseIndex = this.pulseIndex + 1;

            i = this.pulseIndex;
            e = this.pulseEmitter;

            pulseWidth_s                = MathFunctions.GetModValue(e.pulseWidths_s                , i);
            pulseRepetitionFrequency_Hz = MathFunctions.GetModValue(e.pulseRepetitionFrequencies_Hz, i);
            pulsePower_W                = MathFunctions.GetModValue(e.pulsePowers_W                , i);
            pulseFrequencyCentre_Hz     = MathFunctions.GetModValue(e.pulseFrequencyCentres_Hz     , i);
            pulseBandwidth_Hz           = MathFunctions.GetModValue(e.pulseBandwidths_Hz           , i);
            pulseChirpDirection         = MathFunctions.GetModValue(e.pulseChirpDirections         , i);

            pulseRepetitionInterval_s   = 1 / pulseRepetitionFrequency_Hz;

            pulseEndTime_s = this.pulseStartTime_s + pulseWidth_s;

            pulseFrequencyStart_Hz = pulseFrequencyCentre_Hz - pulseChirpDirection * pulseBandwidth_Hz / 2;
            pulseFrequencyEnd_Hz   = pulseFrequencyCentre_Hz + pulseChirpDirection * pulseBandwidth_Hz / 2;

            pd = PulseDescriptor();

            pd.emitterId               = e.emitterId;
            pd.emitterPulseId          = i;
            pd.pulseId                 = i;
            pd.pulseStartTime_s        = this.pulseStartTime_s;
            pd.pulseEndTime_s          = pulseEndTime_s;
            pd.pulseWidth_s            = pulseWidth_s;
            pd.pulsePower_W            = pulsePower_W;
            pd.pulseFrequencyStart_Hz  = pulseFrequencyStart_Hz;
            pd.pulseFrequencyEnd_Hz    = pulseFrequencyEnd_Hz;
            pd.pulseFrequencyCentre_Hz = pulseFrequencyCentre_Hz;
            pd.pulseBandwidth_Hz       = pulseBandwidth_Hz;
            pd.pulseChirpDirection     = pulseChirpDirection;

            this.pulseDescriptors{i} = pd;

            this.pulseStartTime_s = this.pulseStartTime_s + pulseRepetitionInterval_s;

        end

        %%
        function GeneratePulseTable(this)

            this.pulseDescriptorTable = TableFunctions.ConvertCellArrayToTable(this.pulseDescriptors, true);

        end

        %%
        function PlotData(this, figureNumberOffset)

            plotter = PulseDescriptorPlotter();

            plotter.pulseEmitter         = this.pulseEmitter;
            plotter.pulseDescriptorTable = this.pulseDescriptorTable;

            plotter.PlotData(figureNumberOffset);

        end

    end

end