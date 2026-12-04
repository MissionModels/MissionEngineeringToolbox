classdef TableFunctions

    methods (Static)

        %%
        function t = ConvertCellArrayToTable(objectArray, isCapitaliseNames)

            if (nargin < 2)
                isCapitaliseNames = false;
            end

            numberOfObjects = numel(objectArray);

            blankObject = objectArray{1};

            blankStruct = struct(blankObject);

            s(numberOfObjects, 1) = blankStruct;

            for i=1:numberOfObjects

                o = objectArray{i};
            
                s(i) = struct(o);

            end

            t = struct2table(s);

            if (isCapitaliseNames)

                variableNamesCapitalised = StringFunctions.CapitaliseNames(t.Properties.VariableNames);

                t.Properties.VariableNames = variableNamesCapitalised;

            end
            
        end

        %%
        function t = CapitaliseTableVariableNames(t)

            variableNames = t.Properties.VariableNames;

            variableNamesCapitalised = StringUtilities.CapitaliseNames(variableNames);

            t.Properties.VariableNames = variableNamesCapitalised;

        end

    end

end