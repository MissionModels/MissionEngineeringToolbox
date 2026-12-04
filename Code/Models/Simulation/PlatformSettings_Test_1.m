%%
ps1 = PlatformSettings;

ps1.platformId         = 1001;
ps1.platformName       = "Platform_1";
ps1.initialPositionNED = [   1000.0,    2000.0,  -5000.0]';
ps1.initialVelocityNED = [    200.0,     100.0,     10.0]';
ps1.color              = "b";

%%
ps2 = PlatformSettings;

ps2.platformId         = 1002;
ps2.platformName       = "Platform_2";
ps2.initialPositionNED = [  20000.0,  -10000.0,  -8000.0]';
ps2.initialVelocityNED = [   -200.0,    -100.0,     10.0]';
ps2.color              = "g";

%%
ps3 = PlatformSettings;

ps3.platformId         = 1003;
ps3.platformName       = "Platform_3";
ps3.initialPositionNED = [ 200000.0, -100000.0,  -8000.0]';
ps3.initialVelocityNED = [   -200.0,    -100.0,     10.0]';
ps3.color              = "r";

%%
platformSettings = {};

platformSettings{end+1} = ps1;
platformSettings{end+1} = ps2;
platformSettings{end+1} = ps3;