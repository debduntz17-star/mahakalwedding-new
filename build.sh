set -e
D=${VERCEL_PROJECT_PRODUCTION_URL}
curl -fsSL "https://$D/?b=$(date +%s)" -o live.html
curl -fsSL "https://$D/logo.svg" -o logo.svg
awk '/^<!-- Google tag - locked to/{skip=1;next} skip&&/^<\/script>$/{skip=0;next} !skip' live.html > index.html
! grep -q googletag index.html
grep -q "https://$D/" index.html
test $(grep -c '</head>' index.html) -eq 1
printf 'User-agent: *\nAllow: /\n' > robots.txt
if [ -f "tag-$D.sh" ]; then sh "tag-$D.sh"; else echo "no tag for $D"; fi
rm -f live.html build.sh tag-*.sh
echo BUILD-OK $D
