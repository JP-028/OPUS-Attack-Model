function OUT = propagateOwners(tspan, owners, N, launches, VAR)
% Propagate owner S/D/Su counts and shared debris using the original MOCAT laws.
% owners.ids: unique owner IDs. owners.S/D/Su: N_shell-by-N_owner counts.
% N: N_shell-by-1 shared debris counts.
% launches.S/Su: N_shell-by-N_owner constant rates [satellites/year].
% VAR.k_star must be set, as in the original IAM setup. Time is in years.
% Integrates attributed expected flow counts. No individual collision incidents.
    OUT=propagatePrepared(tspan,owners,N,launches,VAR);
end
