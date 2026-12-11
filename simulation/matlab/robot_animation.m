function robot_animation(Q,p)
figure('Name','Cubic motion'); ax=axes; hold(ax,'on'); grid(ax,'on'); axis(ax,'equal');
R=sum(p.L)*1000; xlim(ax,[-R R]); ylim(ax,[-R R]); zlim(ax,[p.h*1000-R p.h*1000+R]);
xlabel('X (mm)'); ylabel('Y (mm)'); zlabel('Z (mm)'); view(3);
h=plot3(ax,nan,nan,nan,'o-','LineWidth',3); path=animatedline(ax,'Color','r');
for k=unique([1:5:size(Q,1),size(Q,1)])
 P=1000*forward_kinematics(Q(k,:),p);
 set(h,'XData',P(:,1),'YData',P(:,2),'ZData',P(:,3));
 addpoints(path,P(end,1),P(end,2),P(end,3)); drawnow;
end
end
