%%
ClearAll();

%%
s1 = SignalGenerator.GenerateRectangularPulseTrain(20000000, 1.5, 1.8, 1.6, 1.75, [1, 1.2, 1.5]*1.0e-5, [1000, 1200, 1500]);

s1.signalName = "Signal_1";

a = sin(2*pi*s1.t*10).^2 + 0.5;

s1.ApplyAmplitudeScaling(a);

s1.PlotSignal(1000);

%%
s2 = s1.copy();

s2.signalName = "Signal_2";

s2.ApplyTimeShiftToValues(0.0001);

s2.ApplyAmplitudeScaling(0.5);

s2.PlotSignal(1000);

%%
s3 = s1 + s2;

s3.signalName = "CombinedSignal";

s3.PlotSignal(2000);