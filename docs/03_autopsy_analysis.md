# 03 – Part A: Autopsy analysis

Tool: **Autopsy 4.23.1** (Windows). Case data: `autopsy/case/`. HTML report: `autopsy/html_report/`.

## A1. Case creation (evidence item 5) – Fig. 05
| Setting | Value |
|---|---|
| Case name | `ICDFA_Lab01_Ch01InChap01.` (the trailing dot was typed in the wizard and is kept as-is) |
| Base directory | `C:\Users\BISCOTTO TECH\Desktop\Forensic Course and Lab\` |
| Case type | Single-user |
| Examiner (case database) | BISCOTTO TECH |

📷 `screenshots/02_autopsy_analysis/fig05_case_creation.png`

## A2. Evidence source – Fig. 06
The image was added as a *Disk Image or VM File* data source. Autopsy records:
* source path `C:\Users\BISCOTTO TECH\Downloads\Ch01InChap01.dd`
* sector size 512, size 1,474,560 bytes, **time zone `Africa/Douala`** (all Autopsy times are WAT)
* data source shown as `Ch01InChap01.dd_1 Host`

Ingest modules enabled (from the case database): Recent Activity, Hash Lookup, File Type Identification,
Extension Mismatch Detector, Embedded File Extractor, Picture Analyzer, Email Parser, Encryption Detection,
Interesting Files Identifier, Central Repository, PhotoRec Carver, Virtual Machine Extractor, Data Source
Integrity and the Android/iOS/DJI/YARA/GPX analyzers. **Keyword Search does not appear** among the modules recorded in the case database (it is only registered in the application log), which explains why no keyword hits exist.

📷 `fig06_data_source_tree.png`

## A3. Deleted-file identification (evidence item 6) – Fig. 07–11
*Views → Deleted Files → File System (4)* and *All (4)* list exactly **four** deleted files:

| Name | Size (B) | Modified (WAT) | Created (WAT) | Inode |
|---|---:|---|---|---:|
| Billing Letter.doc | 24,064 | 2005-12-09 06:50:28 | 2005-12-09 06:59:05 | 8 |
| confirmation.txt | 227 | 2005-12-09 06:52:58 | 2005-12-09 06:59:06 | 11 |
| letter1.txt | 121 | 2005-12-09 06:51:50 | 2005-12-09 06:59:09 | 15 |
| Regrets.doc | 23,552 | 2005-12-09 06:50:52 | 2005-12-09 06:59:09 | 17 |

(Inode numbers come from the case database and match the `fls` output.) Autopsy also lists two slack-space
entries, `confirmation.txt-slack` (285 B) and `letter1.txt-slack` (391 B), in the case database.

Content visible in the *Extracted Text* tab:

| Figure | File | Content (summary) |
|---|---|---|
| 08 | Billing Letter.doc | Letter dated 13 October 2005 to a client (Laura Roper) about registering a domain name and a registration fee |
| 09 | confirmation.txt | Message confirming a domain registration and giving an FTP address with login credentials (credentials not reproduced here) |
| 10 | letter1.txt | Short note from "George" to "Earl" asking to meet on the 18th of August |
| 11 | Regrets.doc | Letter dated 02 November 2005 to a client (Randall Watson) saying the requested domain names were already taken |

📷 `fig07_deleted_files_listing.png`, `fig08_…` to `fig11_…`

## A4. Office documents and `Income.xls` – Fig. 12–13
*File Views → File Types → By Extension → Documents → Office (3)* shows `Billing Letter.doc`, **`Income.xls`**
and `Regrets.doc`. `Income.xls` has **no red "deleted" mark**: it is an allocated file
(size 13,824 B, written 2005-12-09 06:52:18, created 06:59:07 WAT).

*Extract File(s)* on `Income.xls` produced the confirmation dialog "File(s) extracted" and the
*Extracted Text* tab shows the "January Cash Flow" table (Fig. 13).

📷 `fig12_office_documents_list.png`, `fig13_extract_Income_xls.png`
📁 `recovered/autopsy/Income.xls` (see the hash note in [`05`](05_recovered_files_and_hash_comparison.md))

## A5. HTML report – Fig. 15–18
*Generate Report → HTML Report* (header/footer left empty), scope **All Results**, completed at
**2026-12-05 14:36:20**. The report summary lists case `ICDFA_Lab01_Ch01InChap01.`, 1 data source, time zone
Africa/Douala, Autopsy 4.23.1. Two points are important and are repeated in the error log:

* the report shows the banner *"this report was run before ingest services completed"*;
* *Tagged Files / Images / Results* are **0**.

📷 `fig15_report_module_selection.png`, `fig16_report_configuration.png`,
`fig17_report_generation_complete.png`, `fig18_report_html_summary.png`
📁 `autopsy/html_report/html_report_2026-12-05_14-36-20/report.html`

## A6. Items not performed in Autopsy
* **Keyword searches** – no search was run (the case database contains no keyword-hit artifacts).
* **Tagging** – no file or result was tagged (0 content tags in the case database).

Both are listed as open items in [`07`](07_requirements_traceability.md); no result is claimed for them.
