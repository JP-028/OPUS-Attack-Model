# Sources for the example constellation counts and shells

This register documents every numerical **starting count and altitude** in
`additional-constellations-owners/*.csv`. Each named owner is a generic use
type; the company named below is a **size and altitude reference**, not an
attempt to reproduce that company's spacecraft, operations, or finances.
The cited designs do not describe a single common observation date. They are
not counts of satellites actually in orbit at the simulation start.

| Owner CSV | Reference | Published starting-count basis | Published altitude basis | Input in owner CSV |
| --- | --- | --- | --- | --- |
| `internet-provider-constellation.csv` | Starlink Gen 1 | 4,408 design satellites | 540, 550, 560, 570 km | shell 10: 1,584 S; shell 11: 2,824 S |
| `global-connectivity-constellation.csv` | OneWeb Gen 1 | 648 design satellites | approximately 1,200 km | shell 29: 648 S |
| `mobile-communications-constellation.csv` | Iridium NEXT | 66 operational positions, excluding spares | approximately 778 km | shell 17: 66 S |
| `radar-imaging-constellation.csv` | Synspective StriX | 30 planned satellites | 500–561 km published range; 561 km example orbit | shell 11: 30 S, a representative-orbit assumption |
| `optical-imaging-constellation.csv` | BlackSky | 30 planned satellites | 450–470 km reported for the later fleet | shell 8: 30 S, a cross-document assumption |

## Exact source locations and arithmetic

### Internet Provider Constellation — Starlink Gen 1 reference

**Source:** U.S. Federal Communications Commission, *Request for Modification
of the Authorization for the SpaceX NGSO Satellite System*, FCC 21-48,
adopted 23 April 2021 and released 27 April 2021,
[paragraph 4, FCC Record pages 7996–7997](https://docs.fcc.gov/public/attachments/FCC-21-48A1_Rcd.pdf).

Paragraph 4 gives 1,584 at **550 km**, another 1,584 at **540 km**, 720 at
**570 km**, 348 at **560 km**, and 172 more at **560 km**. Their sum is
1,584 + 1,584 + 720 + 348 + 172 = **4,408**. OPUS shell 10 contains the
1,584 at 540 km. Shell 11 contains 1,584 + 720 + 348 + 172 = **2,824**.
This is the cited Gen 1 authorization design, not a 2026 in-orbit count.
The five groups also appear in the
[Fraunhofer study for Germany's Bundesnetzagentur, Table 147](https://data.bundesnetzagentur.de/Bundesnetzagentur/SharedDocs/Downloads/DE/Sachgebiete/Telekommunikation/Unternehmen_Institutionen/Grundversorgung/gutachten_fraunhofer_satellitenfunk.pdf).
The [owner CSV](additional-constellations-owners/internet-provider-constellation.csv)
stores those two shell counts.

### Global Connectivity Constellation — OneWeb Gen 1 reference

**Source:** Eutelsat, *Eutelsat to Combine with OneWeb: A Leap Forward in
Satellite Connectivity*, 26 July 2022,
[slide 16, “OneWeb: Truly Global LEO Constellation”](https://www.eutelsat.com/files/PDF/investors/2021-22/Eutelsat_OneWeb_Investor_Presentation.pdf).

The slide states **648 satellites at approximately 1,200 km** for the
constellation design. The example places all 648 in OPUS shell 29, which spans
1,180–1,215 km. The 648 is the **2022 design reference**, rather than a
claim about the number operating today. The
[ESA NAVISP project presentation, slide 13](https://navisp.esa.int/uploads/files/project_documents/%5BNAVISP-EL1-019%20LEOPARD%5DFinal%20Presentation%20Slides.pdf?v=477639)
independently shows a OneWeb-like 648-satellite layout at 1,200 km. The
[owner CSV](additional-constellations-owners/global-connectivity-constellation.csv)
contains 648 S in shell 29.

### Mobile Communications Constellation — Iridium NEXT reference

**Source:** Iridium Communications, *2016 Annual Report*,
[printed page 15, “Our Network — Our Constellation”](https://investor.iridium.com/download/IRDM_ICI_2016_Annual_Report_FINAL_3.17.17.pdf).

That section describes an architecture of **66 operational satellites** in
six planes of eleven and specifies an altitude of approximately **483 miles
(778 km)**. It mentions additional in-orbit spares; the example deliberately
uses the 66 operational positions **without spares**. All 66 fit in OPUS
shell 17 (760–795 km). The
[owner CSV](additional-constellations-owners/mobile-communications-constellation.csv)
contains 66 S there.

### Radar Imaging Constellation — Synspective StriX reference

**Count source:** Synspective,
[“StriX constellation,” section “The Future Enabled by a SAR Satellite Constellation”](https://www.synspective.com/satellite/strix-constellation/),
accessed 28 November 2026, states a **planned 30-satellite constellation**. This is a target, not a
current operating count.

**Altitude sources:** Synspective,
[18 April 2024 StriX-3 first-imagery release, opening paragraph](https://www.synspective.com/news/strix-3-first/),
states that StriX-3 was launched to **561 km**. Synspective's
[*SAR Data Product Guide*, version 17.0, 11 March 2026, page 4,
section 1 “Satellite Orbit & Specification,” Table 1.1](https://synspective.com/wp-content/uploads/2026/03/SAR-Data-Product-Guide_EN_v17.0_general_users.pdf)
gives a **500–561 km nominal range** for StriX satellites.
An [official RESTEC StriX product listing](https://goshawk.restec.or.jp/solution/product/Strix.html)
also lists that altitude range.

The sources do **not** give a planned count for each altitude. The example
uses the documented 561 km orbit as a representative location and puts all
30 planned satellites in OPUS shell 11 (550–585 km). This is a **modeling
assumption**: the real 500–561 km range crosses OPUS shells 9, 10 and 11.
The [owner CSV](additional-constellations-owners/radar-imaging-constellation.csv)
contains 30 S in shell 11.

### Optical Imaging Constellation — BlackSky reference

**Count source:** BlackSky, [17 August 2021 press release “NRO Expands
BlackSky Commercial Imagery for Security, Defense and Intelligence,”
paragraph beginning “BlackSky’s satellites provide…”](https://www.sec.gov/Archives/edgar/data/1753539/000119312521248868/d206451d425.htm),
filed with the U.S. Securities and Exchange Commission as Exhibit 425,
says BlackSky **sought a 30-satellite constellation**. This is a planned
size, not a current operating count.

**Altitude source:** BlackSky Technology Inc.,
[fiscal 2025 Form 10-K, Part I, Item 1 “Business,” subsection “Our
Satellite Constellation,” printed page 7](https://www.sec.gov/Archives/edgar/data/1753539/000175353926000032/bksy-20251231.htm),
describes its constellation at approximately **450–470 km**.

The example combines the 2021 planned count with the later reported
altitude band and puts 30 S in OPUS shell 8 (445–480 km). **Neither source
states that all 30 planned satellites occupy that band at one time.** This
cross-document combination is a modeling assumption. The
[owner CSV](additional-constellations-owners/optical-imaging-constellation.csv)
contains 30 S in shell 8.

## Numbers supplied by OPUS or chosen for this scenario

- **Shells:** The original [MOCAT4S_VAR_Cons.m](../../../../MOCAT4S/MOCAT4S_VAR_Cons.m)
  sets `N_shell = 40`, `h_min = 200` km and `h_max = 1600` km, then uses
  `linspace(h_min,h_max,N_shell+1)`. Thus each shell is 35 km thick. Exact
  lower and upper edges are listed in
  [shell-reference.csv](../../templates/shell-reference.csv). In these owner
  inputs, the 550 km boundary is assigned to the higher shell, shell 11.
- **Satellite properties:** The same original file sets representative
  active-satellite mass to **223 kg** and cross-sectional area to
  **1.741 m²**. These are OPUS inputs shared by every owner in this
  example; the company sources above do not determine them.
- **Initial Su and D:** Every additional owner CSV sets both to **0** in
  every shell. This is a scenario starting-state choice, not a sourced
  real-world count. The original OPUS S, Su and D are assigned to the
  automatic `generic` owner; the original N debris remains shared and is
  not duplicated.
- **Attack schedule:** The [event CSV](additional-constellations-events.csv)
  sets one fragmentation at simulation year **0.25** and one disabling at
  year **0.5** for each named owner, with `count = 1`. These are experiment
  choices, not events reported by the company sources.
- **Launch behavior and economics:** The header-only
  [launch CSV](additional-constellations-launches.csv) leaves every owner
  on the extension's same default current-count/lifetime replacement rule.
  The same OPUS economic and physical assumptions apply to every owner.
  No company financial parameter is taken from the cited sources.

The original TLE background assigned to `generic` may already include
satellites from the cited operators. Adding the design-reference owner
populations can therefore double-count some real spacecraft. The example
is a controlled comparison of generic use types, not a historical census.
