#!/usr/bin/env bash
set -euo pipefail
historical_test_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
python3 -B "$historical_test_dir/test_historical_gemini_database_test.py"
