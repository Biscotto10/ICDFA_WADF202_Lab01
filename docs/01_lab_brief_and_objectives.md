# 01 – Lab brief and objectives

## Scenario
The analyst acts as a junior digital forensic analyst in the **ICDFA laboratory**. A requesting officer
supplied the forensic disk image `Ch01InChap01.dd` and asked for:

1. identification of **deleted files**;
2. recovery of relevant **office documents**;
3. **keyword searches**;
4. preservation of every analysis step;
5. **integrity verification** of evidence;
6. a **repeatable technical report**.

The original image must never be modified.

## Learning objectives
Preserve and hash a forensic image; analyse it with Autopsy; examine it with The Sleuth Kit command-line
tools; identify and recover deleted files; analyse metadata and data units; perform keyword searches;
verify recovered evidence with cryptographic hashes; write a professional report.

## Work packages
| Part | Content |
|---|---|
| Preparation | Dedicated folder structure, evidence record (source, size, location, MD5, SHA-256), chain-of-custody worksheet |
| **A – Autopsy** | Case creation, data source, deleted files, recovery, keyword search, tagging, HTML report |
| **B – Sleuth Kit** | `img_stat`, `mmls`, `fsstat`, `fls`; locate `INCOME.XLS`; `istat`; `icat`; `blkcat`; `tsk_recover`; hash comparison |
| Deliverables | One PDF report + one ZIP with recovered files, reports and screenshots (no `.dd` image) |

## Deliverable required by the brief
Sixteen evidence items – each is mapped to its file/figure in
[`07_requirements_traceability.md`](07_requirements_traceability.md).
