#!/usr/bin/env bash
# Stop tracking files the fleet publish policy keeps PRIVATE, without deleting
# them from disk. Run ONCE before your first publish push. Does not push.
set -euo pipefail
cd "$(dirname "$0")/../.."
git rm -r --cached --ignore-unmatch \
  models hands_generator data training \
  scripts/train_stacked_v2.sh scripts/miner/train_profile.env \
  scripts/miner/auto_retrain.sh scripts/miner/validate_candidate.py \
  scripts/miner/publish_model.sh scripts/miner/install_retrain_cron.sh \
  poker44_ml/features.py poker44_ml/stacked.py poker44_ml/calibration.py \
  poker44_ml/sequence_model.py poker44_ml/chunk_score_metrics.py \
  poker44_ml/model_profile.py \
  README.md docs tests scratch_out.txt >/dev/null 2>&1 || true
git rm --cached --ignore-unmatch '*.joblib' '*.md' >/dev/null 2>&1 || true
echo "Untracked private files (kept on disk). Review 'git status' before committing."
