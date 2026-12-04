classdef RangeEquationOutputs < handle

    properties

        signalPower_W;
        noisePower_W;

        atmosphericLossTransmitToTarget_dB;
        atmosphericLossTargetToReceive_dB;
        atmosphericLossTransmitToReceive_dB;
        
        signalPower_dBW;
        noisePower_dBW;

        signalPower_dBmW;
        noisePower_dBmW;

        signalToNoiseRatio_W;
        signalToNoiseRatio_dBW;

    end

    methods

        %%
        function Update(this)

            this.signalPower_dBW        = pow2db(this.signalPower_W);
            this.noisePower_dBW         = pow2db(this.noisePower_W);

            this.signalPower_dBmW       = this.signalPower_dBW + 30.0;
            this.noisePower_dBmW        = this.noisePower_dBW  + 30.0;

            this.signalToNoiseRatio_W   = this.signalPower_W / this.noisePower_W;
            this.signalToNoiseRatio_dBW = this.signalPower_dBW - this.noisePower_dBW;

        end

    end

end