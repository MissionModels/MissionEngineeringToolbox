classdef RangeEquationInputs < matlab.mixin.Copyable

    properties

        %% System:
        rfSystemId;
        rfSystemName;
        rfSystemType;
        rfFrequency_Hz;

        systemLosses_dB;

        %% Tx:
        transmitPower_W;
        transmitAntennaGain_dB;

        %% Waveform:
        pulseWidth_s;
        pulseBandwidth_Hz;
        numberOfPulses;

        %% Target:
        targetRCS_m2;
        transmitToTargetRange_m;
        targetToReceiveRange_m;
        transmitToReceiveRange_m;

        %% Environment:
        atmosphericLossOneWay_dB_per_km;

        %% Receiver:
        receiveAntennaGain_dB;
        receiveNoiseFigure_dB;
        receiveBandwidth_Hz;
        
    end

    properties (Dependent)

        rfWavelength_m;

        systemLosses;

        transmitAntennaGain;

        targetRCS_dBsm;

        receiveAntennaGain;
        receiveNoiseFigure;
        
    end

    methods

        %%
        function Update(this)

            switch this.rfSystemType

                case RfSystemType.MonostaticRadar
                    this.targetToReceiveRange_m   = this.transmitToTargetRange_m;
                    this.transmitToReceiveRange_m = this.transmitToTargetRange_m + this.targetToReceiveRange_m;

                case RfSystemType.BistaticRadar
                    this.transmitToReceiveRange_m = this.transmitToTargetRange_m + this.targetToReceiveRange_m;

                case RfSystemType.DirectLink
                    this.targetToReceiveRange_m   = 0.0;
                    this.targetRCS_m2             = 0.0;
                    this.transmitToReceiveRange_m = this.transmitToTargetRange_m + this.targetToReceiveRange_m;

                otherwise
                    error("Undefined RfSystemType");

            end

        end

    end

    methods

        %%
        function x = get.rfWavelength_m(this)

            x = PhysicalConstants.SpeedOfLight / this.rfFrequency_Hz;

        end

        %%
        function x = get.systemLosses(this)

            x = db2pow(this.systemLosses_dB);

        end

        %%
        function x = get.transmitAntennaGain(this)

            x = db2pow(this.transmitAntennaGain_dB);

        end

        %%
        function x = get.targetRCS_dBsm(this)

            x = pow2db(this.targetRCS_m2);

        end

        %%
        function x = get.receiveAntennaGain(this)

            x = db2pow(this.receiveAntennaGain_dB);

        end

        %%
        function x = get.receiveNoiseFigure(this)

            x = db2pow(this.receiveNoiseFigure_dB);

        end

    end


end