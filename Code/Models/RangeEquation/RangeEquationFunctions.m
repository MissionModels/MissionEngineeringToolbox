classdef RangeEquationFunctions < handle

    methods (Static)

        %%
        function signalPower_W = GetSignalPower_W(rangeEquationInputs)

            ii = rangeEquationInputs;

            txToTargetRange_m = ii.transmitToTargetRange_m;
            targetToRxRange_m = ii.targetToReceiveRange_m;

            signalPower_W = RangeEquationFunctions.GetSignalPowerRadar_W(rangeEquationInputs, txToTargetRange_m, targetToRxRange_m);

        end

        %%
        function signalPower_W = GetSignalPowerRadar_W(rangeEquationInputs, txToTargetRange_m, targetToRxRange_m)

             ii = rangeEquationInputs;

             num = ii.transmitPower_W * ii.transmitAntennaGain * ii.receiveAntennaGain * ii.rfWavelength_m * ii.rfWavelength_m * ii.pulseWidth_s * ii.pulseBandwidth_Hz * ii.targetRCS_m2 * ii.numberOfPulses;
 
             den = (4*pi).^3 * (txToTargetRange_m)^2 * (targetToRxRange_m).^2 * ii.systemLosses;

             signalPower_W = num / den;

             atmosphericLossTxToTarget_dB = RangeEquationFunctions.GetAtmosphericLossOneWay_dB(ii.atmosphericLossOneWay_dB_per_km, txToTargetRange_m);
             atmosphericLossTargetToRx_dB = RangeEquationFunctions.GetAtmosphericLossOneWay_dB(ii.atmosphericLossOneWay_dB_per_km, targetToRxRange_m);

             atmosphericLoss_dB = atmosphericLossTxToTarget_dB + atmosphericLossTargetToRx_dB;

             atmosphericLossFactor = db2pow(atmosphericLoss_dB);

             signalPower_W = signalPower_W / atmosphericLossFactor;

        end

        %%
        function noisePower_W = GetNoisePower_W(rangeEquationInputs)

            ii = rangeEquationInputs;

            noisePower_W = PhysicalConstants.BoltzmannsConstant * PhysicalConstants.StandardReferenceTemperature * ii.receiveNoiseFigure * ii.receiveBandwidth_Hz;

        end

        %%
        function atmosphericLoss_dB = GetAtmosphericLossOneWay_dB(atmosphericLossOneWay_dB_per_km, range_m)
            
            range_km = range_m / 1000.0;

            atmosphericLoss_dB = atmosphericLossOneWay_dB_per_km * range_km;

        end

    end
 
end