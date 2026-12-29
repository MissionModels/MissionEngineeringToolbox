%%
ClearAll();

%%
s = SignalGenerator.GenerateRectangularPulseTrain(20000000, 1.5, 1.8, 1.6, 1.75, [1, 1.2, 1.5]*1.0e-5, [1000, 1200, 1500]);

s.signalName = "Signal_1";

a = sin(2*pi*s.t*10).^2 + 0.5;

s.ScaleSignal(a);

%%
s.PlotSignal(1000);