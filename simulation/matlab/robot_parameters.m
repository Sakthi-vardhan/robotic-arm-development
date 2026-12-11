function p = robot_parameters()
% Approximate geometry, not measured hardware.
p.L = [75.5 75.2 30]/1000; % m; wrist/tool offset assumed
p.h = 0.034;
p.limits = [-90 90; -30 90; -120 120; -90 90]*pi/180;
p.T = 15; p.dt = 0.05;
p.mass = [0.08 0.06 0.04]; % assumed link masses, kg
p.payload = 0.05; p.g = 9.81;
end
