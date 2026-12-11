#!/usr/bin/env bash
set -euo pipefail

cd /opt/calishot
export CALISHOT_DATA_DIR=/opt/calishot/data/

# Prevent overlapping runs using flock
exec /usr/bin/flock -n /tmp/calishot_scraper.lock \
  /opt/calishot/venv/bin/python /opt/calishot/calishot.py >> /opt/calishot/cron_scraper.log 2>&1
