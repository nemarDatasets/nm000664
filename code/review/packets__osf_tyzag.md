# Review packet: osf_tyzag

- cid: osf:tyzag | family: snirf | census format: snirf | device: unknown | licence: unknown | census hours 18.91 | census participants 20
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/osf_tyzag/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/4efc8a880f/scripts/fnirs_bids (commit 4efc8a880f)
- dataset config: none (template defaults)

## Gate report
```json
{
 "id": "osf_tyzag",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 601,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 400,
   "warning:JSON_KEY_RECOMMENDED": 181,
   "warning:TSV_ADDITIONAL_COLUMNS_UNDEFINED": 20
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 20,
  "ok": 20,
  "data_exact": 20,
  "n_times_ok": 20,
  "time_equal": 20,
  "mne_ok": 20
 },
 "events": {
  "expected": 2250,
  "tsv": 2250,
  "src_stim_rows": 2291,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 20
 },
 "warnings": [],
 "privacy": {
  "n_files": 126,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 126,
 "bytes": 601992403,
 "subjects": 20,
 "hours": 18.91,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format snirf; formats seen {'snirf': 20, 'duplicates_by_fingerprint': 0}; selected 20; ok 20; fail 0; subjects 20 (census measured 20); hours 18.91; subject rules {'bids': 20}
- errors: 0
- first and last recordings (of 20):
  - {"bids": "sub-01/ses-01/nirs/sub-01_ses-01_task-InterauralCoherence_nirs.snirf", "n_times_src": 29577, "n_times_out": 29577, "n_ch_src": 176, "data_exact": true, "time_equal": true, "events_src": 127, "events_tsv": 125, "events_from": "source_events_tsv", "fs": 7.8125, "duration_s": 3785.86, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 176}}
  - {"bids": "sub-02/ses-01/nirs/sub-02_ses-01_task-InterauralCoherence_nirs.snirf", "n_times_src": 30118, "n_times_out": 30118, "n_ch_src": 176, "data_exact": true, "time_equal": true, "events_src": 127, "events_tsv": 125, "events_from": "source_events_tsv", "fs": 7.8125, "duration_s": 3855.1, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 176}}
  - {"bids": "sub-03/ses-01/nirs/sub-03_ses-01_task-InterauralCoherence_nirs.snirf", "n_times_src": 30841, "n_times_out": 30841, "n_ch_src": 176, "data_exact": true, "time_equal": true, "events_src": 127, "events_tsv": 125, "events_from": "source_events_tsv", "fs": 7.8125, "duration_s": 3947.65, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 176}}
  - {"bids": "sub-19/ses-01/nirs/sub-19_ses-01_task-InterauralCoherence_nirs.snirf", "n_times_src": 10850, "n_times_out": 10850, "n_ch_src": 176, "data_exact": true, "time_equal": true, "events_src": 102, "events_tsv": 100, "events_from": "source_events_tsv", "fs": 3.90625, "duration_s": 2777.6, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 176}}
  - {"bids": "sub-20/ses-01/nirs/sub-20_ses-01_task-InterauralCoherence_nirs.snirf", "n_times_src": 10862, "n_times_out": 10862, "n_ch_src": 176, "data_exact": true, "time_equal": true, "events_src": 102, "events_tsv": 100, "events_from": "source_events_tsv", "fs": 3.90625, "duration_s": 2780.67, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 176}}
- aggregates over recordings: {'data_exact': 20, 'time_equal': 20, 'mne_ok': 20, 'optodes_differ_from_first_run': 0, 'pos_dim_3': 20, 'events_from_source_events_tsv': 20}

## Tree (top level + first subject; tree total 126 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-01
- sub-02
- sub-03
- sub-04
- sub-05
- sub-06
- sub-07
- sub-08
- sub-09
- sub-10
- sub-11
- sub-12
- sub-13
- sub-14
- sub-15
- sub-16
- sub-17
- sub-18
- sub-19
- sub-20

## dataset_description.json
```
{
  "Name": "Human cortical processing of interaural coherence (fNIRS)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "unknown",
  "Authors": [
    "Robert Luke",
    "Hamish Innes-Brown",
    "Jaime A. Undurraga",
    "David McAlpine"
  ],
  "ReferencesAndLinks": [
    "https://osf.io/tyzag/",
    "https://doi.org/10.1016/j.isci.2022.104181"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "4efc8a880f",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "URL": "https://osf.io/tyzag/"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1016/j.isci.2022.104181)."
}

```
## participants.tsv
```
participant_id	age	sex
sub-01	27	M
sub-02	30	M
sub-03	28	F
sub-04	25	M
sub-05	30	F
sub-06	28	M
sub-07	29	F
sub-08	25	M
sub-09	25	F
sub-10	28	F
sub-11	34	M
sub-12	30	F
sub-13	32	F
sub-14	26	F
sub-15	27	F
sub-16	27	M
sub-17	27	F
sub-18	30	F
sub-19	27	M
sub-20	26	F

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  },
  "age": {
    "Description": "Age as given in the source (participants.tsv, or the recording file header)",
    "Units": "year"
  },
  "sex": {
    "Description": "Sex as given in the source"
  }
}

```
## README
```
# Human cortical processing of interaural coherence (fNIRS)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Data from the article Human cortical processing of interaural coherence Robert Luke, Hamish Innes- Brown, Jaime A. Undurraga, David McAlpine https://doi.org/10.1016/j.isci.2022.104181 Data is provided in BIDS format along with a small example

## Source

- Repository: osf (osf:tyzag)
- URL: https://osf.io/tyzag/
- Creators (repository metadata): Robert Luke
- Publication year: 2022
- Licence stated by the source: unknown (no licence stated; private copy, not for redistribution)
- Associated paper: doi:10.1016/j.isci.2022.104181 (Human cortical processing of interaural coherence) [paper link (confirmed, repo;title)]

## Contents of this copy

- Recordings converted: 20 of 20 selected (snirf files in the release); subjects: 20; total duration: 18.91 h.
- fNIRS recording files found by the census, by format: {'snirf': 20}. Only the snirf files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'ipynb': 9, 'ds_store': 4, 'py': 2, 'png': 2, '': 1, 'eps': 1}. They stay available from the source repository.
- Tasks (BIDS task labels): InterauralCoherence.
- Wavelengths (census, nm): 760; 850.
- Signal type: channels.tsv type/units/status of 20 runs are those stated by the source BIDS channels.tsv (the SNIRF dataType is kept as exported by the authors).

## Participants

- participants.tsv lists the 20 converted subjects. Columns age, sex come from the source participants.tsv or the recording file headers (20 subjects).
- Paper text on participants (scope as stated in the paper, which may cover a subgroup or a larger sample than this release): "Seven adult participants (4 female, 3 male) volunteered for this study, and each condition was completed by a total of 5 participants."
- Paper text on sex split (scope as stated in the paper, which may cover a subgroup or a larger sample than this release): "Seven adult participants (4 female, 3 male) volunteered for this study, and each condition was completed by a total of 5 participants."
- Census value, age range: 25.0-34.0 years (source: BIDS participants.tsv).
- Census value, population: Healthy (source: paper (gold)).

## Conversion

- SNIRF files were copied object by object (signals, time, probe, stimuli and auxiliary groups unchanged). Only /nirs/metaDataTags was rewritten: SubjectID set to the BIDS label, MeasurementDate reduced to year-month-01 (or set to unknown when the tag held no date), and tags outside a technical allow-list (units, manufacturer, model, software version, measurement time of day) dropped.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 20 of 20 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.

## Optode positions

- Positions stored in the source files were kept as they are (dimensions seen: [3]); coordsystem.json carries the coordinate system stated by the source BIDS coordsystem.json.
- Census position class: (b) 3D positions, subject/unstated frame.

## Events

- 2250 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.
- For 20 runs the source BIDS events.tsv was copied as is (it is the curated event list).
- Condition labels found by the census: Control; Audio/IAC100; Audio/IAC000; Audio/IAC089; Audio/IAC050; Audio/IAC025; 1.0; 15.0; 2.0; 5.0; 6.0; 3.0.

## Known gaps

- no licence stated by the source.


```
## sample sub-01/ses-01/nirs/sub-01_ses-01_task-InterauralCoherence_nirs.json
```
{
  "TaskName": "InterauralCoherence",
  "SamplingFrequency": 7.8125,
  "NIRSChannelCount": 176,
  "NIRSSourceOptodeCount": 16,
  "NIRSDetectorOptodeCount": 16,
  "RecordingDuration": 3785.86,
  "RecordingType": "continuous",
  "Manufacturer": "SNIRF",
  "PowerLineFrequency": 50.0,
  "SoftwareFilters": "n/a",
  "EEGChannelCount": 0,
  "EOGChannelCount": 0,
  "ECGChannelCount": 0,
  "EMGChannelCount": 0,
  "MiscChannelCount": 0,
  "TriggerChannelCount": 0
}

```
## sample sub-01/ses-01/nirs/sub-01_ses-01_task-InterauralCoherence_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status	status_description
S1_D1 760	NIRSCWAMPLITUDE	S1	D1	760.0	V	good	n/a
S1_D1 850	NIRSCWAMPLITUDE	S1	D1	850.0	V	good	n/a
S1_D2 760	NIRSCWAMPLITUDE	S1	D2	760.0	V	good	n/a
S1_D2 850	NIRSCWAMPLITUDE	S1	D2	850.0	V	good	n/a
S1_D3 760	NIRSCWAMPLITUDE	S1	D3	760.0	V	good	n/a
S1_D3 850	NIRSCWAMPLITUDE	S1	D3	850.0	V	good	n/a
S2_D1 760	NIRSCWAMPLITUDE	S2	D1	760.0	V	good	n/a
S2_D1 850	NIRSCWAMPLITUDE	S2	D1	850.0	V	good	n/a
S2_D2 760	NIRSCWAMPLITUDE	S2	D2	760.0	V	good	n/a
S2_D2 850	NIRSCWAMPLITUDE	S2	D2	850.0	V	good	n/a
S2_D3 760	NIRSCWAMPLITUDE	S2	D3	760.0	V	good	n/a
S2_D3 850	NIRSCWAMPLITUDE	S2	D3	850.0	V	good	n/a
S2_D4 760	NIRSCWAMPLITUDE	S2	D4	760.0	V	good	n/a
S2_D4 850	NIRSCWAMPLITUDE	S2	D4	850.0	V	good	n/a
S3_D1 760	NIRSCWAMPLITUDE	S3	D1	760.0	V	good	n/a
S3_D1 850	NIRSCWAMPLITUDE	S3	D1	850.0	V	good	n/a
S3_D2 760	NIRSCWAMPLITUDE	S3	D2	760.0	V	good	n/a
S3_D2 850	NIRSCWAMPLITUDE	S3	D2	850.0	V	good	n/a
S3_D3 760	NIRSCWAMPLITUDE	S3	D3	760.0	V	good	n/a
S3_D3 850	NIRSCWAMPLITUDE	S3	D3	850.0	V	good	n/a
S3_D4 760	NIRSCWAMPLITUDE	S3	D4	760.0	V	good	n/a
S3_D4 850	NIRSCWAMPLITUDE	S3	D4	850.0	V	good	n/a
S3_D5 760	NIRSCWAMPLITUDE	S3	D5	760.0	V	good	n/a
S3_D5 850	NIRSCWAMPLITUDE	S3	D5	850.0	V	good	n/a
S4_D1 760	NIRSCWAMPLITUDE	S4	D1	760.0	V	good	n/a
S4_D1 850	NIRSCWAMPLITUDE	S4	D1	850.0	V	good	n/a
S4_D2 760	NIRSCWAMPLITUDE	S4	D2	760.0	V	good	n/a
S4_D2 850	NIRSCWAMPLITUDE	S4	D2	850.0	V	good	n/a
S4_D3 760	NIRSCWAMPLITUDE	S4	D3	760.0	V	good	n/a
S4
```
## sample sub-01/ses-01/nirs/sub-01_ses-01_task-InterauralCoherence_events.tsv
```
onset	duration	trial_type	value	sample
35.712	5.0	Audio/IAC050	3	279
69.248	5.0	Audio/IAC050	3	541
108.416	5.0	Audio/IAC000	1	847
136.704	5.0	Audio/IAC100	4	1068
171.136	5.0	Audio/IAC025	2	1337
211.84	5.0	Audio/IAC025	2	1655
247.68	5.0	Audio/IAC000	1	1935
288.64	5.0	Audio/IAC100	4	2255
313.088	5.0	Audio/IAC000	1	2446
350.592	5.0	Audio/IAC050	3	2739
384.384	5.0	Audio/IAC100	4	3003
416.256	5.0	Audio/IAC100	4	3252
449.408	5.0	Audio/IAC000	1	3511
486.144	5.0	Audio/IAC000	1	3798
508.032	5.0	Audio/IAC025	2	3969
532.608	5.0	Audio/IAC100	4	4161
559.232	5.0	Audio/IAC025	2	4369
595.968	5.0	Audio/IAC000	1	4656
620.032	5.0	Control	5	4844
646.144	5.0	Audio/IAC000	1	5048
667.776	5.0	Audio/IAC000	1	5217
701.568	5.0	Audio/IAC050	3	5481
723.712	5.0	Control	5	5654
759.936	5.0	Audio/IAC050	3	5937
786.816	5.0	Audio/IAC100	4	6147
808.96	5.0	Audio/IAC025	2	6320
830.08	5.0	Control	5	6485
858.752	5.0	Audio/IAC000	1	6709
880.128	5.0	Audio/IAC025	2	6876
905.6	5.0	Audio/IAC100	4	7075
936.704	5.0	Audio/IAC050	3	7318
959.872	5.0	Audio/IAC025	2	7499
990.464	5.0	Audio/IAC025	2	7738
1028.736	5.0	Control	5	8037
1066.112	5.0	Audio/IAC050	3	8329
1091.712	5.0	Control	5	8529
1112.96	5.0	Audio/IAC025	2	8695
1135.872	5.0	Audio/IAC100	4	8874
1158.528	5.0	Control	5	9051
1190.144	5.0	Audio/IAC025	2	9298
1213.184	5.0	Audio/IAC100	4	9478
1252.352	5.0	Audio/IAC050	3	9784
1285.248	5.0	Audio/IAC025	2	10041
1317.632	5.0	Control	5	10294
1348.864	5.0	Audio/IAC025	2	10538
1370.496	5.0	Audio/IAC100	4	10707
1403.136	5.0	Control
```
## sample sub-01/ses-01/nirs/sub-01_ses-01_optodes.tsv
```
name	type	x	y	z
S1	source	-0.0587153	-0.0597758	0.0806362
S2	source	-0.0726223	-0.0456917	0.0696709
S3	source	-0.080884	-0.030404	0.0517762
S4	source	-0.0543585	-0.0305921	0.120074
S5	source	-0.0712055	-0.0128743	0.107879
S6	source	-0.0832573	0.00381266	0.088475
S7	source	-0.0859044	0.0189717	0.0650976
S8	source	-0.0843891	0.0322699	0.0419491
S9	source	0.0549062	-0.0595443	0.0813032
S10	source	0.0690303	-0.045194	0.0703242
S11	source	0.0773523	-0.0297609	0.0524308
S12	source	0.0500687	-0.0301689	0.120788
S13	source	0.0671277	-0.0121992	0.108573
S14	source	0.0792798	0.00496347	0.0891861
S15	source	0.0818869	0.0204279	0.0657133
S16	source	0.0805472	0.0334697	0.0427021
D1	detector	-0.0600157	-0.0466713	0.100324
D2	detector	-0.0753074	-0.0305424	0.0890146
D3	detector	-0.0844666	-0.0142706	0.0700316
D4	detector	-0.0881778	0.000577521	0.0469856
D5	detector	-0.0866532	0.0142595	0.024229
D6	detector	-0.0595803	0.00657703	0.122223
D7	detector	-0.0724242	0.0234729	0.103222
D8	detector	-0.0785254	0.0383358	0.0804803
D9	detector	0.0561054	-0.0462695	0.101057
D10	detector	0.0715256	-0.0299469	0.0898286
D11	detector	0.0808973	-0.0134688	0.0706999
D12	detector	0.0840716	0.00180653	0.0478656
D13	detector	0.0828041	0.0157302	0.0248515
D14	detector	0.0551183	0.00738981	0.122732
D15	detector	0.0679159	0.0246825	0.103666
D16	detector	0.0743894	0.0394147	0.0809631

```
## sample sub-01/ses-01/nirs/sub-01_ses-01_coordsystem.json
```
{
  "NIRSCoordinateSystem": "CapTrak",
  "NIRSCoordinateUnits": "m",
  "NIRSCoordinateSystemDescription": "The X-axis goes from the left preauricular point (LPA) through the right preauricular point (RPA). The Y-axis goes orthogonally to the X-axis through the nasion (NAS). The Z-axis goes orthogonally to the XY-plane through the vertex of the head. This corresponds to a \"RAS\" orientation with the origin of the coordinate system approximately between the ears. See Appendix VIII in the BIDS specification."
}

```
