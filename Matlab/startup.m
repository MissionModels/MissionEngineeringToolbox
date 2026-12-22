%%
disp('Startup Running...');

%%
set(0, 'DefaultFigureWindowStyle'       , 'docked');
set(0, 'DefaultTextInterpreter'         , 'none');
set(0, 'DefaultLegendInterpreter'       , 'none');
set(0, 'DefaultAxesTickLabelInterpreter', 'none');

%%
rng(0, "simdTwister");

%%
warning('off', 'MATLAB:structOnObject');

dbstop if error;

%% Initialise .NET Core:
% NET.addAssembly('mscorlib');
% dotnetenv('core')

%%
addpath(genpath(pwd));

%%
disp('Startup Finished.');