# recovered/

| Folder | Content | Method |
|---|---|---|
| `icat/` | The 4 deleted files (inodes 8, 11, 15, 17) | `icat $IMG <inode>` |
| `tsk_recover/` | 6 files: 4 deleted + `Income.xls` + `Client Info.mdb` | `tsk_recover -e` |
| `autopsy/` | `Income.xls` examined in Excel – **hash differs** from the forensic copy (see docs/05) | Autopsy *Extract File(s)* |
| `_failed_attempts/` | 0-byte `icat` / `blkcat` outputs kept for transparency | see docs/06 (E4, E6) |

Reference copy of `INCOME.XLS`: `tsk_recover/Income.xls` (MD5 `6a2e65afc5af4fc5f9da2859df134eac`).
