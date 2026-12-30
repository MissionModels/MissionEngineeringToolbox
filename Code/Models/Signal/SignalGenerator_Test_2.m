%%
ClearAll();

%%
sampleRate_Hz           = 50e6;
startTime_s             = 5e-6;
endTime_s               = 70e-6;
pulseStartTime_s        = 20e-6; 
pulseWidth_s            = 40e-6; 
pulseFrequencyCentre_Hz = 10e6; 
pulseBandwidth_Hz       = 5.0e6; 
pulseChirpDirection     = 1;

%%
s1 = SignalGenerator.GenerateLFMPulseSingle(sampleRate_Hz, startTime_s, endTime_s, pulseStartTime_s, pulseWidth_s, pulseFrequencyCentre_Hz, pulseBandwidth_Hz, pulseChirpDirection);

s1.signalName           = "Signal_1";
s1.rfFrequencyOffset_Hz = 9200e6;

s1.PlotSignal(1000);