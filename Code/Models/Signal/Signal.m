classdef Signal < handle

    properties

        signalName;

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

        power_dB;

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

        end

        %%
        function PlotSignal(this, figureNumberOffset)

            sp = SignalPlotter();

            sp.signal = this;

            sp.PlotSignal(figureNumberOffset)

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
        function value = get.power_dB(this)

            value = mag2db(this.magnitude);

        end

    end

end