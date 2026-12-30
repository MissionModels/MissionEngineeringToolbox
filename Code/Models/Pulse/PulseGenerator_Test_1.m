%%
ClearAll();

%%
e = PulseEmitter();

e.pulseEmitterId                = 1;
e.pulseEmitterName              = "Emitter_1";
e.pulseWidths_s                 = [1.0, 10.0]*1.0e-6;
e.pulseRepetitionFrequencies_Hz = [1000, 1200];
e.pulsePowers_W                 = [120.0, 80.0];
e.pulseFrequencyCentres_Hz      = [9.41, 9.39, 9.42, 9.38]*1.0e9;
e.pulseBandwidths_Hz            = [5.0, 3.0]*1.0e6;
e.pulseChirpDirections          = [1, -1];

%%
pulseGenerator = PulseGenerator();

pulseGenerator.pulseEmitter = e;

pulseGenerator.firstPulseTime_s = 1.001;
pulseGenerator.lastPulseTime_s  = 2.0;

%%
pulseGenerator.Run();

%%
pulseGenerator.PlotData(1000);