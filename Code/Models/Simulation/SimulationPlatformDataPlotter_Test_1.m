%%
ClearAll();

%%
load("Simulation_Test_1.mat");

%%
axes = geoaxes;
hold on;

%%
sp = SimulationPlatformDataPlotter();

sp.simulationSettings     = simulationData.simulationSettings;
sp.simulationPlatformData = simulationData.simulationPlatformData;
sp.axes                   = axes;

%%
sp.Initialise();

times_s = 10:1:100;

for i=1:numel(times_s)

    time_s = times_s(i);

    sp.PlotPlatformData(time_s);

    drawnow;

end