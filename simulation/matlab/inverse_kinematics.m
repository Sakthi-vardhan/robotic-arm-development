function Q = inverse_kinematics(xyz,phi,p)
% Return feasible solutions for specified tool pitch phi (rad).
r = hypot(xyz(1),xyz(2))-p.L(3)*cos(phi);
z = xyz(3)-p.h-p.L(3)*sin(phi);
D = (r^2+z^2-p.L(1)^2-p.L(2)^2)/(2*p.L(1)*p.L(2));
Q = zeros(0,4);
if abs(D)>1+1e-10, return; end
D = max(-1,min(1,D));
for e = [acos(D),-acos(D)]
 s = atan2(z,r)-atan2(p.L(2)*sin(e),p.L(1)+p.L(2)*cos(e));
 q = [atan2(xyz(2),xyz(1)),s,e,phi-s-e];
 if all(q(:)>=p.limits(:,1)-1e-10 & q(:)<=p.limits(:,2)+1e-10)
  Q(end+1,:) = q;
 end
end
end
