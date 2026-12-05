#!/usr/bin/env bash
# =============================================================================
# ICDFA Lab 01 - Ch01InChap01.dd : repeatable command sequence
# -----------------------------------------------------------------------------
# This script re-runs the Sleuth Kit part of the analysis exactly as it was
# performed in the original session (see docs/03_sleuthkit_analysis.md).
# It NEVER writes to the evidence image; all output goes to ./work_output.
#
# Usage:  ./scripts/reproduce_analysis.sh /path/to/Ch01InChap01.dd
# Requires: sleuthkit (img_stat, mmls, fsstat, fls, istat, icat, tsk_recover),
#           coreutils (md5sum, sha256sum), file, xxd
# =============================================================================
set -euo pipefail            # abort on any error and on UNSET variables
                             # (an unset ADDR is what truncated INCOME_icat.xls
                             #  in the original session - see docs/05)

IMG="${1:?usage: $0 /path/to/Ch01InChap01.dd}"
OUT="./work_output"
mkdir -p "$OUT"/{sleuthkit,recovered/icat,recovered/tsk_recover,hashes}

echo "[1] Evidence identification and hashing (before any analysis)"
ls -l "$IMG"
md5sum    "$IMG" | tee "$OUT/hashes/image_md5.txt"
sha256sum "$IMG" | tee "$OUT/hashes/image_sha256.txt"
# Expected values are stored in hashes/image_md5_initial.txt and
# hashes/image_sha256_initial.txt of this repository.

echo "[2] Image and file system information"
img_stat "$IMG" | tee "$OUT/sleuthkit/img_stat.txt"
mmls     "$IMG" 2>&1 | tee "$OUT/sleuthkit/mmls.txt" || true   # may report no partition table
fsstat   "$IMG" | tee "$OUT/sleuthkit/fsstat.txt"

echo "[3] File listings (deleted entries are marked with '*')"
fls       "$IMG" | tee "$OUT/sleuthkit/fls_root.txt"
fls -r -d "$IMG" | tee "$OUT/sleuthkit/fls_deleted_recursive.txt"
fls -r -p "$IMG" | tee "$OUT/sleuthkit/fls_full_paths.txt"
fls -r -d -p "$IMG" | tee "$OUT/sleuthkit/fls_deleted_paths.txt"

echo "[4] Locate INCOME.XLS and read its metadata address (inode)"
fls -r -p "$IMG" | grep -i income | tee "$OUT/sleuthkit/income_entry.txt"
# Extract the number between the type field and the colon, e.g. "r/r 13: Income.xls" -> 13
ADDR="$(grep -i income "$OUT/sleuthkit/income_entry.txt" | sed -E 's/^[a-z\/-]+ +\*? *([0-9]+).*/\1/')"
: "${ADDR:?could not determine the metadata address of INCOME.XLS}"
echo "Metadata address = $ADDR"

echo "[5] Metadata and data units"
istat "$IMG" "$ADDR" | tee "$OUT/sleuthkit/istat_income.txt"

echo "[6] Recovery with icat (written to a temp file first, then moved,"
echo "    so a failed run can never leave an empty file behind)"
icat "$IMG" "$ADDR" > "$OUT/recovered/icat/INCOME_icat.xls.tmp"
mv "$OUT/recovered/icat/INCOME_icat.xls.tmp" "$OUT/recovered/icat/INCOME_icat.xls"
ls -l "$OUT/recovered/icat/INCOME_icat.xls"
file  "$OUT/recovered/icat/INCOME_icat.xls"
xxd   "$OUT/recovered/icat/INCOME_icat.xls" | head -n 2   # OLE2 signature: d0cf 11e0 a1b1 1ae1

echo "[7] Recovery of the four deleted files with icat (inodes from step 3)"
icat "$IMG" 8  > "$OUT/recovered/icat/Billing_Letter.doc"
icat "$IMG" 11 > "$OUT/recovered/icat/confirmation.txt"
icat "$IMG" 15 > "$OUT/recovered/icat/letter1.txt"
icat "$IMG" 17 > "$OUT/recovered/icat/Regrets.doc"

echo "[8] Bulk recovery with tsk_recover (-e = allocated + deleted files)"
tsk_recover -e "$IMG" "$OUT/recovered/tsk_recover/"
find "$OUT/recovered/tsk_recover/" -type f -ls

echo "[9] Hash comparison of recovered copies"
( cd "$OUT/recovered"
  md5sum    icat/* tsk_recover/* | tee ../hashes/recovered_md5.txt
  sha256sum icat/* tsk_recover/* | tee ../hashes/recovered_sha256.txt )

echo "[10] Final integrity check of the evidence image"
md5sum    "$IMG"
sha256sum "$IMG"
echo "Both values must be identical to those of step [1]."
