%%
ClearAll();

%%
hi = RangeEquationModelHarnessInputs();

hi.transmitToTargetRangeMin_m  =   1000.0;
hi.transmitToTargetRangeMax_m  = 200000.0;
hi.transmitToTargetRangeStep_m =   1000.0;

%%
i1 = RangeEquationInputs();

i1.rfSystemId                      = 1;
i1.rfSystemName                    = "Radar 1 : Monstatic Radar";
i1.rfSystemType                    = RfSystemType.MonostaticRadar;
i1.rfFrequency_Hz                  = 9.4e9;
i1.systemLosses_dB                 = 5.0;
i1.transmitPower_W                 = 8000.0;
i1.transmitAntennaGain_dB          = 37.0;
i1.pulseWidth_s                    = 1.0e-6;
i1.pulseBandwidth_Hz               = 5.0e6;
i1.numberOfPulses                  = 1024;
i1.targetRCS_m2                    = 5.0;
i1.atmosphericLossOneWay_dB_per_km = 0.01;
i1.receiveAntennaGain_dB           = 34.0;
i1.receiveNoiseFigure_dB           = 3.0;
i1.receiveBandwidth_Hz             = 5.0e6;

i1.Update();

%%
h1 = RangeEquationModelHarness();

h1.harnessInputs       = hi;
h1.rangeEquationInputs = i1;

%%
h1.Run();

%%
h1.PlotData();

%%
i2 = RangeEquationInputs();

i2.rfSystemId                      = 2;
i2.rfSystemName                    = "ESM 1";
i2.rfSystemType                    = RfSystemType.DirectLink;
i2.rfFrequency_Hz                  = 9.4e9;
i2.systemLosses_dB                 = 3.0;
i2.transmitPower_W                 = 8000.0;
i2.transmitAntennaGain_dB          = 37.0;
i2.pulseWidth_s                    = 1.0e-6;
i2.pulseBandwidth_Hz               = 5.0e6;
i2.numberOfPulses                  = 1;
i2.atmosphericLossOneWay_dB_per_km = 0.01;
i2.receiveAntennaGain_dB           = 12.0;
i2.receiveNoiseFigure_dB           = 3.0;
i2.receiveBandwidth_Hz             = 50.0e6;

i2.Update();

%%
h2 = RangeEquationModelHarness();

h2.harnessInputs       = hi;
h2.rangeEquationInputs = i2;

%%
h2.Run();

%%
h2.PlotData();

%%
i3 = RangeEquationInputs();

i3.rfSystemId                      = 3;
i3.rfSystemName                    = "Jammer 1";
i3.rfSystemType                    = RfSystemType.DirectLink;
i3.rfFrequency_Hz                  = 9.4e9;
i3.systemLosses_dB                 = 3.0;
i3.transmitPower_W                 = 100.0;
i3.transmitAntennaGain_dB          = 15.0;
i3.atmosphericLossOneWay_dB_per_km = 0.01;
i3.receiveAntennaGain_dB           = 14.0;
i3.receiveNoiseFigure_dB           = 3.0;
i3.receiveBandwidth_Hz             = 5.0e6;

i3.Update();

%%
h3 = RangeEquationModelHarness();

h3.harnessInputs       = hi;
h3.rangeEquationInputs = i3;

%%
h3.Run();

%%
h3.PlotData();