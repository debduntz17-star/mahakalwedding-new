set -e
S=mahakalweddingstudiowebiste.site
curl -fsSL "https://$S/" -o live.html
curl -fsSL "https://$S/logo.svg" -o logo.svg
awk '/<!-- Google tag/{k=1} /<\/head>/{k=0} !k' live.html | sed "s#$S#__DOMAIN__#g" > index.html
echo "f14c86f135d9431ea306b704f63b89388c469e2dbdc64c637c713a0be0c09397  index.html" | sha256sum -c
echo "e321b145995ad22f2a2792455aa96740ef9878a2ad4a29e8292a697118518f28  logo.svg" | sha256sum -c
D=${VERCEL_PROJECT_PRODUCTION_URL}
sed -i "s#__DOMAIN__#$D#g" index.html
test $(grep -c __ index.html) -eq 0
grep -q "https://$D/" index.html
! grep -q googletag index.html
printf 'User-agent: *\nAllow: /\n' > robots.txt
if [ -f "tag-$D.sh" ]; then sh "tag-$D.sh"; else echo "no tag for $D"; fi
rm -f live.html build.sh tag-*.sh
echo BUILD-OK $D
