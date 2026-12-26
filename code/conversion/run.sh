#!/usr/bin/env bash
# Re-run the BIDS conversion of osf_tyzag from the OSF release archive (converter commit 4efc8a880f).
# usage: bash code/conversion/run.sh <folder holding the downloaded OSF zip> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at that folder instead of the path placeholder
# (/path/to/local). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
SRC=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id osf_tyzag --source "$SRC" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/osf_tyzag.json" --commit 4efc8a880f
