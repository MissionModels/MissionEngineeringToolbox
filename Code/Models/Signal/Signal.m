classdef Signal < matlab.mixin.Copyable

    properties

        signalName;

        rfFrequencyOffset_Hz;

        t;
        x;

    end

    properties (Dependent)

        numberOfSamples;

        startTime_s;
        endTime_s;

        sampleRate_Hz;
        sampleStep_s;

        I;
        Q;

        magnitude;
        phase;

        power_W;
        power_dBW;

    end

    methods

        %%
        function this = Signal(t, x)

            if isscalar(t)

                nX = numel(x);
                
                t = linspace(0, nX-1, nX)' .* t;

            end

            this.t = t;
            this.x = x;

            this.signalName           = "Undefined";
            this.rfFrequencyOffset_Hz = 0.0;

        end

        %%
        function PlotSignal(this, figureNumberOffset)

            sp = SignalPlotter();

            sp.signal = this;

            sp.PlotSignal(figureNumberOffset)

        end

        %%
        function ApplyAmplitudeScaling(this, x)

            this.x = this.x .* x;

        end

        %%
        function ApplyTimeShiftToTime(this, t)

            this.t = this.t + t;

        end

        %%
        function ApplyTimeShiftToValues(this, t)

            nSamplesShift = round(t / this.sampleStep_s);

            leadingZeros  = zeros( nSamplesShift, 1);
            trailingZeros = zeros(-nSamplesShift, 1);

            value = [leadingZeros; this.x; trailingZeros];

            value(this.numberOfSamples+1:end) = [];

            this.x = value;

        end

        %%
        function f = GetInstantaneousFrequencyIF(this)

            f = this.GetInstantaneousFrequencyIFHelper(this.phase);

        end

        %%
        function f = GetInstantaneousFrequencyRF(this)

            f = this.GetInstantaneousFrequencyIF();

            f = f + this.rfFrequencyOffset_Hz;

        end

        %%
        function phase = GetPhaseCleaned(this, threshold_dBW)

            phase = this.phase;

            phase(this.power_dBW < threshold_dBW) = nan;

        end

        %%
        function f = GetInstantaneousFrequencyIFCleaned(this, threshold_dBW)

            phaseCleaned = this.GetPhaseCleaned(threshold_dBW);

            f = this.GetInstantaneousFrequencyIFHelper(phaseCleaned);

            f(this.power_dBW < threshold_dBW) = nan;

        end

        %%
        function f = GetInstantaneousFrequencyRFCleaned(this, threshold_dBW)

            f = this.GetInstantaneousFrequencyIFCleaned(threshold_dBW);

            f = f + this.rfFrequencyOffset_Hz;

        end

        %%
        function f = GetInstantaneousFrequencyIFHelper(this, phase)

            dp = diff(phase);

            dp = AngleFunctions.ConstrainAnglePlusMinusPI(dp);

            f = dp / (2*pi) / this.sampleStep_s;

            f = [0; f];

        end

    end

    methods 

        %%
        function s = plus(s1, s2)

            if (~isequal(s1.t, s2.t))
                error('s1 and s2 must have the same times');
            end

            y = s1.x + s2.x;

            s = Signal(s1.t, y);

        end

        %%
        function s = times(s1, x)

            s = Signal(s1.t, s1.x * x);
            
        end

        %%
        function s = mtimes(s1, x)

            s = Signal(s1.t, s1.x * x);

        end

    end

    methods

        %%
        function value = get.numberOfSamples(this)

            value = numel(this.x);

        end

        %%
        function value = get.startTime_s(this)

            value = this.t(1);

        end

        %%
        function value = get.endTime_s(this)

            value = this.t(end);

        end

        %%
        function value = get.sampleRate_Hz(this)

            value = 1 / this.sampleStep_s;

        end

        %%
        function value = get.sampleStep_s(this)

            value = (this.endTime_s - this.startTime_s) / (this.numberOfSamples - 1);

        end

        %%
        function value = get.I(this)

            value = real(this.x);

        end

        %%
        function value = get.Q(this)

            value = imag(this.x);

        end

        %%
        function value = get.magnitude(this)

            value = abs(this.x);

        end

        %%
        function value = get.phase(this)

            value = angle(this.x);

        end

        %%
        function value = get.power_W(this)

            value = this.magnitude.^2;

        end

        %%
        function value = get.power_dBW(this)

            value = mag2db(this.magnitude);

        end

    end

end