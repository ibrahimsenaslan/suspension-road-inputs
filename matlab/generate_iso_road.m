function road = generate_iso_road(k, v, L, dx, seed)
%GENERATE_ISO_ROAD  New random ISO 8608 road by harmonic superposition.
%   road = generate_iso_road(k, v, L, dx, seed) returns [time (s), x0 (m)].
%
%   k    : roughness index, Gd(n0) = 2^(2k)/2 * 1e-6 m^3
%          3 = A/B limit (32e-6), 4 = B/C limit (128e-6), 5 = C/D limit (512e-6)
%   v    : vehicle speed (m/s)          default 25
%   L    : road length (m)              default 250
%   dx   : sampling interval (m)        default 0.1
%   seed : random seed                  default 1
%
%   This gives a NEW road with the same statistics. To reproduce the
%   paper, use iso_road_profile, which loads the original data.

if nargin < 2, v = 25;    end
if nargin < 3, L = 250;   end
if nargin < 4, dx = 0.1;  end
if nargin < 5, seed = 1;  end

n0  = 0.1;                      % reference spatial frequency (cycles/m)
dn  = 1/L;                      % frequency resolution (cycles/m)
n   = dn : dn : 1/(2*dx);       % up to the Nyquist frequency
x   = (0 : round(L/dx)-1) * dx;

rand('twister', seed);
phi = 2*pi*rand(size(n));
A   = sqrt(dn) * 2^k * 1e-3 * (n0 ./ n);

h = zeros(size(x));
for i = 1:numel(n)
    h = h + A(i) * cos(2*pi*n(i)*x + phi(i));
end

road = [x(:)/v, h(:)];
end
