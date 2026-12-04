classdef AntennaParameters
    
    properties
        
        name;
        antennaPatternType;
        
        rfFrequency;
        
        isUseLinearArray;
        isUseCircularArray;

        numberOfElementsAzimuth;
        numberOfElementsElevation;
        
        elementSpacingFactorAzimuth;
        elementSpacingFactorElevation;
        
        antennaEfficiencyFactor;
        
        isApplyWindowFunction;
        windowFunction;
        sidelobeLevel;
        
        antennaElement;
        
        azSteeringAngle_deg;
        elSteeringAngle_deg;
        
        isUseThinnedArray;
        percentActiveElements;
        
        %%
        azimuthsDeg;
        elevationsDeg;
        
        %%
        isUseManualWeights;
        manualWeights;
        
        %%
        isUseManualWindowWeights;
        manualWindowWeights;

        %%
        isAzimuthCutOnly;
        
    end
    
    properties (Dependent)
        
        antennaPatternTypeName;
        
        rfWavelength;
        
        elementSpacingAzimuth;
        elementSpacingElevation;
        
        antennaWidth;
        antennaHeight;
        
        antennaAreaPhysical;
        antennaAreaEffective;
        
        antennaGain;
        antennaGain_dB;

    end
    
    methods
        
        %%
        function this = AntennaParameters()
            
            this.isApplyWindowFunction = false;
            
            this.elementSpacingFactorAzimuth   = 0.5;
            this.elementSpacingFactorElevation = 0.5;
            
            this.antennaEfficiencyFactor       = 1.0;
            
            this.antennaElement             = phased.IsotropicAntennaElement;
            this.antennaElement.BackBaffled = true;
            
            this.isUseLinearArray   = false;
            this.isUseCircularArray = false;
            
            this.azimuthsDeg   = -90:0.25:90;
            this.elevationsDeg = -45:0.50:45;
            
            this.isUseManualWeights = false;
            
            this.isUseManualWindowWeights = false;

            this.isAzimuthCutOnly = false;
            
        end
        
        %%
        function value = get.antennaPatternTypeName(this)
            
            value = char(this.antennaPatternType);
            
        end
        
        %%
        function value = get.rfWavelength(this)
            
            value = PhysicalConstants.SpeedOfLight / this.rfFrequency;
            
        end
        
        %%
        function value = get.elementSpacingAzimuth(this)
            
            value = this.rfWavelength * this.elementSpacingFactorAzimuth;
            
        end
        
        %%
        function this = set.elementSpacingAzimuth(this, value)
           
            this.elementSpacingFactorAzimuth = value / this.rfWavelength;
            
        end
        
        %%
        function value = get.elementSpacingElevation(this)
            
            value = this.rfWavelength * this.elementSpacingFactorElevation;
            
        end
        
        %%
        function this = set.elementSpacingElevation(this, value)
           
            this.elementSpacingFactorElevation = value / this.rfWavelength;
            
        end
        
        %%
        function value = get.antennaWidth(this)
            
            value = this.numberOfElementsAzimuth * this.elementSpacingAzimuth;
            
        end
        
        %%
        function this = set.antennaWidth(this, value)
            
            this.numberOfElementsAzimuth = floor(value / this.elementSpacingAzimuth);
            
        end
        
        %%
        function value = get.antennaHeight(this)
            
            value = this.numberOfElementsElevation * this.elementSpacingElevation;
            
        end
        
        %%
        function this = set.antennaHeight(this, value)
            
            this.numberOfElementsElevation = floor(value / this.elementSpacingElevation);
            
        end
        
        %%
        function value = get.antennaAreaPhysical(this)
            
            value = this.antennaWidth *  this.antennaHeight;
            
        end
        
        %%
        function value = get.antennaAreaEffective(this)
            
            value = this.antennaAreaPhysical *  this.antennaEfficiencyFactor;
            
        end
        
        %%
        function value = get.antennaGain(this)
            
            value = 4*pi*this.antennaAreaEffective / this.rfWavelength^2;
            
        end
        
        %%
        function value = get.antennaGain_dB(this)
            
            value = MathUtilities.ConvertToDecibels(this.antennaGain);
            
        end
        
    end
    
end