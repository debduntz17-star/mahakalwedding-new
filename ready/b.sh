set -e
gunzip -f index.html.gz
D=${VERCEL_PROJECT_PRODUCTION_URL}
sed -i "s#__DOMAIN__#$D#g" index.html
test $(grep -c __DOMAIN__ index.html) -eq 0
if grep -q 'wazap\|10% OFF\|10% off' index.html; then echo BAD; exit 1; fi
grep -q 'https://w.app/newbook' index.html
D=$D sh tag.sh
rm -f b.sh
echo BUILD-OK $D
