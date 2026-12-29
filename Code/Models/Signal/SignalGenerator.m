classdef SignalGenerator < handle

    methods (Static)

        %%
        function s = GenerateRectangularPulseSingle(sampleRate_Hz, startTime_s, endTime_s, pulseStartTime_s, pulseWidth_s)

            sampleStep_s = 1/sampleRate_Hz;

            pulseEndTime_s = pulseStartTime_s + pulseWidth_s;

            t = startTime_s:sampleStep_s:endTime_s;

            t(end) = [];

            x = zeros(numel(t), 1);

            indices = t >= pulseStartTime_s & t < pulseEndTime_s;

            x(indices) = 1;

            s = Signal(t, x);

        end

        %%
        function s = GenerateRectangularPulseTrain(sampleRate_Hz, startTime_s, endTime_s, pulseFirstTime_s, pulseLastTime_s, pulseWidths_s, pulseRepetitionFrequencies_Hz)

            sampleStep_s = 1/sampleRate_Hz;

            t = (startTime_s:sampleStep_s:endTime_s)';

            t(end) = [];

            x = zeros(numel(t), 1);

            pulseStartTime_s = max(startTime_s, pulseFirstTime_s);

            index = 0;

            while (true)

                index = index + 1;

                pulseWidth_s                = MathFunctions.GetModValue(pulseWidths_s                , index);
                pulseRepetitionFrequency_Hz = MathFunctions.GetModValue(pulseRepetitionFrequencies_Hz, index);
                pulseRepetitionInterval_Hz  = 1/pulseRepetitionFrequency_Hz;

                pulseEndTime_s = pulseStartTime_s + pulseWidth_s;
    
                if (pulseEndTime_s > pulseLastTime_s)
                    break;
                end

                if (pulseEndTime_s > endTime_s)
                    break;
                end

                indices = t >= pulseStartTime_s & t < pulseEndTime_s;
    
                x(indices) = 1;

                pulseStartTime_s = pulseStartTime_s + pulseRepetitionInterval_Hz;

            end

            s = Signal(t, x);

        end

    end

end