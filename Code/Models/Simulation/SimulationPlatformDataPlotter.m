classdef SimulationPlatformDataPlotter < handle

    properties

        simulationPlatformData;

        simulationSettings;

        settings;

        axes;

    end

    properties

        numberOfPlatforms;

        platformHandlesCurrent;
        platformHandlesLookback;
        platformHandlesLookahead;
        platformHandlesLabel;

    end

    methods

        %%
        function Initialise(this)

            this.numberOfPlatforms = this.simulationPlatformData.numberOfPlatforms;

            this.platformHandlesCurrent   = cell(this.numberOfPlatforms, 1);
            this.platformHandlesLookback  = cell(this.numberOfPlatforms, 1);
            this.platformHandlesLookahead = cell(this.numberOfPlatforms, 1);
            this.platformHandlesLabel     = cell(this.numberOfPlatforms, 1);

            ss = this.simulationSettings;

            this.axes.MapCenter = [ss.latitudeOrigin_deg, ss.longitudeOrigin_deg];
            this.axes.ZoomLevel = 7;

        end

        %%
        function PlotPlatformData(this, time_s)

            for i=1:this.simulationPlatformData.numberOfPlatforms

                t = this.simulationPlatformData.platformDataTables{i};

                tt = this.GetPlatformDataTableCurrent(t, time_s);

                this.PlotPlatformDataCurrent(i, tt);

                tt = this.GetPlatformDataTableLookback(t, time_s);

                this.PlotPlatformDataLookback(i, tt);

                tt = this.GetPlatformDataTableLookahead(t, time_s);

                this.PlotPlatformDataLookahead(i, tt);

            end

        end

        %%
        function PlotPlatformDataCurrent(this, i, t)

            h = this.platformHandlesCurrent{i};

            if (isempty(h))

                ps = this.simulationPlatformData.platformSettings{i};

                h = geoplot(this.axes, t.Latitude_deg, t.Longitude_deg, Marker="square", MarkerSize=15, Color=ps.platformColor, DisplayName=ps.platformName);

                this.platformHandlesCurrent{i} = h;

            else

                h.LatitudeData  = t.Latitude_deg;
                h.LongitudeData = t.Longitude_deg;

            end

        end

        %%
        function tt = GetPlatformDataTableCurrent(this, t, time_s)

            indices = find(t.SimulationTime_s >= time_s);

            tt = t(indices(1), :);

        end

        %%
        function PlotPlatformDataLookback(this, i, t)

            h = this.platformHandlesLookback{i};

            if (isempty(h))

                ps = this.simulationPlatformData.platformSettings{i};

                h = geoplot(this.axes, t.Latitude_deg, t.Longitude_deg, Marker="none", MarkerSize=15, Color=ps.platformColor, DisplayName=ps.platformName);

                this.platformHandlesLookback{i} = h;

            else

                h.LatitudeData  = t.Latitude_deg;
                h.LongitudeData = t.Longitude_deg;

            end

        end

        %%
        function tt = GetPlatformDataTableLookback(this, t, time_s)

            indices = t.SimulationTime_s <= time_s;

            tt = t(indices, :);

        end

        %%
        function PlotPlatformDataLookahead(this, i, t)

            h = this.platformHandlesLookahead{i};

            if (isempty(h))

                ps = this.simulationPlatformData.platformSettings{i};

                h = geoplot(this.axes, t.Latitude_deg, t.Longitude_deg, Marker="none", MarkerSize=15, Color=ps.platformColor, DisplayName=ps.platformName, LineStyle="--");

                this.platformHandlesLookahead{i} = h;

            else

                h.LatitudeData  = t.Latitude_deg;
                h.LongitudeData = t.Longitude_deg;

            end

        end

        %%
        function tt = GetPlatformDataTableLookahead(this, t, time_s)

            indices = t.SimulationTime_s > time_s;

            tt = t(indices, :);

        end
        
    end

end