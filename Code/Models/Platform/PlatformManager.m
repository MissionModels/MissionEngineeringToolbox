classdef PlatformManager < handle

    properties

        simulationSettings;

    end

    properties

        platformTimes_s;

        platformList;

    end

    methods

        %%
        function this = PlatformManager()

        end

        %%
        function Run(this)

            time_s = this.simulationSettings.timeStart_s;

            this.Initialise(time_s);

            for i=1:numel(this.platformTimes_s)

                time_s = this.platformTimes_s(i);

                this.Update(time_s);

            end

            this.Finalise(time_s);

        end

        %%
        function Initialise(this, time_s)

            this.platformList = PlatformList();

            this.InitialisePlatformTimes();

            for i=1:this.platformList.numberOfPlatforms

                platform = this.platformList.platforms{i};

                platform.Initialise(time_s);

            end

        end

        %%
        function Update(this, time_s)

            for i=1:this.platformList.numberOfPlatforms

                platform = this.platformList.platforms{i};

                platform.Update(time_s);

            end

        end

        %%
        function Finalise(this, time_s)

            for i=1:this.platformList.numberOfPlatforms

                platform = this.platformList.platforms{i};

                platform.Finalise(time_s);

            end

        end

    end

    methods

        %%
        function InitialisePlatformTimes(this)

            ss = this.simulationSettings;

            this.platformTimes_s = ss.timeStart_s:ss.timeStepPlatform_s:ss.timeEnd_s;
            
        end

        %%
        function AddPlatform(this, time_s, platformSettings)

            p = Platform;

            p.platformSettings = platformSettings;
            p.platformTimes_s  = this.platformTimes_s;

            p.Initialise(time_s);

            this.platformList.Add(p);

        end

        %%
        function PlotData(this, figureNumberOffset)

            plotter = PlatformDataPlotter();

            numberOfPlatforms = this.platformList.numberOfPlatforms;

            platformData = cell(numberOfPlatforms, 1);

            for i=1:this.platformList.numberOfPlatforms

                platformData{i} = this.platformList.platforms{i}.platformData;

            end

            plotter.platformData = platformData;

            plotter.PlotData(figureNumberOffset);

        end

    end

end