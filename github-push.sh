#!/bin/bash
# Second device-flow approval: the first connect granted read-only access,
# so re-authorize with repo scope, then push the site code to the repo Anil created.
set -u
OUT=~/workspace/edge-to-go-site/.github-push
rm -rf "$OUT"; mkdir -p "$OUT"
RESP=$(curl -s -X POST https://github.com/login/device/code -H "Accept: application/json" -d "client_id=Iv1.b507a08c87ecfe98&scope=repo")
DEVICE_CODE=$(echo "$RESP" | python3 -c "import sys,json;print(json.load(sys.stdin)['device_code'])" 2>/dev/null)
USER_CODE=$(echo "$RESP" | python3 -c "import sys,json;print(json.load(sys.stdin)['user_code'])" 2>/dev/null)
INTERVAL=$(echo "$RESP" | python3 -c "import sys,json;print(json.load(sys.stdin).get('interval',5))" 2>/dev/null)
if [ -z "$DEVICE_CODE" ] || [ -z "$USER_CODE" ]; then echo "device-code request failed: $RESP" > "$OUT/status.txt"; exit 1; fi
echo "$USER_CODE" > "$OUT/user_code.txt"
echo "waiting for approval" > "$OUT/status.txt"
for i in $(seq 1 110); do
  sleep "${INTERVAL:-5}"
  TOK=$(curl -s -X POST https://github.com/login/oauth/access_token -H "Accept: application/json" -d "client_id=Iv1.b507a08c87ecfe98&device_code=$DEVICE_CODE&grant_type=urn:ietf:params:oauth:grant-type:device_code")
  if echo "$TOK" | grep -q '"access_token"'; then
    ACCESS=$(echo "$TOK" | python3 -c "import sys,json;print(json.load(sys.stdin)['access_token'])")
    echo "$ACCESS" | gh auth login --hostname github.com --with-token 2>>"$OUT/status.txt"
    gh auth setup-git >>"$OUT/status.txt" 2>&1
    cd ~/workspace/edge-to-go-site || exit 1
    git push -u origin main >> "$OUT/status.txt" 2>&1 && echo "pushed" >> "$OUT/status.txt" || echo "push failed" >> "$OUT/status.txt"
    echo "done" >> "$OUT/status.txt"
    exit 0
  fi
  if echo "$TOK" | grep -q 'expired_token\|access_denied'; then echo "failed: user code expired or denied" >> "$OUT/status.txt"; exit 1; fi
done
echo "timeout waiting for approval" >> "$OUT/status.txt"
exit 1
