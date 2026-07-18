#!/bin/bash
# PoC: CDN Origin Server Misconfiguration - Default AlmaLinux Pages

echo "=== PoC: CDN Origin Server Leak ==="
echo ""

ORIGINS=(
  "http://dimg01.c-ctrip.com"
  "http://dimg02.c-ctrip.com"
  "http://dimg03.c-ctrip.com"
  "http://dimg04.c-ctrip.com"
  "http://dimg05.c-ctrip.com"
  "http://dimg06.c-ctrip.com"
  "http://dimg07.c-ctrip.com"
  "http://dimg08.c-ctrip.com"
  "http://images1.c-ctrip.com"
  "http://images2.c-ctrip.com"
  "http://images3.c-ctrip.com"
  "http://images4.c-ctrip.com"
)

echo "Testing ${#ORIGINS[@]} known CDN origin servers..."
echo ""

for origin in "${ORIGINS[@]}"; do
  result=$(curl -sk -o /dev/null -w "%{http_code}" "$origin/" 2>/dev/null)
  title=$(curl -sk "$origin/" 2>/dev/null | grep -o '<title>[^<]*</title>' | sed 's/<title>//;s/<\/title>//')
  if [ "$result" = "200" ]; then
    echo "⚠️  [$result] $origin → Title: $title"
  else
    echo "   [$result] $origin"
  fi
done

echo ""
echo "=== Confirmed Origin Servers (all serve default AlmaLinux page) ==="
echo "These bypass CloudFront/CDN and hit origin directly!"
