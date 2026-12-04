classdef DateTimeOrigin < handle

    properties

        dateTime;

    end

    methods

        %%
        function this = DateTimeOrigin(dateTime)

            if (nargin < 1)
                dateTime = datetime("now");
            end

            this.dateTime = dateTime;
            
        end

    end

end