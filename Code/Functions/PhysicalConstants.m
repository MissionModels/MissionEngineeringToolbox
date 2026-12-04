classdef PhysicalConstants

    properties (Constant)

        %%
        SpeedOfLightVacuum      = 299792458.0;
        SpeedOfLightApproximate = 3.0e8;
        SpeedOfLight            = PhysicalConstants.SpeedOfLightApproximate;

        BoltzmannsConstant      = 1.38064852e-23;

        StandardReferenceTemperature = 290.0;

        DegreesToRadians      = pi/180;
        RadiansToDegrees      = 180/pi;

        EarthRadiusEquatorial = 6378137.0;
        EarthRadiusPolar      = 6356752.3;
        EarthRadiusMean       = 6371008.8;
        EarthRadiusFourThirds = PhysicalConstants.EarthRadiusMean * 4/3;

        EarthFlatteningFactor = 1 / (298.257223562);

        %%
        RAD_TO_DEG = 180 / pi;
        DEG_TO_RAD = 1 / PhysicalConstants.RAD_TO_DEG;

        M_TO_FT = 1 / 0.3048;
        FT_TO_M = 1 / PhysicalConstants.M_TO_FT;

        M_TO_KM = 1 / 1000;
        KM_TO_M = 1 / PhysicalConstants.M_TO_KM;

        M_TO_NM = 1 / 1852;
        NM_TO_M = 1 / PhysicalConstants.M_TO_NM;

        MS_TO_KPH = 3600 / 1000;
        KPH_TO_MS = 1 / PhysicalConstants.MS_TO_KPH;

        MS_TO_KTS = 3600 / 1852;
        KTS_TO_MS = 1 / PhysicalConstants.MS_TO_KTS;

        MS_TO_MPH = 3600 / 1609.34;
        MPH_TO_MS = 1 / PhysicalConstants.MS_TO_MPH;

        MS2_TO_G = 1 / 10.0;
        G_TO_MS2 = 1 / PhysicalConstants.MS2_TO_G;

        RAD_TO_REV = 1 / (2*pi);
        REV_TO_RAD = 1 / PhysicalConstants.RAD_TO_REV;

        DEG_TO_REV = 1 / 360;
        REV_TO_DEG = 1 / PhysicalConstants.DEG_TO_REV;

        REV_TO_RPM = 60.0;
        RPM_TO_REV = 1 / PhysicalConstants.REV_TO_RPM;

        RAD_TO_RPM = PhysicalConstants.RAD_TO_REV * PhysicalConstants.REV_TO_RPM;
        RPM_TO_RAD = 1 / PhysicalConstants.RAD_TO_RPM;

        DEG_TO_RPM = PhysicalConstants.DEG_TO_REV * PhysicalConstants.REV_TO_RPM;
        RPM_TO_DEG = 1 / PhysicalConstants.DEG_TO_RPM;

    end

end