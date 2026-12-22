%%
ClearAll();

%%
SimulationSettings_Test_1();

%%
PlatformSettings_Test_1();

%%
s = Simulation();

s.simulationSettings = simulationSettings;
s.platformSettings   = platformSettings;

%%
s.Run();