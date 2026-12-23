classdef Scenario < handle

    properties

        simulationSettings;
        platformSettings;

        isPlotData;
        figureNumberOffset;

    end

    properties

        platformManager;

        times_s;
        time_s;

        updateCounterMax;

    end

    methods

        %%
        function this = Scenario()

            this.isPlotData         = false;
            this.figureNumberOffset = 1000;

        end

        %%
        function Run(this)

            %%
            Log.Information(0, "Scenario Running...");
            Log.Information();

            %%
            this.Initialise();

            %%
            this.RunTimeSteps();

            %%
            this.Finalise();

            %%
            this.PlotData();

            %%
            Log.Information(0, "Scenario Finished.");
            Log.Information();

        end

        %%
        function Initialise(this)

            %%
            Log.Information(1, "Initialise...");

            %%
            ss = this.simulationSettings;

            %%
            lla = LLA(ss.latitudeOrigin_deg, ss.longitudeOrigin_deg);

            dateTimeOrigin = datetime(ss.dateTimeOrigin, "TimeZone", "UTC", "Format", "dd-MMM-uuuu HH:mm:ss.SSS");

            SystemGlobals.SetDateTimeOrigin(dateTimeOrigin);
            SystemGlobals.SetLLAOrigin(lla);

            %%
            this.times_s = ss.timeStart_s:ss.timeStepPlatform_s:ss.timeEnd_s;

            this.time_s = this.times_s(1);

            %%
            this.updateCounterMax = round(ss.displayTimeStep_s / ss.timeStepPlatform_s);

            %%
            pm = PlatformManager();

            pm.simulationSettings = this.simulationSettings;

            pm.Initialise(this.time_s);

            for i=1:numel(this.platformSettings)

                ps = this.platformSettings{i};

                ps.UpdateSettings();

                pm.AddPlatform(this.time_s, ps);

            end

            this.platformManager = pm;

            Log.Information(1, "Done.");
            Log.Information();

        end

        %%
        function RunTimeSteps(this)

            %%
            Log.Information(1, "Time Stepping...");

            updateCounter = 0;

            nTimes = numel(this.times_s);

            for i=1:nTimes

                this.time_s = this.times_s(i);

                if (mod(updateCounter, this.updateCounterMax) == 0)
                    Log.Information(2, "Time = {1}s", sprintf("%7.2f", this.time_s));
                end

                this.platformManager.Update(this.time_s);

                updateCounter = updateCounter + 1;

            end

            Log.Information(1, "Done.");
            Log.Information();

        end

        %%
        function Finalise(this)

            %%
            Log.Information(1, "Finalise...");

            %%
            this.platformManager.Finalise(this.time_s);

            %%
            Log.Information(1, "Done.");
            Log.Information();

        end

        %%
        function PlotData(this)

            %%
            if (~this.isPlotData)
                return;
            end

            %%
            this.PlotPlatformData(this.figureNumberOffset);

        end

        %%
        function PlotPlatformData(this, figureNumberOffset)

            %%
            Log.Information(1, "Plotting Data...");

            %%
            this.platformManager.PlotData(figureNumberOffset);

            %%
            Log.Information(1, "Done.");
            Log.Information();

        end

    end

end