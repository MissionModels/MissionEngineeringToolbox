classdef RangeEquationModelHarnessBistatic < handle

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

        dataTables;

    end

    methods

        %%
        function this = RangeEquationModelHarnessBistatic()

        end

        %%
        function Run(this)

            hi = this.harnessInputs;
            ii = this.rangeEquationInputs;

            this.rangeEquationModel = RangeEquationModel();
            this.rangeEquationModel.inputs = ii;

            rangeOuter_m = hi.transmitToTargetRangeMin_m:hi.transmitToTargetRangeStep_m:hi.transmitToTargetRangeMax_m;

            nRangesOuter = numel(rangeOuter_m);

            this.dataTables = cell(nRangesOuter, 1);

            for i=1:nRangesOuter

                rOuter_m = rangeOuter_m(i);

                ii.transmitToTargetRange_m = rOuter_m;

                this.RunHarness();
                this.GenerateTables();

                this.dataTables{i} = this.dataTable;

            end

        end

        %%
        function RunHarness(this)

            hi = this.harnessInputs;
            ii = this.rangeEquationInputs;
            m  = this.rangeEquationModel;

            range_m = hi.targetToReceiveRangeMin_m:hi.targetToReceiveRangeStep_m:hi.targetToReceiveRangeMax_m;

            nRanges = numel(range_m);

            this.inputData  = cell(nRanges, 1);
            this.outputData = cell(nRanges, 1);

            for i=1:nRanges

                r_m = range_m(i);

                ii.targetToReceiveRange_m = r_m;

                m.Run();

                this.inputData{i}  = m.inputs.copy();
                this.outputData{i} = m.outputs;

            end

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

            nTables = numel(this.dataTables);

            plotter = RangeEquationDataPlotter();
            
            for i=1:nTables

                d = this.dataTables{i};

                rOuter_m = d.TransmitToTargetRange_m(1);

                plotter.inputs    = this.rangeEquationInputs;
                plotter.dataTable = d;
                
                plotter.extraDisplayNameText = " TxToTarget = " + num2str(rOuter_m);

                plotter.PlotData(figureNumberOffset);

            end

        end

    end

end

