%%
ClearAll();

%%
antennaParametersTx = AntennaParameters();

antennaParametersTx.antennaName                   = '4ft - Isotropic Element - Tx - Uniform Weighting';
antennaParametersTx.antennaPatternType            = 'Tx Pattern';

antennaParametersTx.rfFrequency                   = 9.4e9;
antennaParametersTx.elementSpacingFactorAzimuth   = 0.5;
antennaParametersTx.elementSpacingFactorElevation = 0.5;
antennaParametersTx.antennaWidth                  = 4 * PhysicalConstants.FT_TO_M;
antennaParametersTx.antennaHeight                 = 0.1;
antennaParametersTx.antennaEfficiencyFactor       = 0.7;
antennaParametersTx.isApplyWindowFunction         = true;
antennaParametersTx.windowFunction                = WindowFunctionType.Uniform;
antennaParametersTx.sidelobeLevel                 = -30.0;
antennaParametersTx.azSteeringAngle_deg           = 0.0;
antennaParametersTx.elSteeringAngle_deg           = 0.0;
antennaParametersTx.azimuthsDeg                   = -20:0.25:20;
antennaParametersTx.elevationsDeg                 = -20:0.25:20;

antennaParametersTx.antennaElement                = phased.IsotropicAntennaElement;
antennaParametersTx.antennaElement.BackBaffled    = true;

%%
antennaModelTx = AntennaModel(antennaParametersTx);

%%
antennaModelTx.GenerateAntennaPattern();

%%
antennaModelTx.PlotAntennaPattern(3000, 2000, 1100);

%%
antennaParametersRx = antennaParametersTx;

antennaParametersRx.antennaName                   = '4ft - Isotropic Element - Rx - Taylor Weighting';
antennaParametersRx.antennaPatternType            = 'Rx Pattern';
antennaParametersRx.windowFunction                = WindowFunctionType.Taylor;

antennaModelRx = AntennaModel(antennaParametersRx);

%%
antennaModelRx.GenerateAntennaPattern();

%%
antennaModelRx.PlotAntennaPattern(4000, 2000, 1200);