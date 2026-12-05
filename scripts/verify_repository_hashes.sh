#!/usr/bin/env bash
# Verifies the recovered files stored in this repository against hashes/recovered_files_verified.txt
# and (optionally) an evidence image against the hashes recorded at acquisition.
# Usage: ./scripts/verify_repository_hashes.sh [/path/to/Ch01InChap01.dd]
set -euo pipefail
cd "$(dirname "$0")/.."
echo "== Recovered files =="
sha256sum -c <(grep -E '^[0-9a-f]{64}  ' hashes/recovered_files_verified.txt)
if [ $# -ge 1 ]; then
  echo "== Evidence image =="
  exp_md5=$(cut -d' ' -f1 hashes/image_md5_initial.txt)
  exp_sha=$(cut -d' ' -f1 hashes/image_sha256_initial.txt)
  [ "$(md5sum "$1" | cut -d' ' -f1)" = "$exp_md5" ] && echo "MD5    OK" || { echo "MD5 MISMATCH"; exit 1; }
  [ "$(sha256sum "$1" | cut -d' ' -f1)" = "$exp_sha" ] && echo "SHA256 OK" || { echo "SHA256 MISMATCH"; exit 1; }
fi
