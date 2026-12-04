classdef WindowFunctions < handle

    methods (Static)

        %%
        function window = GetUniformWindow(numberOfElementsAzimuth, numberOfElementsElevation)

            window = ones(numberOfElementsElevation, numberOfElementsAzimuth);

        end

        %%
        function window = GetTaylorWindow(nbar, sidelobeLevel, numberOfElementsAzimuth, numberOfElementsElevation)

            sidelobeLevel = -abs(sidelobeLevel);

            nx = numberOfElementsAzimuth;
            ny = numberOfElementsElevation;

            winx = taylorwin(nx, nbar, sidelobeLevel);
            winy = taylorwin(ny, nbar, sidelobeLevel);

            window = winx*winy.';

            window = window';

            window = window / max(window(:));

        end

        %%
        function window = GetChebyshevWindow(sidelobeLevel, numberOfElementsAzimuth, numberOfElementsElevation)

            sidelobeLevel = abs(sidelobeLevel);

            nx = numberOfElementsAzimuth;
            ny = numberOfElementsElevation;

            winx = chebwin(nx, sidelobeLevel);
            winy = chebwin(ny, sidelobeLevel);

            window = winx*winy.';

            window = window';

            window = window / max(window(:));

        end

        %%
        function window = GetHammingWindow(numberOfElementsAzimuth, numberOfElementsElevation)

            nx = numberOfElementsAzimuth;
            ny = numberOfElementsElevation;

            winx = hamming(nx);
            winy = hamming(ny);

            window = winx*winy.';

            window = window';

            window = window / max(window(:));

        end
        
    end

end