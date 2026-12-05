# 10 – Reproduction guide

Goal: let a reviewer obtain the same results from the same image.

1. Obtain `Ch01InChap01.dd` from the authorised source and check it against the hashes in `hashes/`:
   ```bash
   md5sum Ch01InChap01.dd      # a117773bcf1fc88ec0ab8e0a349fbbcb
   sha256sum Ch01InChap01.dd   # 3ce8053e4f3d9c8ab98b3aadb2480685efb8e4980d34297b83bd5a09b1a7b122
   chmod 444 Ch01InChap01.dd
   ```
2. Install the tools: `sudo apt install sleuthkit` (Autopsy 4.x from sleuthkit.org for the GUI part).
3. Run the Sleuth Kit part:
   ```bash
   ./scripts/reproduce_analysis.sh /path/to/Ch01InChap01.dd
   ```
   Output goes to `./work_output/` – compare it with `sleuthkit/output/` and `hashes/`.
4. Expected key results: inode of `INCOME.XLS` = **13**, size **13,824**, sectors **285–311**, four deleted
   inodes **8, 11, 15, 17**, `INCOME.XLS` MD5 `6a2e65afc5af4fc5f9da2859df134eac`.
5. Autopsy part: create a case, add the image, open *Views → Deleted Files → File System* (4 files expected),
   extract `Income.xls`, then run *Generate Report → HTML*. Run **Keyword Search** and **tag** items **before**
   generating the report, and wait for ingest to finish.
6. Verify repository files: `./scripts/verify_repository_hashes.sh`.

## Open items (to complete the lab fully)
* Autopsy: keyword search (e.g. `income`, `domain`, `ftp`), tagging, regenerate the report.
* Sleuth Kit: repeat `icat $IMG 13`, run `blkcat $IMG 285 27`, hash all copies, re-run `mmls`.
