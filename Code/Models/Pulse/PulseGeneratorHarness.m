classdef PulseGeneratorHarness < handle

    properties

        pulseEmitters;

        firstPulseTime_s;
        lastPulseTime_s;

    end

    properties

        numberOfEmitters;

        pulseGenerators;

        pulseDescriptorTables;

        pulseDescriptorTableCombined;

    end
    
    methods
        
        %%
        function this = PulseGeneratorHarness()

        end

        %%
        function Run(this)

            this.numberOfEmitters = numel(this.pulseEmitters);

            this.pulseGenerators       = cell(this.numberOfEmitters, 1);
            this.pulseDescriptorTables = cell(this.numberOfEmitters, 1);

            this.pulseDescriptorTableCombined = [];

            for i=1:this.numberOfEmitters

                p = PulseGenerator();

                p.pulseEmitter = this.pulseEmitters{i};

                p.firstPulseTime_s = this.firstPulseTime_s;
                p.lastPulseTime_s  = this.lastPulseTime_s;

                p.Run();

                this.pulseGenerators{i}       = p;
                this.pulseDescriptorTables{i} = p.pulseDescriptorTable;

                this.pulseDescriptorTableCombined = [this.pulseDescriptorTableCombined; p.pulseDescriptorTable];

            end

            this.pulseDescriptorTableCombined = sortrows(this.pulseDescriptorTableCombined, 'PulseStartTime_s');

            nRows = numel(this.pulseDescriptorTableCombined.EmitterId);

            this.pulseDescriptorTableCombined.PulseId = (1:nRows)';

        end

        %%
        function ExportPulseDescriptorsToCsv(this, fileName)

            disp("Writing Pulse Descriptors...");
            disp("    " + fileName);

            writetable(this.pulseDescriptorTableCombined, fileName);

            disp("Done.");

        end

        %%
        function PlotData(this, figureNumberOffset)

            this.PlotCombinedData(figureNumberOffset);

            this.PlotDataPerEmitter(figureNumberOffset);

        end

        %%
        function PlotCombinedData(this, figureNumberOffset)

            plotter = PulseDescriptorPlotter();

            plotter.displayName          = "Combined Data";
            plotter.pulseDescriptorTable = this.pulseDescriptorTableCombined;

            plotter.PlotData(figureNumberOffset);

        end

        %%
        function PlotDataPerEmitter(this, figureNumberOffset)

            for i=1:this.numberOfEmitters

                plotter = PulseDescriptorPlotter();
    
                plotter.pulseEmitter         = this.pulseEmitters{i};
                plotter.pulseDescriptorTable = this.pulseDescriptorTables{i};
    
                plotter.PlotData(figureNumberOffset+100);

                plotter.PlotData(figureNumberOffset+100*i + 100);

            end

        end

        %%
        function s = GenerateSignal(this, sampleRate_Hz, startTime_s, endTime_s, rfFrequencyOffset_Hz, isAddNoise, noisePower_dB)

            s = SignalGenerator.GenerateSignalFromPulseDescriptors(sampleRate_Hz, startTime_s, endTime_s, rfFrequencyOffset_Hz, this.pulseDescriptorTableCombined);

            s.signalName           = "Combined Signal";
            s.rfFrequencyOffset_Hz = rfFrequencyOffset_Hz;

            if (isAddNoise)
                sn = SignalGenerator.GenerateNoiseSignal(sampleRate_Hz, startTime_s, endTime_s, noisePower_dB);
            end

            s.x = s.x + sn.x;

        end

    end

end