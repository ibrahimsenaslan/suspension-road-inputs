function x0 = step_profile(t)
%STEP_PROFILE  Step road input used in the paper.
%   x0 = step_profile(t) returns the road displacement (m) at time t (s):
%   0 for t < 1 s and 0.05 m for t >= 1 s.

x0 = 0.05 * (t >= 1);
end
