#!/usr/bin/env bash
set -uo pipefail

# Manual push to ntfy.sh so a message reaches a phone. Not wired to any hook;
# Claude runs it when asked: ntfy-push.sh "<title>" "<body>".
# Topic name lives outside the repo (~/.claude/ntfy-topic) since ntfy.sh
# topics have no auth -- anyone who knows the name can read it.

TITLE="${1:-Claude}"
BODY="${2:-Claude has something for you}"

TOPIC_FILE="$HOME/.claude/ntfy-topic"
[[ -r "$TOPIC_FILE" ]] || { echo "no topic file at $TOPIC_FILE" >&2; exit 1; }
TOPIC=$(cat "$TOPIC_FILE")
[[ -n "$TOPIC" ]] || { echo "topic file is empty" >&2; exit 1; }

curl -s -m 10 \
  -H "Title: $TITLE" \
  -H "Priority: default" \
  -d "$BODY" \
  "https://ntfy.sh/$TOPIC" >/dev/null
