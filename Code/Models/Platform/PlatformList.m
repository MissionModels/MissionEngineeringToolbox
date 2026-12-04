classdef PlatformList < handle

    properties

        platforms;

    end

    properties (Dependent)

        numberOfPlatforms;

    end

    methods

        %%
        function this = PlatformList()

            this.platforms = {};

        end

        %%
        function Add(this, platform)

            this.platforms{end+1} = platform;

        end

        %%
        function Remove(this, platformName)

            index = this.FindByPlatformName(platformName);

            this.platforms(index) = [];

        end

        %%
        function index = FindByPlatformName(this, platformName)

            for i=1:this.numberOfPlatforms

                isMatch = matches(this.platforms{i}.platformName, platformName);

                if (isMatch)
                    index = i;
                    return;
                end

            end

            error('PlatformName not found.');

        end

    end

    methods

        %%
        function value = get.numberOfPlatforms(this)

            value = numel(this.platforms);

        end

    end

end