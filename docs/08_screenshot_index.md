# 08 – Screenshot index

File names are `figNN_<description>.png`; `NN` is the order in which the screenshots were taken.

| Fig. | Folder | What it proves |
|---:|---|---|
| 01 | 01_setup_and_evidence_handling | `mkdir -p` and `tree` of the lab folder structure |
| 02 | 01_setup_and_evidence_handling | `ls -l`, `stat`, `pwd` – size 1,474,560 B and location |
| 03 | 01_setup_and_evidence_handling | `md5sum` / `sha256sum` of the image |
| 04 | 01_setup_and_evidence_handling | `chmod 444` – image read-only |
| 05 | 02_autopsy_analysis | Autopsy *New Case* wizard |
| 06 | 02_autopsy_analysis | Data source in the Autopsy tree |
| 07 | 02_autopsy_analysis | Deleted Files → File System (4) |
| 08 | 02_autopsy_analysis | Deleted `Billing Letter.doc` – extracted text |
| 09 | 02_autopsy_analysis | Deleted `confirmation.txt` – extracted text |
| 10 | 02_autopsy_analysis | Deleted `letter1.txt` – extracted text |
| 11 | 02_autopsy_analysis | Deleted `Regrets.doc` – extracted text |
| 12 | 02_autopsy_analysis | File Types → Office (3), includes `Income.xls` |
| 13 | 02_autopsy_analysis | *Extract File(s)* on `Income.xls` + extracted text |
| 14 | 04_recovered_file_examination | `Income.xls` opened in Excel (Compatibility Mode) |
| 15 | 02_autopsy_analysis | Generate Report – HTML Report selected |
| 16 | 02_autopsy_analysis | Report scope: All Results |
| 17 | 02_autopsy_analysis | Report generation complete (14:36:20) |
| 18 | 02_autopsy_analysis | HTML report summary (case, data source, version 4.23.1, warning banner) |
| 19 | 03_sleuthkit_analysis | `cd 04_sleuthkit_output` and `IMG=` variable |
| 20 | 03_sleuthkit_analysis | `img_stat` |
| 21 | 03_sleuthkit_analysis | `fsstat` (FAT12) |
| 22 | 03_sleuthkit_analysis | `fls` root listing |
| 23 | 03_sleuthkit_analysis | `fls -r -d`, `fls -r -p`, `fls -r -d -p` |
| 24 | 03_sleuthkit_analysis | `fls … \| grep -i income` → inode 13 |
| 25 | 03_sleuthkit_analysis | `istat` + first successful `icat` (13,824 B, OLE2) |
| 26 | 05_errors_and_corrections | `icat` with literal `ADDR` → error, file 0 B |
| 27 | 03_sleuthkit_analysis | `tsk_recover -e` – 6 files recovered |
| 28 | 05_errors_and_corrections | Hash comparison with errors / empty-file hashes |
