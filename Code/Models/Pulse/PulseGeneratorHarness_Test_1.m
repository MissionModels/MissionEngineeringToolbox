%%
ClearAll();

%%
outputFileName = "PulseGeneratorHarness_Test_1_CombinedData.csv";

%%
e1 = PulseEmitter();

e1.emitterId                     = 101;
e1.emitterName                   = "Emitter_1";
e1.pulseWidths_s                 = [1.0, 10.0]*1.0e-6;
e1.pulseRepetitionFrequencies_Hz = [1000, 1200];
e1.pulsePowers_W                 = [120.0, 80.0];
e1.pulseFrequencyCentres_Hz      = [9.41, 9.39, 9.42, 9.40]*1.0e9;
e1.pulseBandwidths_Hz            = [5.0, 3.0]*1.0e6;
e1.pulseChirpDirections          = [1, -1];
e1.pulseTimeOffset_s             = 0.001;

%%
e2 = PulseEmitter();

e2.emitterId                     = 102;
e2.emitterName                   = "Emitter_2";
e2.pulseWidths_s                 = [1.0, 10.0]*2.0e-6;
e2.pulseRepetitionFrequencies_Hz = [1000, 800];
e2.pulsePowers_W                 = [50.0, 40.0];
e2.pulseFrequencyCentres_Hz      = [9.41, 9.39, 9.42, 9.40]*1.0e9;
e2.pulseBandwidths_Hz            = [5.0, 3.0]*2.0e6;
e2.pulseChirpDirections          = [1, -1];
e2.pulseTimeOffset_s             = 0.0011;

%%
pulseGeneratorHarness = PulseGeneratorHarness();

pulseGeneratorHarness.pulseEmitters = {e1, e2};

pulseGeneratorHarness.firstPulseTime_s = 1.0;
pulseGeneratorHarness.lastPulseTime_s  = 2.0;

%%
pulseGeneratorHarness.Run();

%%
%pulseGeneratorHarness.PlotData(1000);

%%
%pulseGeneratorHarness.ExportPulseDescriptorsToCsv(outputFileName);

%%
sampleRate_Hz        = 100.0e6;
startTime_s          = 1.1;
endTime_s            = 1.11;
rfFrequencyOffset_Hz = 9380e6;
isAddNoise           = true;
noisePower_dB        = -20.0;

s = pulseGeneratorHarness.GenerateSignal(sampleRate_Hz, startTime_s, endTime_s, rfFrequencyOffset_Hz, isAddNoise, noisePower_dB);

s.PlotSignal(3000);
