# 04 – Part B: The Sleuth Kit analysis

All commands were run from `~/ICDFA_Lab01/04_sleuthkit_output` with
`IMG=~/ICDFA_Lab01/01_evidence_original/Ch01InChap01.dd` (Fig. 19). Raw outputs are in `sleuthkit/output/`.

## B1. `img_stat` (evidence item 9) – Fig. 20
```bash
img_stat $IMG | tee img_stat.txt
```
Image type **raw**, size **1,474,560 bytes**, sector size **512**.

## B2. `mmls`
```bash
mmls $IMG | tee mmls.txt
```
`sleuthkit/output/mmls.txt` is **empty** and the command was not captured in a screenshot. `fsstat` shows
*Sectors before file system: 0*, i.e. the file system starts at sector 0 – consistent with an image that has
no partition table (a "superfloppy"). `-o` offsets were therefore not needed.

## B3. `fsstat` – Fig. 21
```bash
fsstat $IMG | tee fsstat.txt
```
| Property | Value |
|---|---|
| File system | **FAT12** |
| Total range | sectors 0 – 2,879 |
| Reserved / boot sector | sector 0 |
| FAT 0 / FAT 1 | sectors 1–9 / 10–18 |
| Root directory | sectors 19–32 |
| Cluster area | sectors 33–2,879 |
| Sector size / cluster size | 512 B / 512 B (1 sector per cluster) |
| Metadata range | 2 – 45,782 |
| Cluster range | 2 – 2,848 |
| FAT chains shown | `33-236 (204) → EOF` and `285-311 (27) → EOF` |

Observations: OEM name, volume ID and labels are blank/garbled (boot-sector fields not meaningfully set).
The two FAT chains belong to the two **allocated** files – 204 sectors × 512 = 104,448 B = `Client Info.mdb`,
and 27 sectors × 512 = 13,824 B = `Income.xls`. Deleted files no longer have FAT chains.

## B4. `fls` listings (evidence items 9–10) – Fig. 22–23
```bash
fls $IMG | tee fls_root.txt
fls -r -d $IMG | tee fls_deleted_recursive.txt        # deleted only, recursive
fls -r -p $IMG | tee fls_full_paths.txt               # all entries, full paths
fls -r -d -p $IMG | tee fls_deleted_paths.txt         # deleted only, full paths
```
| Entry | Meaning |
|---|---|
| `r/r 5: Client Info.mdb` | allocated file |
| `r/r * 8: Billing Letter.doc` | **deleted** (`*`) |
| `r/r * 11: confirmation.txt` | **deleted** |
| `r/r 13: Income.xls` | allocated file |
| `r/r * 15: letter1.txt` | **deleted** |
| `r/r * 17: Regrets.doc` | **deleted** |
| `v/v 45779–45781: $MBR, $FAT1, $FAT2`, `V/V 45782: $OrphanFiles` | virtual entries created by TSK |

There are no sub-directories, so the recursive listing adds nothing beyond the root listing.

## B5. Locating `INCOME.XLS` (evidence item 11) – Fig. 24
```bash
fls -r -p $IMG | grep -i income | tee income_entry.txt      # -> r/r 13: Income.xls
```
**Metadata address = 13.** `grep -i` matched `Income.xls` despite the different case; `istat` shows the
8.3 short name `INCOME.XLS`.

## B6. `istat` (evidence item 13) – Fig. 25
```bash
ADDR=13
istat $IMG $ADDR | tee istat_income.txt
```
| Field | Value |
|---|---|
| Directory entry | 13, **Allocated** |
| Attributes | File, Archive |
| Size | **13,824 bytes** |
| Name | INCOME.XLS |
| Written / Accessed / Created | 2005-12-09 06:52:18 / 2005-12-09 00:00:00 / 2005-12-09 06:59:07 (WAT) |
| **Data units (sectors)** | **285 – 311** (27 consecutive sectors) |

## B7. `icat` (evidence item 12) – Fig. 25–26
```bash
icat $IMG $ADDR > ~/ICDFA_Lab01/05_recovered/icat/INCOME_icat.xls
ls -l …/INCOME_icat.xls ; file …/INCOME_icat.xls
```
First run (15:09, Fig. 25): file of **13,824 bytes**, identified by `file` as *Composite Document File V2 –
Microsoft Excel*, author *Amelia Phillips*, last saved 2005-12-09 14:52:18. A **later re-run with `ADDR` unset**
(15:11, Fig. 26) printed `Invalid inode address: ADDR` and truncated the file to **0 bytes**; see
[`06`](06_errors_and_corrective_actions.md).

The four deleted files were also recovered with `icat` (inodes 8, 11, 15, 17) – `recovered/icat/`.

## B8. `blkcat`
A `blkcat` output file exists but is **0 bytes**; the command was not captured on screen. The data units to use
are known from `istat` (start sector **285**, **27** sectors). No successful `blkcat` recovery is claimed.

## B9. `tsk_recover` (evidence item 15, part) – Fig. 27
```bash
tsk_recover -e $IMG ~/ICDFA_Lab01/05_recovered/tsk_recover/
find ~/ICDFA_Lab01/05_recovered/tsk_recover/ -type f -ls
```
**6 files recovered** (`-e` = allocated + deleted): Billing Letter.doc 24,064 B · Income.xls 13,824 B ·
confirmation.txt 227 B · letter1.txt 121 B · Client Info.mdb 104,448 B · Regrets.doc 23,552 B.
