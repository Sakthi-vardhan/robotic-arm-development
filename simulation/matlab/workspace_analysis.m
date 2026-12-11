function W = workspace_analysis(p)
% Sample joint limits; not collision-filtered.
v = cell(1,4);
for j=1:4, v{j}=linspace(p.limits(j,1),p.limits(j,2),12); end
[a,b,c,d]=ndgrid(v{:}); Q=[a(:),b(:),c(:),d(:)];
W=zeros(size(Q,1),3);
for k=1:size(Q,1)
 P=forward_kinematics(Q(k,:),p); W(k,:)=P(end,:);
end
figure('Name','Sampled workspace'); scatter3(W(:,1)*1000,W(:,2)*1000,W(:,3)*1000,3,'.');
axis equal; grid on; xlabel('X (mm)'); ylabel('Y (mm)'); zlabel('Z (mm)');
end
