%%
ClearAll();

%%
antennaParameters = AntennaParameters();

antennaParameters.rfFrequency                   = 9.4e9;
antennaParameters.elementSpacingFactorAzimuth   = 0.7;
antennaParameters.elementSpacingFactorElevation = 0.7;
antennaParameters.antennaWidth                  = 8 * PhysicalConstants.FT_TO_M;
antennaParameters.antennaHeight                 = 0.1;
antennaParameters.antennaEfficiencyFactor       = 0.7;
antennaParameters.isApplyWindowFunction         = true;
antennaParameters.windowFunction                = WindowFunctionType.Uniform;
antennaParameters.sidelobeLevel                 = -30.0;
antennaParameters.azSteeringAngle_deg           = 0.0;
antennaParameters.elSteeringAngle_deg           = 0.0;
antennaParameters.azimuthsDeg                   = -20:0.10:20;
antennaParameters.elevationsDeg                 = -40:0.25:40;

%%
antennaParameters.name                          = '8ft - Isotropic Element';
antennaParameters.antennaPatternType            = 'Rx Pattern';
antennaParameters.antennaElement                = phased.IsotropicAntennaElement;
antennaParameters.antennaElement.BackBaffled    = true;

%%
antennaModel = AntennaModel(antennaParameters);

%%
antennaModel.GenerateAntennaPattern();

%%
antennaModel.PlotAntennaPattern(1000);