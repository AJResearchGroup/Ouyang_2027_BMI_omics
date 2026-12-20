## multiomics_mediation_bmi_cvd
Code for Multi-omics analyses reveal that obesity-related cardiometabolic disease risk is largely mediated through molecular alterations

### Running in an authorised data environment

Run scripts from the analysis working directory, with `read_withdrawals.R`
available there. The input paths below are configurable through environment
variables. Defaults are illustrative local paths, not distributed data.
Set the variables in your secure environment only; do not commit real paths,
credentials, participant data, or output objects.

| Variable | Default | Input |
| --- | --- | --- |
| ANALYSIS_DIR | Current working directory | Analysis working directory |
| UKB_BASELINE_TAB | data/baseline.tab | Baseline, BMI and covariate extract |
| UKB_CLINICAL_TAB | data/clinical.tab | Clinical and death-date extract |
| UKB_TOWNSEND_TAB | data/townsend.tab | Additional covariate extract |
| UKB_NMR_SCRIPT | data/nmr_import.R | Original NMR import script (creates `bd`) |
| UKB_WITHDRAWALS | data/withdrawals.csv | One-column withdrawal CSV, with optional `f.eid` or `eid` header |

Use the correct approved input versions for the analysis. The withdrawal reader
retains the first ID when no header is present; verify the file format and
exclusion counts locally before using the revised scripts for results.

The repository uses a restrictive `.gitignore` allowing only the reviewed source
files. This does not protect files already tracked, files outside this directory,
or files added with force. Keep all data, generated results, model objects,
workspaces, logs and authentication tokens in the authorised environment.
The original scripts may write such files to their working directory.
Review any new source or output before sharing. Additional dependencies and input
files referred to by the original scripts are not included in this repository.
