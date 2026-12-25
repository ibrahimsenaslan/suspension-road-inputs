function x0 = bump_profile(t)
%BUMP_PROFILE  Double-bump road input used in the paper.
%   x0 = bump_profile(t) returns the road displacement (m) at time t (s).
%
%   Bump 1: 0.035 m high, 1.05 s <= t <= 1.40 s
%   Bump 2: 0.025 m high, 6.00 s <= t <= 6.25 s
%   Each bump is (h/2)*(1 - cos(2*pi*(t - t0)/T)).

x0 = one_bump(t, 0.035, 1.05, 0.35) + one_bump(t, 0.025, 6.00, 0.25);
end

function x = one_bump(t, h, t0, T)
x = (h/2) * (1 - cos(2*pi*(t - t0)/T)) .* (t >= t0 & t <= t0 + T);
end
