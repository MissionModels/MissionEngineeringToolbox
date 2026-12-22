classdef Log < handle

    methods (Static)

        %%
        function Information(indentationLevel, messageString, parameters)

            if (nargin < 1)
                disp(" ");
                return;
            end

            if (nargin < 3)
                parameters = [];
            end

            paddingLeft = string(blanks(indentationLevel * 3));

            if (isempty(parameters))
                s = messageString;
            else
                s = StringFunctions.FormatString(messageString, parameters);
            end

            s = paddingLeft +  s;

            disp(s);

        end

    end

end