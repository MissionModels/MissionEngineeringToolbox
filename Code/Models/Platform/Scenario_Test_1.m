%%
ClearAll();

%%
profile on;

%%
ss = SimulationSettings();

%%
ss.timeStart_s          =  10.0;
ss.timeEnd_s            = 610.0;
ss.timeStepPlatform_s   =   0.1;
ss.timeStepFlightpath_s =   0.1;

%%
dateTime = datetime("now");
lla      = LLA(55.0, 11.0);

%%
SystemGlobals.SetDateTimeOrigin(dateTime);
SystemGlobals.SetLLAOrigin(lla);

%%
ps1 = PlatformSettings;

ps1.platformId         = 1001;
ps1.platformName       = "Platform_1";
ps1.initialPositionNED = [ 1000.0, 2000.0, -5000.0]';
ps1.initialVelocityNED = [  200.0,  100.0,    10.0]';

%%
ps2 = PlatformSettings;

ps2.platformId         = 1002;
ps2.platformName       = "Platform_2";
ps2.initialPositionNED = [ 20000.0, -10000.0, -8000.0]';
ps2.initialVelocityNED = [  -200.0,   -100.0,    10.0]';

ps = {ps1, ps2};

%%
scenario = Scenario();

scenario.simulationSettings = ss;
scenario.platformSettings   = ps;

scenario.isPlotData         = false;
scenario.figureNumberOffset = 1000;

%%
profile on;

scenario.Run();

profile report;