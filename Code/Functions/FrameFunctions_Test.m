%%
ClearAll();

%%
velocityNED = [100.0, -100.0, -20.0];

%%
attitude_deg = FrameFunctions.CalculateAttitudeFromVelocityVectorDeg(velocityNED);

accelerationTBA = [10.0, 20.0, 0.0]';

accelerationNED = FrameFunctions.CalculateAccelerationNED(attitude_deg, accelerationTBA);

%%
attitude_deg
accelerationTBA
accelerationNED
