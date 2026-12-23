set -e
D=${VERCEL_PROJECT_PRODUCTION_URL}
sed -i "s#__DOMAIN__#$D#g" index.html robots.txt
test $(grep -c __DOMAIN__ index.html) -eq 0
if grep -qi 'wazap\|10% off\|24x7' index.html; then echo BAD; exit 1; fi
grep -q 'https://w.app/newbook' index.html
grep -q 'Get discount on first order' index.html
D=$D sh tag.sh
rm -f b.sh
echo BUILD-OK $D
