function road = iso_road_profile(roughness)
%ISO_ROAD_PROFILE  Exact ISO 8608 road input used in the paper.
%   road = iso_road_profile()       30 s profile, [time (s), x0 (m)]
%   road = iso_road_profile('AB')   first  10 s part, time starting at 0
%   road = iso_road_profile('BC')   second 10 s part, time starting at 0
%   road = iso_road_profile('CD')   third  10 s part, time starting at 0
%
%   The two-column output can be used directly in a Simulink
%   "From Workspace" block.

here = fileparts(mfilename('fullpath'));
file = fullfile(here, '..', 'data', 'iso8608_road_profile.csv');
road = dlmread(file, ',', 1, 0);

if nargin > 0
    k = find(strcmpi(roughness, {'AB', 'BC', 'CD'}));
    if isempty(k)
        error('roughness must be ''AB'', ''BC'' or ''CD''.');
    end
    n = 2500;                               % samples per part
    road = road((k-1)*n + (1:n), :);
    road(:,1) = road(:,1) - road(1,1);
end
end
