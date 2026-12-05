# 06 – Errors, observations and corrective actions

Every significant error met during the session, with cause and correction. "Applied" = done in the original
session; "To apply" = recommended correction, **not yet executed** in the original session.

| # | Command / step | Error or observation | Cause | Corrective action | Status |
|---|---|---|---|---|---|
| E1 | `img_stat $IMG` | `raw_open: … No such file or directory` | The image was not yet inside `01_evidence_original/` | Image moved to the evidence folder, hashes re-checked, command re-run (Fig. 20 shows the successful run) | Applied |
| E2 | `tee` typed alone; `IMG=… \| tee` | Terminal waited for input (Ctrl+C); variable not usable | `tee` needs a file argument and belongs at the end of a pipeline | Re-typed `IMG=…` and used `cmd \| tee file` | Applied |
| E3 | `istat $IMG ADDR`, `icat $IMG ADDR` | `Invalid inode number: ADDR` / `Invalid inode address: ADDR` (Fig. 26) | The placeholder `ADDR` was typed literally; the shell variable did not exist in that command | Inode found with `fls -r -p $IMG \| grep -i income` → **13**; `ADDR=13` then `istat $IMG $ADDR` | Applied (Fig. 25) |
| E4 | `icat $IMG $ADDR > …/INCOME_icat.xls` (second run, 15:11) | File became **0 bytes**; `file` says "empty" (Fig. 26). The first run at 15:09 had produced 13,824 bytes (Fig. 25) | `ADDR` was unset again; the shell `>` redirection truncates the output file **before** icat fails | Re-run `icat $IMG 13 > …` (expected MD5 `6a2e65af…`). `scripts/reproduce_analysis.sh` now uses `set -u` and writes to a temporary file first | **To apply** |
| E5 | `md5sum … tsk_recover/**/INCOME.XLS autopsy/INCOME.XLS` | `No such file or directory`; the two existing files returned the hash of an empty file (`d41d8cd9…` / `e3b0c442…`) (Fig. 28) | (a) `**` needs `shopt -s globstar` and there is no sub-folder; (b) the file is named `Income.xls`, not `INCOME.XLS` (Linux is case-sensitive); (c) `autopsy/` was empty; (d) icat/blkcat files were 0 bytes | Use real paths: `md5sum icat/* tsk_recover/* autopsy/*` after fixing E4/E6 | **To apply** |
| E6 | `blkcat` | Output file `INCOME_blkcat.xls` is 0 bytes; command not captured on screen | Block address / count not supplied correctly (same placeholder problem as E3) | `blkcat $IMG 285 27 > INCOME_blkcat.xls` (start sector and count from `istat`; 27 × 512 = 13,824 = exact size) | **To apply** |
| E7 | Autopsy HTML report | Banner "run before ingest services completed"; Tagged Files/Images/Results = 0 | Report generated while ingest was still running (14:36) and before any tagging | Tag evidence, wait for ingest to finish, regenerate (*All Tagged Results*) | **To apply** |
| E8 | `mmls $IMG` | `mmls.txt` is empty; no screenshot | Probably no partition table (file system at sector 0) – not confirmed on screen | Re-run `mmls $IMG 2>&1 \| tee mmls.txt` and screenshot the message | **To apply** |
| E9 | Autopsy case name | Name ends with a dot (`…Ch01InChap01.`) | Typo in the wizard | Cosmetic; kept to stay consistent with the case folder and report | Noted |
| E10 | `recovered/autopsy/Income.xls` | Hash differs from the forensic reference copy | File was opened/saved in Excel after extraction (inference) | Use `tsk_recover`/`icat` copy as the reference; re-extract from Autopsy into `05_recovered/autopsy/` and hash **before** opening | **To apply** |

## Lessons learned
1. Never type placeholders; define variables once (`IMG`, `ADDR`) and check them with `echo`.
2. Write recoveries to a temporary file and move it only on success (`>` truncates immediately).
3. Hash copies **before** opening them in any application.
4. Always run `ls -l` and `file` after a recovery; a 0-byte file is the hash of "nothing" (`d41d8cd9…`).

## Evidence of the errors
📷 `screenshots/05_errors_and_corrections/fig26_icat_invalid_inode_ADDR_error.png`
📷 `screenshots/05_errors_and_corrections/fig28_hash_comparison_errors_empty_files.png`
📁 `recovered/_failed_attempts/` (kept so the failure can be inspected)
📁 `hashes/recovered_md5_AS_PRODUCED_flawed.txt`, `hashes/recovered_sha256_AS_PRODUCED_flawed.txt`
