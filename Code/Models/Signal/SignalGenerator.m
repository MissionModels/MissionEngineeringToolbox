classdef SignalGenerator < handle

    methods (Static)

        %%
        function s = GenerateRectangularPulseSingle(sampleRate_Hz, startTime_s, endTime_s, pulseStartTime_s, pulseWidth_s)

            sampleStep_s = 1/sampleRate_Hz;

            pulseEndTime_s = pulseStartTime_s + pulseWidth_s;

            t = (startTime_s:sampleStep_s:endTime_s)';

            x = zeros(numel(t), 1);

            indices = t >= pulseStartTime_s & t < pulseEndTime_s;

            x(indices) = 1;

            s = Signal(t, x);

        end

        %%
        function s = GenerateRectangularPulseTrain(sampleRate_Hz, startTime_s, endTime_s, pulseFirstTime_s, pulseLastTime_s, pulseWidths_s, pulseRepetitionFrequencies_Hz)

            sampleStep_s = 1/sampleRate_Hz;

            t = (startTime_s:sampleStep_s:endTime_s)';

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

        %%
        function s = GenerateLFMPulseSingle(sampleRate_Hz, startTime_s, endTime_s, pulseStartTime_s, pulseWidth_s, pulseFrequencyCentre_Hz, pulseBandwidth_Hz, pulseChirpDirection)

            sampleStep_s = 1/sampleRate_Hz;

            t = (startTime_s:sampleStep_s:endTime_s)';
            x = zeros(numel(t), 1);

            [~, xs] = SignalGenerator.GenerateLFMPulseData(sampleRate_Hz, pulseWidth_s, pulseFrequencyCentre_Hz, pulseBandwidth_Hz, pulseChirpDirection);

            startIndex = round((pulseStartTime_s - startTime_s) / sampleStep_s) + 1;
            endIndex   = startIndex + numel(xs) - 1;

            x(startIndex:endIndex) = xs;

            s = Signal(t, x);

        end

        %%
        function [t, x] = GenerateLFMPulseData(sampleRate_Hz, pulseWidth_s, pulseFrequencyCentre_Hz, pulseBandwidth_Hz, pulseChirpDirection)

            sampleStep_s = 1/sampleRate_Hz;

            t = (0:sampleStep_s:pulseWidth_s)';

            f0 = pulseFrequencyCentre_Hz - pulseChirpDirection * pulseBandwidth_Hz / 2;

            k = pulseChirpDirection * pulseBandwidth_Hz / pulseWidth_s;

            phase = 2*pi*(f0.*t + 0.5*k.*t.^2);

            x = exp(1j .* phase);

        end

        %%
        function s = GenerateSignalFromPulseDescriptors(sampleRate_Hz, startTime_s, endTime_s, rfFrequencyOffset_Hz, pulseDescriptorTable)

            sampleStep_s = 1/sampleRate_Hz;

            t = (startTime_s:sampleStep_s:endTime_s)';
            x = zeros(numel(t), 1);

            pulseStartTimes_s = pulseDescriptorTable.PulseStartTime_s;
            pulseEndTimes_s   = pulseDescriptorTable.PulseEndTime_s;

            indices = pulseStartTimes_s >= startTime_s & pulseEndTimes_s <= endTime_s;

            pt = pulseDescriptorTable(indices, :);

            pulseStartTimes_s = pt.PulseStartTime_s;

            numberOfPulses = numel(pulseStartTimes_s);

            for i=1:numberOfPulses

                rfFrequencyCentreIF_Hz = pt.PulseFrequencyCentre_Hz(i) - rfFrequencyOffset_Hz;

                [~, xs] = SignalGenerator.GenerateLFMPulseData(sampleRate_Hz, pt.PulseWidth_s(i), rfFrequencyCentreIF_Hz, pt.PulseBandwidth_Hz(i), pt.PulseChirpDirection(i));

                power     = pt.PulsePower_W(i);
                magnitude = sqrt(power);

                xs = xs * magnitude;

                pulseStartTime_s = pulseStartTimes_s(i);

                startIndex = round((pulseStartTime_s - startTime_s) / sampleStep_s) + 1;
                endIndex   = startIndex + numel(xs) - 1;

                x(startIndex:endIndex) = xs;

            end

            s = Signal(t, x);

        end

        %%
        function s = GenerateNoiseSignal(sampleRate_Hz, startTime_s, endTime_s, noisePower_dB)

            sampleStep_s = 1/sampleRate_Hz;

            t = (startTime_s:sampleStep_s:endTime_s)';
            
            nSamples = numel(t);

            noisePower_W = db2pow(noisePower_dB);

            amplitudeRMS = sqrt(noisePower_W / 2);

            I = randn(nSamples, 1) * amplitudeRMS;
            Q = randn(nSamples, 1) * amplitudeRMS;

            x = I + 1j.*Q;

            s = Signal(t, x);

        end

    end

end