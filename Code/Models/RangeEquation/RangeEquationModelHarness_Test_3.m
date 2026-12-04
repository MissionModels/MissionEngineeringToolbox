%%
ClearAll();

%%
hi = RangeEquationModelHarnessInputs();

hi.rfSystemType                = RfSystemType.Bistatic;
hi.transmitToTargetRangeMin_m  =  5000.0;
hi.transmitToTargetRangeMax_m  = 15000.0;
hi.transmitToTargetRangeStep_m =  1000.0;
hi.targetToReceiveRangeMin_m   =    10.0;
hi.targetToReceiveRangeMax_m   =  2000.0;
hi.targetToReceiveRangeStep_m  =    10.0;

%%
ii = RangeEquationInputs();

ii.rfSystemId                      = 3;
ii.rfSystemName                    = "Radar 3 : Bistatic";
ii.rfSystemType                    = RfSystemType.Bistatic;
ii.rfFrequency_Hz                  = 9.4e9;
ii.systemLosses_dB                 = 3.0;
ii.transmitPower_W                 = 400.0;
ii.transmitAntennaGain_dB          = 28.0;
ii.pulseWidth_s                    = 100.0e-6;
ii.pulseBandwidth_Hz               = 5.0e6;
ii.numberOfPulses                  = 1;
ii.targetRCS_m2                    = 0.1;
ii.atmosphericLossOneWay_dB_per_km = 0.01;
ii.receiveAntennaGain_dB           = 15.0;
ii.receiveNoiseFigure_dB           = 3.0;
ii.receiveBandwidth_Hz             = 5.0e6;

%%
h = RangeEquationModelHarnessBistatic();

h.harnessInputs       = hi;
h.rangeEquationInputs = ii;

%%
h.Run();

%%
h.PlotData();