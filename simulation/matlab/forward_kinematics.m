function P = forward_kinematics(q,p)
% q in radians; rows of P are joint/tool coordinates in metres.
a = cumsum(q(2:4));
r = [0 cumsum(p.L.*cos(a))];
z = p.h + [0 cumsum(p.L.*sin(a))];
P = [r(:)*cos(q(1)), r(:)*sin(q(1)), z(:)];
end
