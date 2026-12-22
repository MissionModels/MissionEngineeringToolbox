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
            this.numberOfColumns = 52;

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
            x(10) = 0.0;

            x(11) = fd.positionNED(1);
            x(12) = fd.positionNED(2);
            x(13) = fd.positionNED(3);

            x(14) = fd.velocityNED(1);
            x(15) = fd.velocityNED(2);
            x(16) = fd.velocityNED(3);

            x(17) = MathFunctions.GetTotalSpeed (fd.velocityNED(1), fd.velocityNED(2), fd.velocityNED(3));
            x(18) = MathFunctions.GetGroundSpeed(fd.velocityNED(1), fd.velocityNED(2));

            x(19) = x(17) * PhysicalConstants.MS_TO_KPH;
            x(20) = x(18) * PhysicalConstants.MS_TO_KPH;

            x(21) = x(17) * PhysicalConstants.MS_TO_KTS;
            x(22) = x(18) * PhysicalConstants.MS_TO_KTS;

            x(23) = fd.accelerationNED(1);
            x(24) = fd.accelerationNED(2);
            x(25) = fd.accelerationNED(3);

            x(26) = fd.accelerationNED(1) * PhysicalConstants.MS2_TO_G;
            x(27) = fd.accelerationNED(2) * PhysicalConstants.MS2_TO_G;
            x(28) = fd.accelerationNED(3) * PhysicalConstants.MS2_TO_G;

            x(29) = fd.accelerationTBA(1);
            x(30) = fd.accelerationTBA(2);
            x(31) = fd.accelerationTBA(3);

            x(32) = fd.accelerationTBA(1) * PhysicalConstants.MS2_TO_G;
            x(33) = fd.accelerationTBA(2) * PhysicalConstants.MS2_TO_G;
            x(34) = fd.accelerationTBA(3) * PhysicalConstants.MS2_TO_G;

            x(35) = fd.attitudeAngles(1);
            x(36) = fd.attitudeAngles(2);
            x(37) = fd.attitudeAngles(3);

            x(38) = fd.attitudeRates(1);
            x(39) = fd.attitudeRates(2);
            x(40) = fd.attitudeRates(3);

            x(41) = 0.0;
            x(42) = 0.0;
            x(43) = 0.0;

            x(44)  = 0.0;
            x(45) = x(44) * PhysicalConstants.MS_TO_KPH;
            x(46) = x(44) * PhysicalConstants.MS_TO_KTS;

            x(47) = 0.0;
            x(48) = 0.0;
            x(49) = 0.0;

            x(50) = 0.0;
            x(51) = 0.0;
            x(52) = 0.0;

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

            names{19} = 'TotalSpeed_kph';
            names{20} = 'GroundSpeed_kph';

            names{21} = 'TotalSpeed_kts';
            names{22} = 'GroundSpeed_kts';

            names{23} = 'AccelerationNorth_ms2';
            names{24} = 'AccelerationEast_ms2';
            names{25} = 'AccelerationDown_ms2';

            names{26} = 'AccelerationNorth_g';
            names{27} = 'AccelerationEast_g';
            names{28} = 'AccelerationDown_g';

            names{29} = 'AccelerationAxial_ms2';
            names{30} = 'AccelerationLateral_ms2';
            names{31} = 'AccelerationVertical_ms2';

            names{32} = 'AccelerationAxial_g';
            names{33} = 'AccelerationLateral_g';
            names{34} = 'AccelerationVertical_g';

            names{35} = 'HeadingAngle_deg';
            names{36} = 'PitchAngle_deg';
            names{37} = 'BankAngle_deg';

            names{38} = 'HeadingRate_degs';
            names{39} = 'PitchRate_degs';
            names{40} = 'BankRate_degs';

            names{41} = 'HeadingAngleDemand_deg';
            names{42} = 'PitchAngleDemand_deg';
            names{43} = 'BankAngleDemand_deg';

            names{44} = 'TotalSpeedDemand_ms';
            names{45} = 'TotalSpeedDemand_kph';
            names{46} = 'TotalSpeedDemand_kts';

            names{47} = 'AltitudeDemand_m';
            names{48} = 'AltitudeDemand_ft';
            names{49} = 'AltitudeDemand_FL';

            names{50} = 'TargetPlatformId';
            names{51} = 'RangeToGo_m';
            names{52} = 'TimeToGo_s';

        end

    end

end