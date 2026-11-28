function tests=testPairedScenarios
    tests=functiontests(localfunctions);
end

function setupOnce(t)
    ext=fileparts(fileparts(mfilename('fullpath')));
    t.applyFixture(matlab.unittest.fixtures.PathFixture(ext));
    t.TestData.file=fullfile(ext,'examples','additional-constellations','additional-constellations.csv');
    t.TestData.pair=opusattack.runPairedScenarios(t.TestData.file,1,'');
end

function testMatchedControlSuppressesOnlyAttacks(t)
    p=t.TestData.pair; a=p.attacked; c=p.control;
    verifyEqual(t,a.parameters.x0,c.parameters.x0);
    verifyEqual(t,a.scenario.attack.owners,c.scenario.attack.owners);
    verifyEqual(t,a.scenario.attack.launch_rules,c.scenario.attack.launch_rules);
    verifyEqual(t,a.scenario.attack.owner_economics,c.scenario.attack.owner_economics);
    verifyEqual(t,numel(a.intervals),numel(c.intervals));
    for i=1:numel(a.intervals)
        verifyEqual(t,a.intervals{i}.T,c.intervals{i}.T);
    end
    verifyEqual(t,string(a.metadata.attack_mode),"scheduled");
    verifyEqual(t,string(c.metadata.attack_mode),"none");
    verifyEqual(t,c.metadata.configured_event_count,10);
    verifyEqual(t,c.metadata.applied_event_count,0);
    verifyEmpty(t,c.scenario.attack.events);
    verifyEmpty(t,c.fragmentations);
    verifyEmpty(t,c.disablings);
    verifyTrue(t,all(strcmp(a.launch_decisions.mode,'replacement')));
    verifyTrue(t,all(strcmp(c.launch_decisions.mode,'replacement')));
    verifyEqual(t,a.launch_decisions.launch_rate,c.launch_decisions.launch_rate);
    verifyEqual(t,p.comparison.launch_decisions.delta_launch_rate, ...
        a.launch_decisions.launch_rate-c.launch_decisions.launch_rate,'AbsTol',1e-10);
    verifyEqual(t,p.comparison.launch_decisions.delta_projected_excess_return_percent, ...
        a.launch_decisions.projected_excess_return_percent- ...
        c.launch_decisions.projected_excess_return_percent,'AbsTol',1e-10);
    verifyEqual(t,a.history.S(1,:),c.history.S(1,:));
end

function testOwnerAndDebrisDifferencesAreAttributed(t)
    p=t.TestData.pair; o=p.comparison.owners; d=p.comparison.debris;
    verifyEqual(t,sort(o.owner_id),["generic";"global-connectivity-constellation"; ...
        "internet-provider-constellation";"mobile-communications-constellation"; ...
        "optical-imaging-constellation";"radar-imaging-constellation"]);
    verifyEqual(t,sum(o.fragmented),5);
    verifyEqual(t,sum(o.disabled),5);
    verifyEqual(t,o.fragmented(o.owner_id=="internet-provider-constellation"),1);
    verifyEqual(t,o.disabled(o.owner_id=="radar-imaging-constellation"),1);
    verifyEqual(t,o.delta_active,o.attacked_final_active-o.control_final_active,'AbsTol',1e-9);
    verifyEqual(t,o.delta_discounted_cash_flow_proxy, ...
        o.attacked_discounted_cash_flow_proxy-o.control_discounted_cash_flow_proxy,'AbsTol',1e-7);
    verifyEqual(t,d.delta_N,d.attacked_final_N-d.control_final_N,'AbsTol',1e-9);
    verifyGreaterThan(t,d.delta_N(10),0);
    verifyEqual(t,height(p.comparison.owner_shells),6*40);
end

function testExportAndInputValidation(t)
    folder=tempname; t.addTeardown(@() rmdir(folder,'s'));
    p=opusattack.runPairedScenarios(t.TestData.file,0.5,folder);
    verifyTrue(t,isfile(fullfile(folder,'attacked','result.mat')));
    verifyTrue(t,isfile(fullfile(folder,'control','result.mat')));
    verifyTrue(t,isfile(fullfile(folder,'owner-impact.csv')));
    verifyTrue(t,isfile(fullfile(folder,'owner-shell-impact.csv')));
    verifyTrue(t,isfile(fullfile(folder,'debris-impact.csv')));
    verifyTrue(t,isfile(fullfile(folder,'launch-decision-impact.csv')));
    verifyFalse(t,isfolder(fullfile(folder,'debris-diagnostic')));
    verifyFalse(t,isfield(p,'debris_diagnostic'));
    verifyTrue(t,isfile(fullfile(folder,'COMPLETE.txt')));
    verifyEqual(t,p.output_directory,folder);
    figures=opusattack.plotPairedResults(folder);
    verifyTrue(t,isfile(fullfile(figures.output_directory,'COMPLETE.txt')));
    verifyTrue(t,isfile(fullfile(figures.output_directory,'02-debris-by-altitude.pdf')));
    verifyTrue(t,isfile(fullfile(figures.output_directory,'01-active-fleet-internet-provider-constellation.png')));
    verifyTrue(t,isfile(fullfile(figures.output_directory,'06-economic-development-internet-provider-constellation.pdf')));
    verifyTrue(t,isfile(fullfile(figures.output_directory,'08-economic-by-shell-internet-provider-constellation.pdf')));
    verifyTrue(t,isfile(fullfile(figures.output_directory,'09-replacement-reference-internet-provider-constellation.pdf')));
    shellImpact=readtable(fullfile(figures.output_directory,'economic-by-shell-internet-provider-constellation.csv'));
    ownerRow=p.comparison.owners(p.comparison.owners.owner_id=="internet-provider-constellation",:);
    verifyEqual(t,sum(shellImpact.delta_discounted_cash_flow_usd_million)*1e6, ...
        ownerRow.delta_discounted_cash_flow_proxy,'AbsTol',1e-5);
    verifyGreaterThan(t,dir(fullfile(figures.output_directory,'02-debris-by-altitude.pdf')).bytes,1000);
    verifyError(t,@() opusattack.plotPairedResults(folder),'OPUS:PlotOutputExists');
    comparison=opusattack.plotOwnerComparison(string(folder),fullfile(folder,'comparison'));
    verifyTrue(t,isfile(fullfile(comparison.output_directory,'05-owner-comparison-01.pdf')));
    verifyTrue(t,isfile(fullfile(comparison.output_directory,'owner-comparison-data.csv')));
    verifyTrue(t,isfile(fullfile(comparison.output_directory,'07-owner-comparison-normalized-01.pdf')));
    row=comparison.summary(comparison.summary.owner_id=="internet-provider-constellation",:);
    expected=row.delta_discounted_cash_flow_proxy/ ...
        p.comparison.owners.initial_active(p.comparison.owners.owner_id=="internet-provider-constellation") ...
        *1000/1e6;
    verifyEqual(t,row.per_1000_initial_active,expected,'AbsTol',1e-9);
    verifyEqual(t,height(comparison.summary),6);
    verifyEqual(t,p.control.metadata.applied_event_count,0);
    verifyEqual(t,p.attacked.metadata.applied_event_count,10);
    verifyError(t,@() opusattack.runPairedScenarios(t.TestData.file,0.5,folder), ...
        'OPUS:OutputAlreadyExists');
    verifyError(t,@() opusattack.runScenario(t.TestData.file,1,'','unknown'), ...
        'OPUS:InvalidAttackMode');
end

function testOneOwnerUsesOnlyItsEventsAgainstNoAttackControl(t)
    p=opusattack.runPairedScenarios(t.TestData.file,1,'',"internet-provider-constellation");
    verifyEqual(t,p.attacked.metadata.source_event_count,10);
    verifyEqual(t,p.attacked.metadata.configured_event_count,2);
    verifyEqual(t,p.control.metadata.configured_event_count,2);
    verifyEqual(t,p.control.metadata.applied_event_count,0);
    verifyEqual(t,p.attacked.fragmentations.owner_id,"internet-provider-constellation");
    verifyEqual(t,p.attacked.disablings.owner_id,"internet-provider-constellation");
    verifyEqual(t,p.comparison.owners.fragmented(p.comparison.owners.owner_id=="radar-imaging-constellation"),0);
    verifyEqual(t,p.comparison.owners.disabled(p.comparison.owners.owner_id=="radar-imaging-constellation"),0);
    verifyError(t,@() opusattack.runPairedScenarios(t.TestData.file,1,'',"missing-owner"), ...
        'OPUS:InvalidAttackOwner');
end

function testSameReplacementRuleRespondsAtNextAnnualDecision(t)
    p=opusattack.runPairedScenarios(t.TestData.file,2,'',"internet-provider-constellation");
    a=p.attacked.launch_decisions;
    c=p.control.launch_decisions;
    selected=strcmp(a.owner_id,'internet-provider-constellation') & a.shell==10 & ...
        strcmp(a.population,'S') & a.start_time==1;
    verifyEqual(t,sum(selected),1);
    verifyEqual(t,a.launch_rate(selected),a.current_count(selected)/p.attacked.parameters.Dt, ...
        'AbsTol',1e-10);
    verifyEqual(t,c.launch_rate(selected),c.current_count(selected)/p.control.parameters.Dt, ...
        'AbsTol',1e-10);
    verifyLessThan(t,a.launch_rate(selected),c.launch_rate(selected));
    verifyLessThan(t,p.comparison.owners.delta_launched( ...
        p.comparison.owners.owner_id=="internet-provider-constellation"),0);
end
