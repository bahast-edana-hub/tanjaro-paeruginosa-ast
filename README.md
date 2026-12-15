# *Pseudomonas aeruginosa* Antibiotic Susceptibility (Tanjaro River Study)

This repository contains a beginner R and `ggplot2` visualization of antimicrobial susceptibility results from my B.Sc. Biology graduation project at the University of Sulaimani.

## Project Context
- **Source & Isolates:** 20 *Pseudomonas aeruginosa* isolates (confirmed biochemically and via VITEK 2) from water samples collected on October 1, 2024, across eight sites along the Tanjaro River in Sulaymaniyah, Kurdistan Region, Iraq, alongside *czcA* PCR detection (485 bp amplicon) across tested isolates.
- **Data Plotted:** Summary percentages from Table 2 of the study (Kirby-Bauer disk diffusion on Mueller-Hinton agar, interpreted per CLSI 2025) across five antibiotics: Aztreonam (ATM), Ciprofloxacin (CIP), Gentamicin (CN), Levofloxacin (LEV), and Meropenem (MEM).

## Key Takeaway from the Chart
![Antibiotic Susceptibility Chart](ast_profile.png)
- Sensitivity was highest for Ciprofloxacin (100%) and Levofloxacin (100%), followed by Meropenem (95% sensitive, 5% intermediate) and Gentamicin (80% sensitive, 20% intermediate).
- Aztreonam showed 45% sensitive and 55% intermediate isolates, with 0% outright resistance recorded across all five tested antibiotics.

## Note on Scope
This is an introductory R (`readr`, `dplyr`, `tidyr`, `ggplot2`) data-reshaping and plotting exercise built while preparing for Master's program interviews, not an advanced statistical or bioinformatics pipeline.
