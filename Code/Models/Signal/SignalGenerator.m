classdef SignalGenerator < handle

    methods (Static)

        %%
        function s = GenerateRectangularPulseSingle(sampleRate_Hz, startTime_s, endTime_s, pulseWidth_s, pulseStartTime_s)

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
        function s = GenerateRectangularPulseTrain(sampleRate_Hz, startTime_s, endTime_s, pulseWidths_s, pulseStartTimes_s)

            sampleStep_s = 1/sampleRate_Hz;

            pulseEndTimes_s = pulseStartTimes_s + pulseWidths_s;

            t = startTime_s:sampleStep_s:endTime_s;

            t(end) = [];

            x = zeros(numel(t), 1);

            nPulses = numel(pulseWidths_s);

            for i=1:nPulses

                pulseStartTime_s = pulseStartTimes_s(i);
                pulseEndTime_s   = pulseEndTimes_s(i);
    
                indices = t >= pulseStartTime_s & t < pulseEndTime_s;
    
                x(indices) = 1;

            end

            s = Signal(t, x);

        end

    end

end