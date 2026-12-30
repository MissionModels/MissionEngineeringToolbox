classdef PlotFunctions < handle

    methods (Static)

        function f = Figure(figureNumber, figureTitle)

            if (nargin < 2)
                figureTitle = '';
            end

            f = figure(figureNumber);

            if (~isempty(figureTitle))
                f.Name = figureTitle;
            end

        end

        %%
        function SetFigureVisibility(value)

            set(0, 'DefaultFigureVisible', value);

        end

        %%
        function ShowFigures()

            figures = PlotFunctions.FindAllFigures();

            set(figures, 'Visible', 'on');

        end

        %%
        function isFigureExists = IsFigureExists(figureNumber)

            isFigureExists = isgraphics(figureNumber, 'figure');

        end

        %%
        function figures = FindAllFigures()

            figures = findall(0, 'type', 'figure');

        end

        %%
        function [figures, figureNumbers] = FindAllFiguresSorted()

            figures = findall(0, 'type', 'figure');

            numberOfFigures = numel(figures);

            figureNumbers = zeros(1, numberOfFigures);

            if (numberOfFigures == 1)
                return;
            end

            for i=1:numberOfFigures

                figureNumbers(i) = figures(i).Number;

            end

            [figureNumbers, b] = sort(figureNumbers);

            sortedFigures = figures;

            for i=1:numel(figures)

                sortedFigures(i) = figures(b(i));

            end

            figures = sortedFigures;

        end

        %%
        function ax = FindAllAxes()

            ax = findall(0, 'type', 'axes');

        end

        %%
        function ax = FindAllPolarAxes()

            ax = findall(0, 'type', 'polaraxes');

        end

        %%
        function ax = FindAllAxesForCurrentFigure()

            ax = findall(gcf, 'type', 'axes');

        end

        %%
        function ColorOrderStepBack(ax)

            if (nargin < 1)
                ax = gca;
            end

            if (ax.ColorOrderIndex == 1)
                ax.ColorOrderIndex = size(ax.ColorOrder, 1);
            else
                ax.ColorOrderIndex = ax.ColorOrderIndex - 1;
            end

        end

        %%
        function ColorOrderReset(ax)

            if (nargin < 1)
                ax = gca;
            end

            ax.ColorOrderIndex = 1;

        end

        %%
        function SetNumberFormatForFigure()

            ax = PlotFunctions.FindAllAxesForCurrentFigure();

            for i=1:numel(ax)

                a = ax(i);

                PlotFunctions.SetNumberFormatForAxes(a);

            end

        end

        %%
        function SetNumberFormatForAxes(ax)

            if (nargin < 1)
                ax = gca;
            end

            ax.XAxis.Exponent = 0;
            ax.YAxis.Exponent = 0;

        end

        %%
        function ShowLegends()

            PlotFunctions.ShowAxesLegends();
            PlotFunctions.ShowPolarAxesLegends();

        end

        %%
        function ShowAxesLegends()

            ax = PlotFunctions.FindAllAxes();

            ax = flipud(ax);

            PlotFunctions.ShowLegendsForAxes(ax);

        end

        %%
        function ShowPolarAxesLegends()

            ax = PlotFunctions.FindAllPolarAxes();

            PlotFunctions.ShowLegendsForAxes(ax);

        end

        %%
        function ShowLegendsForAxes(ax)

            for i=1:numel(ax)

                a = ax(i);

                legend(a);

            end

        end

        %%
        function LinkAxes()

            figures = PlotFunctions.FindAllFigures();

            for i=1:numel(figures)

                f = figures(i);

                PlotFunctions.Figure(f.Number);

                ax = PlotFunctions.FindAllAxesForCurrentFigure();

                if (~isempty(ax))

                    if (numel(ax) > 1)
                        linkaxes(ax, 'x');
                    end

                end

            end

        end

        %%
        function LinkAxesAcrossCurrentFigure(option)

            if (nargin < 1)
                option = 'x';
            end

            ax = PlotFunctions.FindAllAxesForCurrentFigure();

            if (numel(ax) > 1)
                linkaxes(ax, option);
            end

        end

        %%
        function t = TiledLayout(m, n, title)

            try
                %% Check if tiled layout of required size already exists in figure: if so do nothing:
                requiredGridSize = [m, n];
                f = gcf;
                if isequal(f.Children.GridSize, requiredGridSize)
                    return;
                end
            catch
            end

            if (nargin < 3)
                title = "";
            end

            if (nargin < 2)
                n = 1;
            end

            if (nargin < 1)
                m = 1;
            end

            %%t = tiledlayout(m, n, "Padding", "tight", "TileSpacing", "tight");

            t = tiledlayout(m, n);

            t.Title.String = title;

        end

        %%
        function NextTile(n)

            if (nargin > 0)
                nexttile(n);
            else
                nexttile();
            end

            hold on;
            grid on;

        end

    end

end