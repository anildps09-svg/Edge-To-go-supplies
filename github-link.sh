#!/bin/bash
# One-time GitHub device-flow link for Anil's account:
# shows a user code, waits for him to approve it on github.com,
# then creates the private repo "edge-to-go-supplies" and pushes this site.
set -u
OUT=~/workspace/edge-to-go-site/.github-link
rm -rf "$OUT"; mkdir -p "$OUT"
RESP=$(curl -s -X POST https://github.com/login/device/code -H "Accept: application/json" -d "client_id=Iv1.b507a08c87ecfe98&scope=repo")
echo "$RESP" > "$OUT/device.json"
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
    cd ~/workspace/edge-to-go-site || exit 1
    gh repo create edge-to-go-supplies --private --source=. --remote=origin --push >> "$OUT/status.txt" 2>&1
    gh repo view --json url -q .url > "$OUT/repo_url.txt" 2>/dev/null
    echo "done" >> "$OUT/status.txt"
    exit 0
  fi
  if echo "$TOK" | grep -q 'expired_token\|access_denied'; then echo "failed: user code expired or denied" >> "$OUT/status.txt"; exit 1; fi
done
echo "timeout waiting for approval" >> "$OUT/status.txt"
exit 1
