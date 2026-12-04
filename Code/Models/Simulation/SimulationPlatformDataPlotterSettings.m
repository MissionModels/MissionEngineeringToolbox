classdef SimulationPlatformDataPlotterSettings

    properties

        isPlotLookback;
        lookbackTime;

        isPlotLookahead;
        lookaheadTime;

        isShowLabelSummary;
        isShowLabelFull;

    end

    methods

        %%
        function this = SimulationPlatformDataPlotterSettings()

            this.isPlotLookback  = true;
            this.lookbackTime    = 60.0;

            this.isPlotLookahead = true;
            this.lookaheadTime   = 30.0;

            this.isShowLabelSummary = true;
            this.isShowLabelFull    = false;

        end

    end

end