#!/usr/bin/env bash

PROJECT_DIR="$HOME/devops-project/advanced-linux-server-administration"
LOG_FILE="$PROJECT_DIR/docs/output/cron-test.log"

echo "Cron executed successfully at: $(date)" >> "$LOG_FILE"
