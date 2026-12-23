classdef PlatformData < handle

    properties

        platformSettings;

    end

    properties

        platformDataArray;
        platformDataTable;

    end

    properties

        numberOfRows;
        numberOfColumns;

        rowIndex;

    end
        
    methods

        %%
        function this = PlatformData()

            this.numberOfRows    = 10000;
            this.numberOfColumns = 55;

        end

        %%
        function Intialise(this)

            this.platformDataArray = zeros(this.numberOfRows, this.numberOfColumns);

            this.rowIndex = 0;

        end

        %%
        function Update(this, flightpath)

            this.rowIndex = this.rowIndex + 1;

            x = this.GetPlatformDataVector(flightpath);

            this.platformDataArray(this.rowIndex, :) = x;

        end

        %%
        function Finalise(this)

            this.platformDataTable = this.GetPlatformDataTable();  

        end

    end

    methods

        %%
        function x = GetPlatformDataVector(this, flightpath)

            ps = this.platformSettings;
            fd = flightpath.flightpathData;

            x = zeros(1, 25);

            x( 1) = ps.platformId;
            x( 2) = 0.0;

            x( 3) = fd.simulationTime_s;
            x( 4) = 0.0;
            x( 5) = 0.0;

            x( 6) = fd.positionLLA(1);
            x( 7) = fd.positionLLA(2);
            x( 8) = fd.positionLLA(3);

            x( 9) = fd.positionLLA(3) * PhysicalConstants.M_TO_FT;
            x(10) = MathFunctions.GetFlightLevelFromAltitudeInFeet(x(9));

            x(11) = fd.positionNED(1);
            x(12) = fd.positionNED(2);
            x(13) = fd.positionNED(3);

            x(14) = fd.velocityNED(1);
            x(15) = fd.velocityNED(2);
            x(16) = fd.velocityNED(3);

            x(17) = MathFunctions.GetTotalSpeed (fd.velocityNED(1), fd.velocityNED(2), fd.velocityNED(3));
            x(18) = MathFunctions.GetGroundSpeed(fd.velocityNED(1), fd.velocityNED(2));
            x(19) = -x(16);

            x(20) = x(17) * PhysicalConstants.MS_TO_KPH;
            x(21) = x(18) * PhysicalConstants.MS_TO_KPH;
            x(22) = x(19) * PhysicalConstants.MS_TO_KPH;

            x(23) = x(17) * PhysicalConstants.MS_TO_KTS;
            x(24) = x(18) * PhysicalConstants.MS_TO_KTS;
            x(25) = x(19) * PhysicalConstants.MS_TO_KTS;

            x(26) = fd.accelerationNED(1);
            x(27) = fd.accelerationNED(2);
            x(28) = fd.accelerationNED(3);

            x(29) = fd.accelerationNED(1) * PhysicalConstants.MS2_TO_G;
            x(30) = fd.accelerationNED(2) * PhysicalConstants.MS2_TO_G;
            x(31) = fd.accelerationNED(3) * PhysicalConstants.MS2_TO_G;

            x(32) = fd.accelerationTBA(1);
            x(33) = fd.accelerationTBA(2);
            x(34) = fd.accelerationTBA(3);

            x(35) = fd.accelerationTBA(1) * PhysicalConstants.MS2_TO_G;
            x(36) = fd.accelerationTBA(2) * PhysicalConstants.MS2_TO_G;
            x(37) = fd.accelerationTBA(3) * PhysicalConstants.MS2_TO_G;

            x(38) = fd.attitudeAngles(1);
            x(39) = fd.attitudeAngles(2);
            x(40) = fd.attitudeAngles(3);

            x(41) = fd.attitudeRates(1);
            x(42) = fd.attitudeRates(2);
            x(43) = fd.attitudeRates(3);

            x(44) = 0.0;
            x(45) = 0.0;
            x(46) = 0.0;

            x(47)  = 0.0;
            x(48) = x(44) * PhysicalConstants.MS_TO_KPH;
            x(49) = x(44) * PhysicalConstants.MS_TO_KTS;

            x(50) = 0.0;
            x(51) = 0.0;
            x(52) = 0.0;

            x(53) = 0.0;
            x(54) = 0.0;
            x(55) = 0.0;

        end

        %%
        function t = GetPlatformDataTable(this)

            variableNames = this.GetPlatformDataVariableNames();

            dataArray = this.platformDataArray(1:this.rowIndex, :);

            t = array2table(dataArray, VariableNames=variableNames);

            datetimeOrigin = SystemGlobals.dateTimeOrigin.dateTime;

            posixTimeOrigin = posixtime(datetimeOrigin);

            t.PlatformName    = string(t.PlatformName);
            t.PlatformName(:) = this.platformSettings.platformName;

            t.SimulationTimePosix_s  = posixTimeOrigin + t.SimulationTime_s;
            t.SimulationDateTime_UTC =  datetimeOrigin + seconds(t.SimulationTime_s);

        end
        
        %%
        function names = GetPlatformDataVariableNames(this)

            names = cell(this.numberOfColumns, 1);

            names{ 1} = 'PlatformId';
            names{ 2} = 'PlatformName';

            names{ 3} = 'SimulationTime_s';
            names{ 4} = 'SimulationTimePosix_s';
            names{ 5} = 'SimulationDateTime_UTC';

            names{ 6} = 'Latitude_deg';
            names{ 7} = 'Longitude_deg';
            names{ 8} = 'Altitude_m';
            names{ 9} = 'Altitude_ft';
            names{10} = 'Altitude_FL';

            names{11} = 'PositionNorth_m';
            names{12} = 'PositionEast_m';
            names{13} = 'PositionDown_m';

            names{14} = 'VelocityNorth_ms';
            names{15} = 'VelocityEast_ms';
            names{16} = 'VelocityDown_ms';

            names{17} = 'TotalSpeed_ms';
            names{18} = 'GroundSpeed_ms';
            names{19} = 'VerticalSpeed_ms';

            names{20} = 'TotalSpeed_kph';
            names{21} = 'GroundSpeed_kph';
            names{22} = 'VerticalSpeed_kph';

            names{23} = 'TotalSpeed_kts';
            names{24} = 'GroundSpeed_kts';
            names{25} = 'VerticalSpeed_kts';

            names{26} = 'AccelerationNorth_ms2';
            names{27} = 'AccelerationEast_ms2';
            names{28} = 'AccelerationDown_ms2';

            names{29} = 'AccelerationNorth_g';
            names{30} = 'AccelerationEast_g';
            names{31} = 'AccelerationDown_g';

            names{32} = 'AccelerationAxial_ms2';
            names{33} = 'AccelerationLateral_ms2';
            names{34} = 'AccelerationVertical_ms2';

            names{35} = 'AccelerationAxial_g';
            names{36} = 'AccelerationLateral_g';
            names{37} = 'AccelerationVertical_g';

            names{38} = 'HeadingAngle_deg';
            names{39} = 'PitchAngle_deg';
            names{40} = 'BankAngle_deg';

            names{41} = 'HeadingRate_degs';
            names{42} = 'PitchRate_degs';
            names{43} = 'BankRate_degs';

            names{44} = 'HeadingAngleDemand_deg';
            names{45} = 'PitchAngleDemand_deg';
            names{46} = 'BankAngleDemand_deg';

            names{47} = 'TotalSpeedDemand_ms';
            names{48} = 'TotalSpeedDemand_kph';
            names{49} = 'TotalSpeedDemand_kts';

            names{50} = 'AltitudeDemand_m';
            names{51} = 'AltitudeDemand_ft';
            names{52} = 'AltitudeDemand_FL';

            names{53} = 'TargetPlatformId';
            names{54} = 'RangeToGo_m';
            names{55} = 'TimeToGo_s';

        end

    end

end