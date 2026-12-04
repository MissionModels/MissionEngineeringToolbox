classdef AntennaModel < handle

    properties

        antennaParameters;

    end

    properties

        antenna;

        antennaPattern;

        antennaPatternData;

        weights;

    end

    methods

        %%
        function this = AntennaModel(antennaParameters)

            this.antennaParameters = antennaParameters;

            this.ConstructAntenna();

        end

        %%
        function ConstructAntenna(this)

            if (this.antennaParameters.isUseLinearArray)
                this.ConstructAntenna1D();
            else
                this.ConstructAntenna2D();
            end

        end

        %%
        function ConstructAntenna1D(this)

            a = phased.ULA;

            this.antennaParameters.numberOfElementsElevation = 1;

            a.NumElements    = [this.antennaParameters.numberOfElementsAzimuth];
            a.ElementSpacing = [this.antennaParameters.elementSpacingAzimuth];

            a.Element = this.antennaParameters.antennaElement;

            a.Taper = this.GetWindowFunction();

            if (this.antennaParameters.isUseThinnedArray)
                mask = this.GetActiveElementsMaskWeighted(a);
                a.Taper = a.Taper .* mask;
            end

            this.antenna = a;

        end

        %%
        function ConstructAntenna2D(this)

            a = phased.URA;

            a.Size           = [this.antennaParameters.numberOfElementsElevation, this.antennaParameters.numberOfElementsAzimuth];
            a.ElementSpacing = [this.antennaParameters.elementSpacingElevation  , this.antennaParameters.elementSpacingAzimuth];

            a.Element = this.antennaParameters.antennaElement;

            a.Taper = this.GetWindowFunction();

            if (this.antennaParameters.isUseThinnedArray)
                mask = this.GetActiveElementsMaskWeighted(a);
                a.Taper = a.Taper .* mask;
            end

            if (this.antennaParameters.isUseCircularArray)
                mask = this.GetCircularArrayMask(a);
                a.Taper = a.Taper .* mask;
            end

            this.antenna = a;

        end

        %%
        function mask = GetCircularArrayMask(this, antenna)

            radiusMax = this.antennaParameters.antennaWidth / 2;

            p = antenna.getElementPosition();

            radius = sqrt(p(1,:).^2 + p(2,:).^2 + p(3,:).^2);

            mask = radius < radiusMax;

            [xx, yy] = size(antenna.Taper);

            mask = reshape(mask, xx, yy);

        end

        %%
        function mask = GetActiveElementsMask(this, antenna)

            activeElementFraction = this.antennaParameters.percentActiveElements / 100;

            r = rand(size(antenna.Taper));

            mask = r <= activeElementFraction;

        end

        %%
        function mask = GetActiveElementsMaskWeighted(this, antenna)

            %%
            activeElementFraction = this.antennaParameters.percentActiveElements / 100;

            taper = antenna.Taper;

            numberOfElements = numel(taper);

            numberOfActiveElements = numberOfElements * activeElementFraction;

            %% Create weighted taper:
            r = rand(size(taper));

            s = taper .* r;

            %% Sort by highest, and keep the top n items:
            sV = s(:);

            [~, ii] = sort(sV, 'descend');

            zeroIndices = ii(numberOfActiveElements+1:end);

            mask = ones(size(taper));

            mask(zeroIndices) = 0.0;

        end

        %%
        function window = GetWindowFunction(this)

            if (~this.antennaParameters.isApplyWindowFunction)
                window = this.GetUniformWindow();
                return;
            end

            if (this.antennaParameters.isUseManualWindowWeights)
                window = this.antennaParameters.manualWindowWeights;
                return;
            end

            switch this.antennaParameters.windowFunction

                case WindowFunctionType.Uniform
                    window = this.GetUniformWindow();

                case WindowFunctionType.Taylor
                    window = this.GetTaylorWindow();

                case WindowFunctionType.Chebyshev
                    window = this.GetChebyshevWindow();

                case WindowFunctionType.Hamming
                    window = this.GetHammingWindow();

                otherwise
                    error('Undefined window function.');

            end

        end

        %%
        function window = GetUniformWindow(this)

            nx = this.antennaParameters.numberOfElementsAzimuth;
            ny = this.antennaParameters.numberOfElementsElevation;

            window = ones(nx, ny)';

        end

        %%
        function window = GetTaylorWindow(this)

            nbar = 5;

            window = WindowFunctions.GetTaylorWindow(nbar, this.antennaParameters.sidelobeLevel, this.antennaParameters.numberOfElementsAzimuth, this.antennaParameters.numberOfElementsElevation);

        end

        %%
        function window = GetChebyshevWindow(this)

            window = WindowFunctions.GetChebyshevWindow(this.antennaParameters.sidelobeLevel, this.antennaParameters.numberOfElementsAzimuth, this.antennaParameters.numberOfElementsElevation);

        end

        %%
        function window = GetHammingWindow(this)

            window = WindowFunctions.GetHammingWindow(this.antennaParameters.numberOfElementsAzimuth, this.antennaParameters.numberOfElementsElevation);

        end

        %%
        function GenerateAntennaPattern(this)

            fc = this.antennaParameters.rfFrequency;

            ang = [this.antennaParameters.azSteeringAngle_deg; this.antennaParameters.elSteeringAngle_deg];

            steervec = phased.SteeringVector('SensorArray', this.antenna);

            w = steervec(fc, ang);

            phase = angle(w(1));
            w = w * exp(-1j * phase);

            if (this.antennaParameters.isUseManualWeights)
                w = this.antennaParameters.manualWeights;
            end

            this.weights = w;

            this.GenerateAntennaPatternData();

        end

        %%
        function GenerateAntennaPatternData(this)

            %%
            fc = this.antennaParameters.rfFrequency;

            %%
            d = AntennaPatternData();

            d.name               = this.antennaParameters.name;
            d.antennaPatternType = this.antennaParameters.antennaPatternType;
            d.isAzimuthCutOnly   = this.antennaParameters.isAzimuthCutOnly;

            d.azimuthsDeg   = this.antennaParameters.azimuthsDeg;
            d.elevationsDeg = this.antennaParameters.elevationsDeg;

            %% BRTO: replace with quick calculation to avoid generating the entire pattern:
            %%gain_dB = this.antenna.pattern(fc, azimuths, elevations, 'CoordinateSystem', 'rectangular', 'Type', 'directivity', 'weights',  w);
            maximumGain_dB = this.GetMaximumGain_dB();

            eField = this.antenna.pattern(fc, d.azimuthsDeg, d.elevationsDeg, 'CoordinateSystem', 'rectangular', 'Type', 'efield', 'weights',  this.weights);

            eField = this.ScaleEField(eField, maximumGain_dB);

           if (iscolumn(eField))
                eField  = eField.';
            end

            d.name               = this.antennaParameters.name;
            d.antennaPatternType = this.antennaParameters.antennaPatternType;
            d.isAzimuthCutOnly   = this.antennaParameters.isAzimuthCutOnly;

            d.azimuthsDeg   = this.antennaParameters.azimuthsDeg;
            d.elevationsDeg = this.antennaParameters.elevationsDeg;
            
            d.eField        = eField;

            d.magnitude = abs(d.eField);
            d.phase     = angle(d.eField);

            d.phaseDeg = d.phase * 180/pi;
            d.phaseDeg = AngleFunctions.ConstrainAngle360WithRounding(d.phaseDeg);

            d.gain    = d.magnitude .^ 2;
            d.gain_dB = mag2db(d.magnitude);

            d.GenerateAntennaPatternData();

            this.antennaPatternData = d;

        end

        %%
        function gain_dB = GetMaximumGain_dB(this)

            w = this.antenna.Taper;

            weightingFunctionLoss = sum(w(:))/numel(w);

            weightingFunctionLoss_dB = pow2db(weightingFunctionLoss);

            numberOfElements = prod(this.antenna.Size);

            gain_dB = this.antenna.Element.directivity(this.antennaParameters.rfFrequency, [0,0]) + pow2db(numberOfElements) + weightingFunctionLoss_dB;

        end

        %%
        function eField = ScaleEField(this, eField, gain_dB)

            eFieldMax = max(abs(eField(:)));

            gainMax_dB = max(gain_dB(:));

            magnitudeMax = db2mag(gainMax_dB);

            scaleFactor = magnitudeMax / eFieldMax;

            eField = eField * scaleFactor;

        end

        %%
        function PlotAntennaPattern(this, figureNumberOffset)

            %%this.PlotAntennaArrayGeometry(figureNumberOffset+1, false);
            this.PlotAntennaArrayGeometry(figureNumberOffset+1, true);

            this.PlotAntennaElementPattern(figureNumberOffset+3);

            if (~isempty(this.antennaPatternData))
                this.PlotAntennaPatternData(figureNumberOffset+100);
            end

            PlotFunctions.ShowLegends();

        end

        %%
        function PlotAntennaArrayGeometry(this, figureNumber, isShowTaper)

            PlotFunctions.Figure(figureNumber, 'Antenna Array Geometry');

            viewArray(this.antenna, 'ShowTaper' ,isShowTaper);

        end

        %%
        function PlotAntennaElementPattern(this, figureNumber)

            azAngles = -90:1:90;
            elAngles = -30:1:30;

            resp = pattern(this.antennaParameters.antennaElement, this.antennaParameters.rfFrequency, azAngles, elAngles);

            azIndex = (numel(azAngles) + 1) / 2;
            elIndex = (numel(elAngles) + 1) / 2;

            azCut = resp(elIndex,:);
            elCut = resp(:,azIndex);

            PlotFunctions.Figure(figureNumber, 'Antenna Element Pattern');

            subplot(1,1,1);
            hold on;
            grid on;

            plot(azAngles, azCut, 'DisplayName', 'Az Cut');
            plot(elAngles, elCut, 'DisplayName', 'El Cut');

            xlabel('Angle (deg)');
            ylabel('Directivity (dB)');
            title('Directivity vs Angle');

            axis([-90,90,-35,15]);

            aa = gca;
            aa.XTick = -90:30:90;

        end

        %%
        function PlotAntennaPatternData(this, figureNumberOffset)

            this.antennaPatternData.PlotData(figureNumberOffset);

        end

    end

end