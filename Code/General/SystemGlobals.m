classdef SystemGlobals < handle

    properties (Constant)

        dateTimeOrigin = DateTimeOrigin();
        llaOrigin      = LLAOrigin();

    end

    methods (Static)

        %%
        function SetDateTimeOrigin(dateTime)

            h = SystemGlobals.dateTimeOrigin;

            h.dateTime = dateTime;

        end

        %%
        function SetLLAOrigin(lla)

            h = SystemGlobals.llaOrigin;

            h.lla = lla;

        end

    end

end