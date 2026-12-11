clc;
clear;
close all;

%% Training Data
% [X position, Y position]
X = [
    50   50;
    60   50;
    70   60;
    80   60;
    90   70;
    100  70;
    110  80;
    120  80;
    130  90;
    140  90;
    150  100
    ];

% Corresponding servo angles
% [Base angle, Shoulder angle]
Y = [
    70   15;
    75   18;
    80   20;
    85   22;
    90   25;
    95   27;
    100  30;
    105  32;
    110  35;
    115  37;
    120  40
    ];

%% Train AI Model
model = fitrnet(X,Y, ...
    "LayerSizes",[10 10], ...
    "Standardize",true);

%% Test Position
targetX = 125;
targetY = 85;

%% AI Prediction
prediction = predict(model,[targetX targetY]);

baseAngle = prediction(1);
shoulderAngle = prediction(2);

%% Display Result
fprintf("Target X       : %.2f mm\n",targetX);
fprintf("Target Y       : %.2f mm\n",targetY);
fprintf("Predicted Base : %.2f degrees\n",baseAngle);
fprintf("Predicted Shoulder : %.2f degrees\n",shoulderAngle);
