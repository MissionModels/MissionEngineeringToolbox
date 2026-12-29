classdef RangeEquationModel < handle

    properties

        inputs;

    end

    properties

        outputs;

    end

    methods

        %%
        function this = RangeEquationModel()

        end

        %%
        function Run(this)

            ii = this.inputs;

            ii.Update();

            sp = RangeEquationFunctions.GetSignalPower_W(ii);
            np = RangeEquationFunctions.GetNoisePower_W(ii);

            o = RangeEquationOutputs();

            o.signalPower_W = sp;
            o.noisePower_W  = np;

            o.atmosphericLossTransmitToTarget_dB = RangeEquationFunctions.GetAtmosphericLossOneWay_dB(ii.atmosphericLossOneWay_dB_per_km, ii.transmitToTargetRange_m);
            o.atmosphericLossTargetToReceive_dB  = RangeEquationFunctions.GetAtmosphericLossOneWay_dB(ii.atmosphericLossOneWay_dB_per_km, ii.targetToReceiveRange_m);

            if (ii.rfSystemType == RfSystemType.DirectLink)
                o.atmosphericLossTargetToReceive_dB   = 0.0;
            end

            o.atmosphericLossTransmitToReceive_dB = o.atmosphericLossTransmitToTarget_dB + o.atmosphericLossTargetToReceive_dB;

            o.Update();

            this.outputs = o;

        end

    end

end