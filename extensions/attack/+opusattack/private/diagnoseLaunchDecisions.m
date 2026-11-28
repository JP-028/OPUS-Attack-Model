function decisions = diagnoseLaunchDecisions(decisions,owners,N,launches,V,econ,costs,ownerEconomics,years)
% Report the OPUS-style projected return at the rate actually selected.
% This is diagnostic for replacement/target/fixed/none rules: only economic
% rows use the return to choose their launch rate.
    x0=[sum(owners.S,2);sum(owners.D,2);N;sum(owners.Su,2)];
    lam=[sum(launches.S,2),sum(launches.Su,2)];
    oldPath=path; cleanup=onCleanup(@() path(oldPath)); %#ok<NASGU>
    ext=fileparts(fileparts(fileparts(mfilename('fullpath'))));
    root=fileparts(fileparts(ext));
    addpath(root,fullfile(root,'MOCAT4S'));
    projected=MOCAT4S([0,years],x0,lam,V);
    count=height(decisions);
    decisions.projected_revenue_per_satellite_year=zeros(count,1);
    decisions.projected_collision_probability=zeros(count,1);
    decisions.deployment_cost_per_satellite=zeros(count,1);
    decisions.projected_excess_return_percent=zeros(count,1);
    for row=1:count
        i=find(strcmp(owners.ids,decisions.owner_id{row}),1);
        [excess,revenue,probability,cost]=economicReturn(projected, ...
            decisions.population{row},decisions.shell(row),V,econ,costs, ...
            ownerEconomics.cost_multiplier(i));
        decisions.projected_revenue_per_satellite_year(row)=revenue;
        decisions.projected_collision_probability(row)=probability;
        decisions.deployment_cost_per_satellite(row)=cost;
        decisions.projected_excess_return_percent(row)=excess;
    end
end
