function [q,v,a] = trajectory_planning(q0,qf,t,kind)
u = t(:)/t(end); T = t(end);
switch kind
 case 'stepwise'
  s = floor(5*u)/5; s(end)=1;
 case 'linear'
  s = u;
 case 'cubic'
  s = 3*u.^2-2*u.^3;
 otherwise
  error('Unknown trajectory type');
end
q = q0+s*(qf-q0);
if strcmp(kind,'cubic')
 v = (6*u-6*u.^2)/T*(qf-q0);
 a = (6-12*u)/T^2*(qf-q0);
else
 v = zeros(size(q)); a = v;
 for j=1:size(q,2)
  v(:,j)=gradient(q(:,j),t);
  a(:,j)=gradient(v(:,j),t);
 end
end
end
