classdef StringFunctions < handle

    methods (Static)

        %%
        function namesCapitalised = CapitaliseNames(names)

            namesCapitalised = names;

            for i=1:numel(names)

                char = namesCapitalised{i}(1);

                namesCapitalised{i}(1) = upper(char);

            end

        end

        %%
        function string = ConvertToString(data, formatString)

            if (nargin < 2)
                formatString = '';
            end

            if (isenum(data))
                string = [class(data), '.', char(data)];
            elseif (isnumeric(data))
                if (~isempty(formatString))
                    string = num2str(data, formatString);
                elseif (isequaln(data, fix(data)))
                    string = int2str(data);
                else
                    string = num2str(data);
                end
            elseif (ischar(data))
                string = data;
            elseif (isstring(data))
                string = data;
            elseif (islogical(data))
                string = StringFunctions.LogicalToString(data);
            else
                error('Undefined Type!');
            end

        end

        %%
        function string = LogicalToString(value)

            if (value)
                string = 'true';
            else
                string = 'false';
            end

        end

        %%
        function outputString = FormatString(inputString, dataArray, formatString)

            if (nargin < 3)
                formatString = '';
            end

            outputString = inputString;

            d = dataArray;

            if (isempty(d))
                d = ' ';
            elseif (ischar(d))
                d = {d};
            end

            for i=1:numel(d)

                if (iscell(d))
                    data = d{i};
                else
                    data = d;
                end

                oldString = ['{', int2str(i), '}'];

                newString = StringFunctions.ConvertToString(data, formatString);

                outputString = strrep(outputString, oldString, newString);

            end

        end

    end

end