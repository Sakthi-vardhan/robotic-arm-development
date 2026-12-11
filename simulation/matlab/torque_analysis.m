function tau = torque_analysis(q,p)
% Static gravity torque only, ideal vertical yaw axis.
P=forward_kinematics(q,p);
C=(P(1:3,:)+P(2:4,:))/2;
rad=[cos(q(1)) sin(q(1)) 0];
tau=zeros(1,4);
for j=1:3
 arm=(C(j:end,:)-P(j,:))*rad';
 tip=(P(end,:)-P(j,:))*rad';
 tau(j+1)=p.g*(sum(p.mass(j:end)'.*arm)+p.payload*tip);
end
end
