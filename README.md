[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000664-blue)](https://doi.org/10.82901/nemar.nm000664)

# Human cortical processing of interaural coherence

## Overview

fNIRS recordings made while participants passively listened to 400 Hz bandpass noise bursts (centred at 500 Hz, 5 s each, randomised order) with varying interaural coherence (IAC), while watching a silent subtitled film. Data were acquired with a NIRx NIRScout device (16 sources, 16 detectors, 760 and 850 nm) over the superior temporal gyrus and inferior parietal lobe (Luke et al. 2022).

This is a BIDS-NIRS copy of the public OSF release. Signal samples, time vectors and probe layout come from the source SNIRF files; only SNIRF metadata tags were rewritten (subject label, acquisition date set to the fixed anonymized placeholder `1985-01-01` / `00:00:00`.

## Contents

- 20 participants, one session and one SNIRF recording each, task InterauralCoherence, about 18.9 hours in total.
- Each recording has 176 channels (88 source-detector pairs at two wavelengths, 760 and 850 nm), stored as continuous-wave amplitude.
- The recordings fall into two groups that differ in conditions and sampling rate:
  - sub-01 to sub-10: 7.8125 Hz; conditions IAC100, IAC050, IAC025, IAC000 and Control (25 events each, 125 per recording).
  - sub-11 to sub-20: 3.90625 Hz; conditions IAC100, IAC089, IAC000 and Control (25 events each, 100 per recording).
- The numeric `value` column in events.tsv is the source marker code and differs between the two groups (for example 3 means IAC050 in sub-01 to sub-10 and IAC100 in sub-11 to sub-20). Use `trial_type` to identify conditions; there the sound conditions carry the prefix `Audio/` (for example `Audio/IAC100`).
- Behavioural experiments and computational modelling described in the paper are not part of this dataset.

## Participants

participants.tsv copies age (25 to 34 years) and sex from the source participants.tsv, which lists 12 female and 8 male participants. The paper reports "Twenty participants (11 female)"; this copy keeps the values of the source release.

## Source

- OSF record: https://osf.io/tyzag (licence CC-BY 4.0, set on the OSF project on 2026-12-22; the released archive was uploaded on 2022-07-19 and retrieved for this copy on 2026-11-03)
- Paper: https://doi.org/10.1016/j.isci.2022.104181
- Creators: Robert Luke, Hamish Innes-Brown, Jaime A. Undurraga, David McAlpine

## Licence

CC-BY-4.0, the licence of the source OSF project. See LICENSE. Please cite the paper and the OSF record.

## Ethics

From the paper (https://doi.org/10.1016/j.isci.2022.104181):

> All data were collected under the Macquarie University Ethics Application Reference 52020640814625 and all participants provided informed consent to participate in the experiments.

## What is not included

The source analysis code, notebooks and figures were not converted. A sourcedata/ folder present in an earlier version of this copy was removed; the original files are available from the OSF record.

## Code and quality reports

- code/conversion/: record of the converter scripts and inputs used to make this copy.
- code/processing/: an fNIRS processing script (see code/processing/README).
- code/qc/: signal unit and channel layout checks.
- derivatives/neuralreport/: automatically generated signal quality report.

## Sampling rates
Recordings use sampling rates of 3.91 Hz and 7.81 Hz.
