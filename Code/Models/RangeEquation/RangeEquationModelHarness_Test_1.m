%%
ClearAll();

%%
hi = RangeEquationModelHarnessInputs();

hi.transmitToTargetRangeMin_m  =   1000.0;
hi.transmitToTargetRangeMax_m  = 200000.0;
hi.transmitToTargetRangeStep_m =   1000.0;

%%
ii = RangeEquationInputs();

ii.rfSystemId                      = 1;
ii.rfSystemName                    = "Radar 1 : Monstatic Radar";
ii.rfSystemType                    = RfSystemType.MonostaticRadar;
ii.rfFrequency_Hz                  = 9.4e9;
ii.systemLosses_dB                 = 3.0;
ii.transmitPower_W                 = 8000.0;
ii.transmitAntennaGain_dB          = 37.0;
ii.pulseWidth_s                    = 1.0e-6;
ii.pulseBandwidth_Hz               = 5.0e6;
ii.numberOfPulses                  = 1024;
ii.targetRCS_m2                    = 5.0;
ii.transmitToTargetRange_m         = 100000.0;
ii.atmosphericLossOneWay_dB_per_km = 0.01;
ii.receiveAntennaGain_dB           = 34.0;
ii.receiveNoiseFigure_dB           = 3.0;
ii.receiveBandwidth_Hz             = 5.0e6;

ii.Update();

%%
h = RangeEquationModelHarness();

h.harnessInputs       = hi;
h.rangeEquationInputs = ii;

%%
h.Run();

%%
h.PlotData();