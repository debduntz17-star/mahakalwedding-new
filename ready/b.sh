set -e
gunzip -f index.html.gz
D=${VERCEL_PROJECT_PRODUCTION_URL}
sed -i "s#__DOMAIN__#$D#g" index.html
test $(grep -c __DOMAIN__ index.html) -eq 0
if grep -q 'wazap\|10% OFF\|10% off' index.html; then echo BAD; exit 1; fi
grep -q 'https://w.app/newbook' index.html
sed -i 's#<b>24x7 customer support</b><span>Message us any time on WhatsApp</span>#<b>Constant availability</b><span>Always-on support</span>#g; s#<b>24x7 support</b><span>Reach us anytime on WhatsApp</span>#<b>Constant availability</b><span>Always-on support</span>#g' index.html
if grep -qi '24x7' index.html; then echo 24x7-LEFT; exit 1; fi
test $(grep -c 'Constant availability' index.html) -ge 1
D=$D sh tag.sh
rm -f b.sh
echo BUILD-OK $D
