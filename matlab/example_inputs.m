% EXAMPLE_INPUTS  Load all road inputs, plot them and save the figure.
clear; clc;
here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(here);

road = iso_road_profile();              % [t, x0]
t    = (0:0.001:10)';
step_in = [t, step_profile(t)];            % [t, x0]
bump = [t, bump_profile(t)];            % [t, x0]

% Simulink: put "road", "step_in" or "bump" into a From Workspace block.

fig = figure('Color', 'w', 'Position', [100 100 900 850]);
subplot(3,1,1);
plot(road(:,1), road(:,2), 'k');
xlabel('t (s)'); ylabel('x_0 (m)'); title('ISO 8608 road input');
grid on; ylim([-0.1 0.1]);
subplot(3,1,2);
plot(step_in(:,1), step_in(:,2), 'k');
xlabel('t (s)'); ylabel('x_0 (m)'); title('Step input');
grid on; ylim([0 0.06]);
subplot(3,1,3);
plot(bump(:,1), bump(:,2), 'k');
xlabel('t (s)'); ylabel('x_0 (m)'); title('Bump input');
grid on; ylim([0 0.04]);

out = fullfile(here, '..', 'figures');
if ~exist(out, 'dir'), mkdir(out); end
print(fig, fullfile(out, 'road_inputs.png'), '-dpng', '-r150');
% print(fig, fullfile(out, 'road_inputs.pdf'), '-dpdf');
% savefig(fig, fullfile(out, 'road_inputs.fig'));
