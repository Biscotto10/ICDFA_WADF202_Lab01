# 07 – Requirements traceability

Legend: ✅ done and evidenced · ⚠️ partially done / problem documented · ⏳ not performed in the original session.

| # | Required evidence | Status | Where to find it |
|---:|---|:--:|---|
| 1 | Dedicated lab folder structure | ✅ | Fig. 01; `docs/02` §1 |
| 2 | Image filename, size, location | ✅ | Fig. 02; `docs/02` §2 |
| 3 | MD5 and SHA-256 of the image | ✅ | Fig. 03; `hashes/image_*_initial.txt` |
| 4 | Mini chain-of-custody / evidence worksheet | ✅ | `docs/02` §6 (source URL and signatures not recorded) |
| 5 | Autopsy case creation and evidence source | ✅ | Fig. 05–06; `autopsy/case/` |
| 6 | Autopsy deleted-file listing | ✅ | Fig. 07–11; `docs/03` §A3 |
| 7 | Autopsy keyword-search results | ⏳ | No search performed |
| 8 | Tagged/recovered Autopsy evidence and generated report | ⚠️ | Extraction Fig. 13 ✅; report Fig. 15–18 ✅; **no tags**, report generated before ingest completed |
| 9 | `img_stat`, `mmls`/`fsstat`, `fls` outputs | ⚠️ | `img_stat` Fig. 20 ✅, `fsstat` Fig. 21 ✅, `fls` Fig. 22 ✅; `mmls` output empty |
| 10 | Recursive deleted-file listing with `fls` | ✅ | Fig. 23; `sleuthkit/output/fls_deleted_recursive.txt` |
| 11 | Metadata address of INCOME.XLS | ✅ | **13** – Fig. 24; `income_entry.txt` |
| 12 | INCOME.XLS recovery with `icat` | ⚠️ | Success shown in Fig. 25; file later truncated (Fig. 26) |
| 13 | `istat` output (size and data units) | ✅ | Fig. 25; `istat_income.txt` – 13,824 B, sectors 285–311 |
| 14 | `blkcat` recovery attempt and evidence | ⏳ | Output file is 0 bytes; no successful recovery |
| 15 | Hash comparison of recovered copies incl. `tsk_recover` | ⚠️ | Deleted files ✅ (identical); `Income.xls` comparison failed first time (Fig. 28); reference hash available in `docs/05` |
| 16 | Spreadsheet examined/converted locally | ✅ | Fig. 13 (Autopsy text) and Fig. 14 (Excel) |
| – | One professional PDF report | ✅ | `report/ICDFA_Lab01_Forensic_Report.pdf` |
| – | ZIP with recovered files, reports, screenshots (no `.dd`) | ✅ | This repository |
| – | Final integrity check of the image | ✅ | Re-hashed at packaging; matches (`docs/02` §5) |

**Summary:** 10 items complete, 4 partial, 2 not performed (keyword search, `blkcat`).
