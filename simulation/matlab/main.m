clear; clc; close all;
p=robot_parameters(); t=0:p.dt:p.T;
q0=[0 0 0 0]*pi/180; qf=[30 20 35 -15]*pi/180;
% Base angle is relative to assumed servo neutral of 90 degrees.
assert(all(q0(:)>=p.limits(:,1) & q0(:)<=p.limits(:,2)));
assert(all(qf(:)>=p.limits(:,1) & qf(:)<=p.limits(:,2)));
P=forward_kinematics(qf,p);
S=inverse_kinematics(P(end,:),sum(qf(2:4)),p);
assert(~isempty(S),'IK round trip failed');
for k=1:size(S,1)
 A=forward_kinematics(S(k,:),p); assert(norm(A(end,:)-P(end,:))<1e-8);
end
kinds={'stepwise','linear','cubic'};
for k=1:3
 [Q,V,A]=trajectory_planning(q0,qf,t,kinds{k});
 assert(norm(Q(1,:)-q0)<1e-10 && norm(Q(end,:)-qf)<1e-10);
 for j=1:3
  figure(j); for n=1:4
   subplot(2,2,n); hold on; grid on;
   data={Q,V,A}; plot(t,data{j}(:,n)*180/pi,'DisplayName',kinds{k});
   title(sprintf('Joint %d',n)); xlabel('Time (s)'); units={'deg','deg/s','deg/s^2'}; ylabel(units{j}); legend('show');
  end
 end
end
assert(norm(V(1,:))+norm(V(end,:))<1e-10);
tau=zeros(size(Q));
for k=1:size(Q,1), tau(k,:)=torque_analysis(Q(k,:),p); end
figure('Name','Static gravity torque'); plot(t,tau); grid on; xlabel('Time (s)'); ylabel('Torque (N m)'); legend('Base','Shoulder','Elbow','Wrist');
workspace_analysis(p); robot_animation(Q,p);
disp('Simulation and internal assertions completed.');
