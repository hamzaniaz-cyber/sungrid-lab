#!/usr/bin/env bash
# Run on each VM:  bash collect-evidence.sh <peer-ip>
# lab-ubuntu:   bash collect-evidence.sh 192.168.56.20
# field-server: bash collect-evidence.sh 192.168.56.10 --check-host
PEER="${1:?peer ip}"
OUT=~/evidence-$(hostname).txt
{
echo "== $(hostname) | $(date -Is) =="
echo; echo "\$ ip -br a";            ip -br a
echo; echo "\$ ip route";            ip route
echo; echo "\$ ip route show default (empty = no default route)"; ip route show default
echo; echo "\$ ping -c 3 $PEER (peer, should work)"; ping -c 3 -W 2 "$PEER"
echo; echo "\$ ping -c 3 8.8.8.8 (should fail)";     ping -c 3 -W 2 8.8.8.8
echo; echo "\$ ping -c 3 google.com (should fail)";  ping -c 3 -W 2 google.com
echo; echo "\$ curl -m 5 -sS https://example.com (should fail)"; curl -m 5 -sS https://example.com
if [ "$2" = "--check-host" ]; then
  echo; echo "\$ ping -c 3 192.168.56.1 (host, should fail)"; ping -c 3 -W 2 192.168.56.1
fi
} 2>&1 | tee "$OUT"
echo "Saved to $OUT"
