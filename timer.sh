#!/bin/bash
# Kitchen Timer CLI - Simple cooking timer for terminal

if [ "$1" == "--help" ] || [ -z "$1" ]; then
  echo "Kitchen Timer CLI"
  echo "Usage: timer.sh <minutes> [label]"
  echo "Example: timer.sh 12 pasta"
  exit 0
fi

MINUTES=$1
LABEL=${2:-"Timer"}
SECONDS=$((MINUTES * 60))

echo "⏱️  $LABEL: $MINUTES minutes"
sleep $SECONDS
echo "🔔 $LABEL finished!"
