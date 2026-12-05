# hashes/

| File | Meaning |
|---|---|
| `image_md5_initial.txt`, `image_sha256_initial.txt` | Hashes of the evidence image taken **before** analysis |
| `recovered_files_verified.txt` | SHA-256 + MD5 of every file in `recovered/`, computed at packaging time (use with `scripts/verify_repository_hashes.sh`) |
| `independent_check_income_xls.txt` | Expected hash of `INCOME.XLS` derived directly from sectors 285–311 |
| `recovered_*_AS_PRODUCED_flawed.txt` | Original session output – shows the empty-file hashes (see docs/06, E5) |
