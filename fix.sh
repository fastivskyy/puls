#!/bin/bash
# Diagnostyka knopok TheBitok Tech Bot (zapuskaty na tb-website)
cd /var/www/thebitok.com || exit 1
T=$(grep -m1 -oE "[0-9]{6,12}:[A-Za-z0-9_-]{30,}" .env)
if [ -z "$T" ]; then
  echo "TOKEN ne znaydeno v .env. Nazvy zminnykh:"
  grep -oE "^[A-Za-z_]+" .env
  exit 1
fi
echo "=== getWebhookInfo (token prykhovano) ==="
curl -s "https://api.telegram.org/bot$T/getWebhookInfo" | sed "s#$T#TOKEN#g"
echo
echo "=== ostanni pomylky bota ==="
tail -n 15 logs/bot-error.log 2>/dev/null
echo
echo "=== node procesy ==="
ps aux | grep -i node | grep -v grep
