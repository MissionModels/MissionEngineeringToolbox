%%
ClearAll();

%%
s = Signal(0.01, [ones(100,1); zeros(100, 1)]);

s.signalName = "Signal_1";

%%
s = s * 5;

s.ScaleSignal(10);

s.TimeShift(1.2);

%%
s.PlotSignal(1000);