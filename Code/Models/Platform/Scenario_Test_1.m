%%
ClearAll();

%%
profile on;

%%
ss = SimulationSettings();

%%
ss.simulationName       = "Simulation 1";
ss.dateTimeOrigin       = "31-Dec-2026 23:59:00";
ss.latitudeOrigin_deg   =  55.0;
ss.longitudeOrigin_deg  =  11.0;
ss.timeStart_s          =  10.0;
ss.timeEnd_s            = 350.0;
ss.timeStepPlatform_s   =   0.1;
ss.displayTimeStep_s    =  10.0;

%%
ps1 = PlatformSettings();

ps1.platformId         = 1001;
ps1.platformName       = "Platform_1";
ps1.initialPositionNED = [ 1000.0, 2000.0, -5000.0]';
ps1.initialVelocityNED = [  200.0,  100.0,    10.0]';

%%
ps2 = PlatformSettings();

ps2.platformId         = 1002;
ps2.platformName       = "Platform_2";
ps2.initialPositionNED = [ 20000.0, -10000.0, -8000.0]';
ps2.totalSpeed_ms      = 300.0;
ps2.headingAngle_deg   = -135.0;
ps2.pitchAngle_deg     = 10.0;
ps2.altitude_FL        = 150;

ps = {ps1, ps2};

%%
scenario = Scenario();

scenario.simulationSettings = ss;
scenario.platformSettings   = ps;

%%
profile on;

scenario.Run();

profile report;

%%
profile on;

scenario.isPlotData         = true;
scenario.figureNumberOffset = 1000;

scenario.PlotData();

profile report;