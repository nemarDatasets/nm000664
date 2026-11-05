VERDICT: FIX

# QA review: osf_tyzag (osf:tyzag, "Human cortical processing of interaural coherence", converter 8f018278cb)

## Summary
The source is already a BIDS-NIRS release made with MNE-BIDS (20 subjects, 20 SNIRF runs, NIRx CW amplitude, 760/850 nm). The conversion copies the SNIRF files object by object. Signals, time vectors, probe and stim groups are identical to the source, and events.tsv is the source BIDS events.tsv copied unchanged. Trial_type labels agree with the SNIRF stim codes in all 20 runs. Privacy edits are correct: DateOfBirth and sex tags are dropped, MeasurementDate is set to day 01, and SubjectID is replaced.
There is one P1, a metadata error: coordsystem.json and the README say that the source does not state the optode coordinate frame. The source does state it, in its coordsystem.json and in a SNIRF tag. The remaining findings are P2/P3 metadata follow-ups.

## Findings

### P1-1 Coordinate frame described as "not stated in the source" when the source states it (CapTrak / MNE head frame)
- Evidence: the source `sub-01/ses-01/nirs/sub-01_ses-01_coordsystem.json` in the release zip has `"NIRSCoordinateSystem": "CapTrak"` and a full RAS/LPA-RPA-NAS description. The source SNIRF `/nirs/metaDataTags/MNE_coordFrame` = 4 (MNE FIFFV_COORD_HEAD, the frame MNE-BIDS writes as CapTrak). The source probe has LPA/NASION/RPA landmarks, and they are kept in the output. The optode positions in the output are byte-equal to the source positions (checked for sub-01 sourcePos3D, and against the source optodes.tsv values).
- The output instead says: `sub-*_coordsystem.json` = `"Other"` with the description "The source file does not state the coordinate frame" (written by `scripts/fnirs_bids/dataset_text.py:141-145`). The README section "Optode positions" says "The coordinate frame is not stated in the files, so coordsystem.json says Other" (`dataset_text.py:383-384`, hard-coded and not driven by the config). The converter also drops the `MNE_coordFrame` tag (`snirf_io.py:21` KEEP_TAGS), which removes the in-file evidence. Both statements in the deposited metadata are false, and users lose a known head frame that has fiducials.
- Fix:
  - Add a dataset config `fix_configs`/`configs` entry for osf_tyzag with `coord_system: CapTrak` and a `coord_description` that cites the source coordsystem.json and MNE_coordFrame=4 (head frame from LPA/NAS/RPA). Optionally add `AnatomicalLandmarkCoordinates` from `/nirs/probe/landmarkPos3D`.
  - Make the README sentence at `dataset_text.py:383-384` follow `cfg['coord_system']`/`coord_description` instead of the hard-coded text.
  - Optionally add `MNE_coordFrame` to KEEP_TAGS. It is a technical integer, not identifying.
  - Re-run the gate.

### P2-1 events.json describes `value` wrongly, and `value` is not a stable code across subjects
- Evidence: across all 20 runs I paired each events.tsv trial_type with the SNIRF stim name at the same onset:
  - Control = 5 in sub-01..10 and 4 in sub-11..20.
  - Audio/IAC100 = 4 and 3 in the same two groups.
  - Audio/IAC089 = 2, the same value as Audio/IAC025.

  `value` is therefore MNE-BIDS's per-file event index. It is not a source marker value. `bids/task-InterauralCoherence_events.json` says "Stimulus amplitude / marker value as stored in the source file". The `sample` column has no description, which accounts for the 20 TSV_ADDITIONAL_COLUMNS_UNDEFINED warnings.
- Fix: for source-copied events.tsv, describe `value` as "per-file event index from the source MNE-BIDS export; not comparable across subjects; use trial_type". Describe `sample` as "sample index of onset (0-based) in the source export". Alternatively, add a stable code column derived from the SNIRF stim name. The source mapping is in the source `code/convert-to-bids.json`: 1 Control, 2 IAC000, 3 IAC025, 4 IAC050, 5 IAC100, 6 IAC089.

### P2-2 README participant quote is from a behavioural sub-experiment, not the fNIRS cohort
- Evidence: the README quotes "Seven adult participants (4 female, 3 male) ..." twice, as "Paper text on participants" and again as "Paper text on sex split". According to the census evidence, the quote comes from "Behavioural experiment 1". The release has 20 fNIRS subjects, and the census flags this itself: "participants: files 20 vs paper 7". The scope caveat is present, but the quote does not describe this data.
- Fix: drop the paper participant/sex lines for this dataset through config, or label them "behavioural experiment 1 of the paper, not the fNIRS recordings". Do not repeat the same quote twice (`dataset_text.py:318-326`).

### P2-3 Source-stated recording metadata dropped from sidecars
- Evidence: the source `*_nirs.json` states `PowerLineFrequency: 50.0`, and the source channels.tsv states `units: V`, low/high cutoff and status_description. The output nirs.json has neither PowerLineFrequency nor Manufacturer, and channels.tsv units are `n/a`. The validator reports 420 SIDECAR_KEY_RECOMMENDED warnings. The census and the paper give the device as NIRx NIRScout.
- Fix: optional config values `PowerLineFrequency: 50` (source sidecar) and `Manufacturer: NIRx`/`ManufacturersModelName: NIRScout`, labelled from the paper. Note that the source "V" unit is MNE-BIDS's default and not a device statement, so keeping `n/a` is defensible. Say so in the README instead of implying the source states no unit.

### P3-1 README wording on events
- The README says "trial_type is the stimulus name in the source file". Here trial_type comes from the source events.tsv labels, while the SNIRF stim names are numeric codes ("1.0".."6.0"). The README also does not mention that stim "15.0" (2 per run, near start and end) is not in events.tsv. That explains 2291 SNIRF stim rows vs 2250 events; it stays in the SNIRF. Fix: one README line.

### P3-2 Two acquisition blocks not described
- sub-01..10 (2018, 7.8125 Hz, conditions IAC000/025/050/100/Control, 125 events) and sub-11..20 (2020, 3.90625 Hz, IAC000/089/100/Control, 100 events) differ in sampling rate and condition set. Fix: a README sentence; optionally add a participants.tsv column for the block.

### P3-3 RecordingDuration convention
- The output gives n_samples/fs (3785.86 s). The source sidecar gives last-sample time (3785.728 s). Both are acceptable; this is only noted for consistency.

## Checks performed
- Read BRIEF, packet, census row, conversion_report (record 1 in full), gate_report, privacy.json, subject_map.tsv, events.json and code/summary.json. Read converter code: `dataset_text.py` coordsystem/README, `convert.py` source_events_tsv, and `snirf_io.py` KEEP_TAGS.
- Listed the source zip (235 entries: BIDS tree, code notebooks, .DS_Store/__MACOSX). Read the source README, dataset_description, participants.tsv/json, code/convert-to-bids.json, scans.tsv, and coordsystem/nirs.json/channels/events for sub-01 and sub-20.
- h5py, sub-01 source vs output:
  - groups and stim groups are identical (names, data); time[0]=0; probe sourcePos3D is equal.
  - metaDataTags: DateOfBirth, sex and MNE_coordFrame are dropped; MeasurementDate is day 01; SubjectID is replaced.
- h5py, all 20 outputs:
  - metaDataTags contain only units, MeasurementDate (day 01 in all), MeasurementTime and SubjectID.
  - Every events.tsv onset matches exactly one SNIRF stim group (onset to 1 ms), and the trial_type-to-code mapping agrees with the source convert-to-bids.json in all 2250 rows.
- participants.tsv is identical to the source, and 20 subjects match the census. The source subject codes are plain numbers 01..20, so no pseudonym leak. privacy.json has 0 findings; there are no forbidden tokens, which is consistent with plain codes. The source scans.tsv (acq_time) is not carried over.
- dataset_description: License "unknown" is correct, because the CC-BY-NC-ND in the census is the article licence, not the data licence. Authors, ReferencesAndLinks, GeneratedBy and SourceDatasets are present.
- The round-trip gate compares output against the source member in the zip (data_max_abs_diff 0.0, fs, channels, time). That is a real comparison, not self-comparison, and it matches my own h5py check.

## Not covered
- Data arrays were not re-compared beyond sub-01 probe/stim/time; I relied on the gate's data_exact for 20/20.
- The validator and MNE were not re-run, and channels.tsv was not checked against the measurementList for all 176 channels.
- No NEMAR/OpenNeuro duplicate check (no network writes, no NEMAR access in scope).
