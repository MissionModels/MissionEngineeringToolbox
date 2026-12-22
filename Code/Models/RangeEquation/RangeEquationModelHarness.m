classdef RangeEquationModelHarness < handle

    properties

        harnessInputs;
        rangeEquationInputs;

    end

    properties

        rangeEquationModel;

        inputData;
        outputData;

        inputTable;
        outputTable;

        dataTable;

    end

    methods

        %%
        function this = RangeEquationModelHarness()

        end

        %%
        function Run(this)

            this.RunHarness();
            this.GenerateTables();

        end

        %%
        function RunHarness(this)

            hi = this.harnessInputs;
            ii = this.rangeEquationInputs;

            m = RangeEquationModel();

            m.inputs = ii;

            range_1_m = hi.transmitToTargetRangeMin_m:hi.transmitToTargetRangeStep_m:hi.transmitToTargetRangeMax_m;

            nRanges_1 = numel(range_1_m);

            this.inputData  = cell(nRanges_1, 1);
            this.outputData = cell(nRanges_1, 1);

            for i=1:nRanges_1

                r1_m = range_1_m(i);

                ii.transmitToTargetRange_m = r1_m;

                m.Run();

                this.inputData{i}  = m.inputs.copy();
                this.outputData{i} = m.outputs;

            end

            this.rangeEquationModel = m;

        end

        %%
        function GenerateTables(this)

            this.inputTable  = TableFunctions.ConvertCellArrayToTable(this.inputData , true);
            this.outputTable = TableFunctions.ConvertCellArrayToTable(this.outputData, true);

            this.dataTable   = [this.inputTable, this.outputTable];

        end

        %%
        function PlotData(this, figureNumberOffset)

            if (nargin < 2)
                figureNumberOffset = 0;
            end

            plotter = RangeEquationDataPlotter();

            plotter.inputs = this.rangeEquationInputs;
            plotter.dataTable = this.dataTable;

            plotter.PlotData(figureNumberOffset);

        end

    end

end

