% Gripper Inverse Kinematics Calculation
close all
clc

t_max = 2;
t = linspace(0,t_max,100)';

% Input
q1 = [t, linspace(-pi/2, 0, 100)'];
q2 = [t, linspace(-pi/2, 0, 100)'];
q3 = [t, linspace(-pi/2, 0, 100)'];

sim('Assem1_v3.slx')

% For one finger
figure(1)
plot(out.tout, out.Px)
title('Position X vs Time')
xlabel('Time, [s]')
ylabel('Position X, [m]')

figure(2)
plot(out.tout, out.Py)
title('Position Y vs Time')
xlabel('Time, [s]')
ylabel('Position Y, [m]')

figure(3)
plot(out.tout, out.Pz)
title('Position Z vs Time')
xlabel('Time, [s]')
ylabel('Position Z, [m]')

figure(4)
plot3(out.Px,out.Py,out.Pz)
title('Trajectory')
xlabel('Position X, [m]')
ylabel('Position Y, [m]')
zlabel('Position Z, [m]')
