classdef Platform < handle

    properties

        platformSettings;

    end

    properties

        llaOrigin;

        flightpath;

        platformData;

    end

    methods

        %%
        function Initialise(this, time_s, numberOfRows)

            this.llaOrigin = SystemGlobals.llaOrigin.lla;

            this.InitialiseFlightpath(time_s);

            this.InitialisePlatformData(numberOfRows);

        end

        %%
        function Update(this, time_s)

            this.UpdateFlightpath(time_s);

            this.UpdatePlatformData();

        end

        %%
        function Finalise(this, time_s)

            this.FinalisePlatformData();

        end

    end

    methods

        %%
        function InitialiseFlightpath(this, time_s)

            ps = this.platformSettings;

            f = Flightpath();

            f.platformSettings = ps;
            f.llaOrigin        = this.llaOrigin;

            f.Initialise(time_s);

            this.flightpath = f;

        end

        %%
        function UpdateFlightpath(this, time_s)

            this.flightpath.Update(time_s);

        end

        %%
        function InitialisePlatformData(this, numberOfRows)

            this.platformData = PlatformData();

            this.platformData.platformSettings = this.platformSettings;
            this.platformData.numberOfRows     = numberOfRows;

            this.platformData.Intialise();

        end

        %%
        function UpdatePlatformData(this)

            this.platformData.Update(this.flightpath);

        end

        %%
        function FinalisePlatformData(this)

            this.platformData.Finalise();

        end

    end

end