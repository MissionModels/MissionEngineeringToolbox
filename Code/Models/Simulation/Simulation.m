classdef Simulation < handle

    properties

        simulationSettings;
        platformSettings;

    end

    properties

        dateTimeOrigin;
        llaOrigin;

        time_s;

        platformManager;

        displayCounter;
        displayTime_s;

        simulationData;

    end

    methods

        %%
        function this = Simulation()

        end

        %%
        function Run(this)

            ss = this.simulationSettings;

            this.time_s = ss.timeStart_s;

            Log.Information(0, "Simulation Started...");
            Log.Information();

            Log.Information(1, "Initialise...");

            this.Initialise(this.time_s);

            Log.Information(1, "Done.");
            Log.Information();

            Log.Information(1, "Running...");

            while (this.time_s <= ss.timeEnd_s)

                this.DisplayTimeStep(this.time_s);

                this.Update(this.time_s);

                this.time_s = this.time_s + ss.timeStepPlatform_s;

            end

            Log.Information(1, "Done.");
            Log.Information();

            Log.Information(1, "Finalise...");
            Log.Information();

            this.Finalise(this.time_s);

            Log.Information(1, "Done.");
            Log.Information();

            Log.Information(0, "Simulation Finished.");
            Log.Information();

        end

        %%
        function Initialise(this, time_s)

            ss = this.simulationSettings;

            this.dateTimeOrigin = datetime(this.simulationSettings.dateTimeOrigin);

            this.llaOrigin = LLA(ss.latitudeOrigin_deg, ss.longitudeOrigin_deg, 0.0);

            SystemGlobals.SetDateTimeOrigin(this.dateTimeOrigin);
            SystemGlobals.SetLLAOrigin(this.llaOrigin);

            this.platformManager = PlatformManager();

            this.platformManager.simulationSettings = ss;

            this.platformManager.Initialise(time_s);

            for i=1:numel(this.platformSettings)

                ps = this.platformSettings{i};

                this.platformManager.AddPlatform(time_s, ps);

            end

            this.displayCounter = 0;
            this.displayTime_s  = time_s;

        end

        %%
        function Update(this, time_s)
           
            this.platformManager.Update(time_s);

        end

        %%
        function Finalise(this, time_s)

            this.platformManager.Finalise(time_s);

            this.CreateSimulationData();

            this.SaveSimulationData();

        end

    end

    methods

        %%
        function CreateSimulationData(this)

            Log.Information(2, "Creating Simulation Data...");

            sd = SimulationData();

            pd = SimulationPlatformData();

            pd.numberOfPlatforms = this.platformManager.platformList.numberOfPlatforms;

            pd.platformIds        = zeros(pd.numberOfPlatforms, 1);
            pd.platformNames      =  cell(pd.numberOfPlatforms, 1);
            pd.platformSettings   =  cell(pd.numberOfPlatforms, 1);
            pd.platformDataTables =  cell(pd.numberOfPlatforms, 1);

            for i=1:pd.numberOfPlatforms

                p = this.platformManager.platformList.platforms{i};

                pd.platformIds(i)        = p.platformSettings.platformId;
                pd.platformNames{i}      = p.platformSettings.platformName;
                pd.platformSettings{i}   = p.platformSettings;
                pd.platformDataTables{i} = this.platformManager.platformList.platforms{i}.platformData.platformDataTable;

            end

            sd.simulationSettings     = this.simulationSettings;
            sd.simulationPlatformData = pd;

            this.simulationData = sd;

            Log.Information(2, "Done.");
            Log.Information();

        end

        %%
        function SaveSimulationData(this)

            simulationData = this.simulationData;

            fileName = simulationData.simulationSettings.simulationName + ".mat";

            Log.Information(2, "Saving Simulation Data...");
            Log.Information(3, char(fileName));

            save(fileName, "simulationData");

            Log.Information(2, "Done.");
            Log.Information();

        end

        %%
        function DisplayTimeStep(this, time_s)

            delta_t = abs(time_s - this.displayTime_s);

            if (delta_t <= 0.001)

                timeString = num2str(time_s, '%03.0f');

                Log.Information(2, "Time = {1}s", timeString);

                this.displayCounter = this.displayCounter + 1;

                this.displayTime_s = this.simulationSettings.displayTimeStep_s * this.displayCounter + this.simulationSettings.timeStart_s;

            end

        end

    end

end