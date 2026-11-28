# Generic use type constellation profiles

This opt-in example adds five named owner populations to the original OPUS
background (`generic`). The named owners are generic use types. Published
constellation designs supply **only their starting active counts and orbital
altitudes**; they do not supply company-specific finances, spacecraft physics,
or launch behavior.

| Owner ID | Design reference | Initial S | OPUS shell |
| --- | --- | ---: | --- |
| `internet-provider-constellation` | Starlink Gen 1 | 4,408 | 1,584 in 10; 2,824 in 11 |
| `global-connectivity-constellation` | OneWeb Gen 1 | 648 | 29 (about 1,200 km) |
| `mobile-communications-constellation` | Iridium NEXT | 66 | 17 (about 778 km) |
| `radar-imaging-constellation` | Synspective StriX | 30 | 11 (561 km representative orbit) |
| `optical-imaging-constellation` | BlackSky | 30 | 8 (450-470 km) |

See [SOURCES.md](SOURCES.md) for each number's source document, exact page or
section, shell arithmetic, and the assumptions used for the two imaging
profiles.
The radar constellation's 30 satellites are a planned size. Putting all of
them at 561 km is an explicit representative-orbit assumption: the published
StriX range is 500-561 km and does not provide the fully deployed per-altitude
split. OPUS cannot resolve orbital planes or inclinations.

Every owner file has 40 shell rows with S, Su and D columns. The original S,
Su and D belong to `generic`; original N is retained once as shared debris.
The generic background may already contain satellites from the real systems,
so this additive example is a comparison scenario, not a deduplicated census.

The header-only launch CSV gives **every owner**, including `generic`, the
same current-count/lifetime replacement rule. All use the original OPUS
223 kg representative satellite, physical parameters, revenue rule and cost
assumptions. Owner-specific economic reports do not change launches here.

The event CSV schedules one fragmentation at year 0.25 and one disabling at
year 0.5 for **each named owner**, each affecting one satellite in its populated
shell. Run an individual owner's two events against its matching no-attack
control from the repository root. For example:

```powershell
matlab -batch "addpath('extensions/attack'); f='extensions/attack/examples/additional-constellations/additional-constellations.csv'; p=opusattack.runPairedScenarios(f,2,[],'radar-imaging-constellation'); disp(p.output_directory);"
```

Replace the owner ID with any ID in the table for another pair. Omit the
fourth argument to run all ten events against one control. Each paired folder
contains `attacked/`, `control/`, `owner-impact.csv`, `owner-shell-impact.csv`,
and `debris-impact.csv`. A two-year run includes the next annual launch decision
after the attacks. To isolate one attack type, copy the folder and remove the
other type's rows from the copied event CSV before running the pair.

These are stylized size-and-position profiles. Their economic output is not
actual company profit, and the named constellations are not all fully deployed
at the same point in real history.
