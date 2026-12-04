classdef LLAOrigin < handle

    properties

        lla;

    end

    %%
    methods

        %%
        function this = LLAOrigin(lla)

           if (nargin < 1)
               lla = LLA();
           end

           this.lla = lla;

        end

    end

end