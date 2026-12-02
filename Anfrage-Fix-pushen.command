#!/bin/bash
LOG="$HOME/Documents/Claude/Projects/x-media/_to_delete/transfer/push-log.txt"
bash "$HOME/Documents/Claude/Projects/x-media/_to_delete/transfer/push-anfrage-fix.sh" 2>&1 | tee "$LOG"
echo; echo "Fenster kann geschlossen werden."
