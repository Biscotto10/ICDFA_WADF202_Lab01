# 05 – Recovered files and hash comparison

## 1. Deleted files – `icat` vs `tsk_recover`
Hashes were computed on the files stored in this repository (`hashes/recovered_files_verified.txt`).

| File | Inode | Size (B) | icat MD5 | tsk_recover MD5 | Identical |
|---|---:|---:|---|---|:--:|
| Billing Letter.doc | 8 | 24,064 | `9fe241d0dde27e83442010b3eee5ad32` | `9fe241d0dde27e83442010b3eee5ad32` | ✅ |
| confirmation.txt | 11 | 227 | `18e391549e4a8bc990b264f590fb33bb` | `18e391549e4a8bc990b264f590fb33bb` | ✅ |
| letter1.txt | 15 | 121 | `49f68104660a091a4c015e86f3151237` | `49f68104660a091a4c015e86f3151237` | ✅ |
| Regrets.doc | 17 | 23,552 | `ebcfbf22bdf81a60f6a16709d30c1dad` | `ebcfbf22bdf81a60f6a16709d30c1dad` | ✅ |

SHA-256 values are identical as well (see `hashes/recovered_files_verified.txt`).
`Client Info.mdb` (allocated, 104,448 B, MD5 `eccbad3940b179265dc597b793576770`) exists only in the
`tsk_recover` output.

## 2. `INCOME.XLS` (inode 13) – all copies

| Copy | Path | Size (B) | MD5 | Status |
|---|---|---:|---|---|
| tsk_recover | `recovered/tsk_recover/Income.xls` | 13,824 | `6a2e65afc5af4fc5f9da2859df134eac` | ✅ valid OLE2 spreadsheet, **reference copy** |
| Direct read of sectors 285–311 (independent check) | – | 13,824 | `6a2e65afc5af4fc5f9da2859df134eac` | ✅ identical to tsk_recover |
| icat – first run (Fig. 25) | – (overwritten) | 13,824 | not hashed | ✅ size + signature OK on screen, file later lost |
| icat – final file | `recovered/_failed_attempts/INCOME_icat_0bytes.xls` | 0 | `d41d8cd98f00b204e9800998ecf8427e` | ❌ empty (MD5 of empty input) |
| blkcat | `recovered/_failed_attempts/INCOME_blkcat_0bytes.xls` | 0 | `d41d8cd98f00b204e9800998ecf8427e` | ❌ empty |
| Autopsy extract, opened in Excel | `recovered/autopsy/Income.xls` | 13,824 | `f131435398e7402160c24d2ac58f252f` | ⚠️ same size, **different hash** |

### Why the Excel-examined copy differs
It differs from the reference copy in 22 bytes (offsets 552–567 and 13,420–13,427, inside the OLE2 structure),
while keeping the same size and OLE2 signature. The most likely cause is that the file was **opened and saved**
in Excel after extraction (Fig. 14 shows Excel in *Compatibility Mode*). This is an inference, not a proven
fact. Consequence: this copy is a *working copy*, **not** a forensic copy; the reference for integrity is
`recovered/tsk_recover/Income.xls` (and the data in the image).

### Expected result of a correct `icat` / `blkcat`
Because 27 × 512 = 13,824 = file size, a correct `icat $IMG 13` **and** a correct `blkcat $IMG 285 27` must both
give MD5 `6a2e65afc5af4fc5f9da2859df134eac` and SHA-256
`8d7cd7204d3dae161a8fa879e184865b3bc4a57a4e688abd522a9ff03f62252d`
(`hashes/independent_check_income_xls.txt`). No trimming of the `blkcat` output is needed.

## 3. Content of `Income.xls` (evidence item 16) – Fig. 13–14
Worksheet **"January Cash Flow"** – columns Setup / Contact / Confirmation / Total:

| Client | Total |
|---|---:|
| Laura Roper | $675.00 |
| Earnest Bell | $850.00 |
| Frank Haron | $800.00 |
| Thomas George | $720.00 |
| Randall Watson | $900.00 |
| **Grand Total** | **$3,945.00** |

(The sum 675 + 850 + 800 + 720 + 900 = 3,945 matches the spreadsheet.) Two of the names (Laura Roper, Randall Watson) also appear in the deleted
letters, linking the spreadsheet to the same business activity (domain registration services).
Document properties: author and last-saved-by *Amelia Phillips*, created 2002-11-23, last saved 2005-12-09.
