%%
ClearAll();

%%
hi = RangeEquationModelHarnessInputs();

hi.transmitToTargetRangeMin_m  =   10.0;
hi.transmitToTargetRangeMax_m  = 2000.0;
hi.transmitToTargetRangeStep_m =   10.0;

%%
ii = RangeEquationInputs();

ii.rfSystemId                      = 2;
ii.rfSystemName                    = "Radar 2 : Monstatic Radar";
ii.rfSystemType                    = RfSystemType.MonostaticRadar;
ii.rfFrequency_Hz                  = 9.4e9;
ii.systemLosses_dB                 = 3.0;
ii.transmitPower_W                 = 40.0;
ii.transmitAntennaGain_dB          = 15.0;
ii.pulseWidth_s                    = 100.0e-6;
ii.pulseBandwidth_Hz               = 5.0e6;
ii.numberOfPulses                  = 1;
ii.targetRCS_m2                    = 0.1;
ii.atmosphericLossOneWay_dB_per_km = 0.01;
ii.receiveAntennaGain_dB           = 15.0;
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

%%
ii.rfSystemId                      = 3;
ii.rfSystemName                    = "Radar 2 : Atmos Loss";
ii.atmosphericLossOneWay_dB_per_km = 0.10;

h.Run();

h.PlotData();