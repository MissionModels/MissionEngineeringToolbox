%%
ClearAll();

%%
s = SignalGenerator.GenerateRectangularPulseTrain(1000, 1.5, 1.8, [1, 1.2, 1.5]*10.0e-3, [1.6, 1.65, 1.7]);

s.signalName = "Signal_1";

%%
s.PlotSignal(1000);