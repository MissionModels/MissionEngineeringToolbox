%%
ClearAll();

%%
lla = LLA(55.0, 11.5);

SystemGlobals.SetLLAOrigin(lla);

%%
positionNED_1 = [1000.0, 2000.0, -4000.0]';

positionLLA_1 = MappingFunctions.ConvertFlatEarthToLLA(positionNED_1);

positionNED_2 = MappingFunctions.ConvertLLAToFlatEarth(positionLLA_1);