# 02 – Evidence handling and chain of custody

## 1. Working-directory structure (evidence item 1)
Created in one command (Fig. 01):

```bash
mkdir -p ~/ICDFA_Lab01/{01_evidence_original,02_working,03_autopsy_case,04_sleuthkit_output,\
05_recovered/{icat,blkcat,tsk_recover,autopsy},06_screenshots,07_reports,08_hashes,09_notes}
tree ~/ICDFA_Lab01
```
Result: 14 directories, separating the **read-only original** (`01_evidence_original`) from every output
folder. In this repository the same content is reorganised into `sleuthkit/`, `autopsy/`, `recovered/`,
`hashes/`, `screenshots/` and `docs/`.

📷 `screenshots/01_setup_and_evidence_handling/fig01_folder_structure_mkdir_tree.png`

## 2. Evidence identification (evidence item 2)
```bash
ls -l Ch01InChap01.dd
stat Ch01InChap01.dd
pwd
```
| Attribute | Value (from Fig. 02) |
|---|---|
| File name | `Ch01InChap01.dd` |
| Size | **1,474,560 bytes** (2,880 blocks of 512 B) |
| Location (Linux copy) | `/home/brisco/ICDFA_Lab01/…` (moved into `01_evidence_original/`) |
| Location (Autopsy copy) | `C:\Users\BISCOTTO TECH\Downloads\Ch01InChap01.dd` (from the Autopsy report, Fig. 18) |
| File timestamps (Linux) | Modify 2026-12-05 13:10:56 +0100; Access/Change/Birth 13:51:23 +0100 |

📷 `fig02_image_ls_stat_pwd.png`

## 3. Hashes **before** analysis (evidence item 3)
```bash
md5sum    Ch01InChap01.dd | tee ~/ICDFA_Lab01/08_hashes/image_md5_initial.txt
sha256sum Ch01InChap01.dd | tee ~/ICDFA_Lab01/08_hashes/image_sha256_initial.txt
```
| Algorithm | Hash |
|---|---|
| MD5 | `a117773bcf1fc88ec0ab8e0a349fbbcb` |
| SHA-256 | `3ce8053e4f3d9c8ab98b3aadb2480685efb8e4980d34297b83bd5a09b1a7b122` |

📷 `fig03_image_md5_sha256_hashes.png` · 📄 `hashes/image_md5_initial.txt`, `hashes/image_sha256_initial.txt`

## 4. Write protection
```bash
chmod 444 Ch01InChap01.dd      # r--r--r--
ls -l Ch01InChap01.dd
```
Result: `-r--r--r--` (Fig. 04). All later outputs were written to other folders.

📷 `fig04_image_chmod_read_only.png`

## 5. Integrity re-verification
The image copy contained in the analyst's archive was re-hashed while assembling this repository and
**matches both initial hashes** (see `hashes/independent_check_income_xls.txt`). A final re-hash screenshot
from the original session does not exist; the verification above replaces it and is labelled as such.

## 6. Mini chain-of-custody / evidence worksheet (evidence item 4)

| Field | Entry |
|---|---|
| Evidence ID | ICDFA-LAB01-001 |
| Description | Raw forensic image `Ch01InChap01.dd`, FAT12, 1,474,560 bytes |
| Source of acquisition | Authorised ICDFA training image supplied for the practical (exact download URL **not recorded** in the session material) |
| Date of acquisition | 2026-12-05 |
| Acquired / handled by | BISCOTTO TECH (analyst) |
| Storage location | `~/ICDFA_Lab01/01_evidence_original/Ch01InChap01.dd` (read-only); second copy `C:\Users\BISCOTTO TECH\Downloads\` used by Autopsy |
| MD5 | `a117773bcf1fc88ec0ab8e0a349fbbcb` |
| SHA-256 | `3ce8053e4f3d9c8ab98b3aadb2480685efb8e4980d34297b83bd5a09b1a7b122` |

### Custody log
| # | Date / time (WAT) | Action | By | Tool | Result |
|---|---|---|---|---|---|
| 1 | 2026-12-05 ≈13:10 | Image obtained and placed in lab folder | Analyst | Browser / file manager | File present, 1,474,560 B |
| 2 | 2026-12-05 | Size and metadata recorded | Analyst | `ls`, `stat` | Fig. 02 |
| 3 | 2026-12-05 | MD5 + SHA-256 computed | Analyst | `md5sum`, `sha256sum` | Fig. 03 |
| 4 | 2026-12-05 | Set read-only | Analyst | `chmod 444` | Fig. 04 |
| 5 | 2026-12-05 ≈14:05 | Added to Autopsy case as data source | Analyst | Autopsy 4.23.1 | Fig. 05–06 |
| 6 | 2026-12-05 ≈15:09–15:12 | Analysed read-only with Sleuth Kit; outputs to separate folders | Analyst | TSK | Fig. 19–27 |
| 7 | 2026-12-05 | Integrity re-verified at packaging | Analyst | `md5sum`, `sha256sum` | Hashes match |

> Signatures / initials: to be added by the analyst on the printed worksheet. Fields that were not recorded
> during the session are marked as such rather than reconstructed.
