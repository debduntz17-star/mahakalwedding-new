set -e
sed -i 's#https://wazap.lt/w/qp9pev#https://w.app/newbook#g; s#https://tapwachat.com/r/ss?s=mahakalweddingg.online#https://w.app/newbook#g; s#https://tapwachat.com/r/ss#https://w.app/newbook#g' index.html
test $(grep -c "wazap.lt\|tapwachat.com" index.html) -eq 0; test $(grep -c "w.app/newbook" index.html) -ge 5
test $(grep -c '</head>' index.html) -eq 1
if grep -q 'googletagmanager' index.html; then echo 'tag already present'; exit 1; fi
cat > /tmp/tag.html <<'TAG'
<!-- Google tag - locked to mahakalweddingg.online -->
<script>
(function () {
  var h = location.hostname;
  if (h !== 'mahakalweddingg.online' && h !== 'www.mahakalweddingg.online') return;
  var s = document.createElement('script'); s.async = true;
  s.src = 'https://www.googletagmanager.com/gtm.js?id=GTM-TPS4C93V';
  document.head.appendChild(s);
  window.dataLayer = window.dataLayer || [];
  window.gtag = function () { dataLayer.push(arguments); };
  gtag('js', new Date());
  document.addEventListener('click', function (e) {
    var a = e.target && e.target.closest ? e.target.closest('a[href^="https://w.app/newbook"]') : null;
    if (!a) return;
    gtag('event', 'conversion', {'send_to': 'AW-18614486681/xwR-CPrdoMwdEJmNiqxF', 'value': 1.0, 'currency': 'INR', 'transport_type': 'beacon'});
  });
})();
</script>
TAG
awk 'FNR==NR{t=t $0 "\n"; next} /<\/head>/{printf "%s", t} {print}' /tmp/tag.html index.html > /tmp/out.html
mv /tmp/out.html index.html
grep -q "AW-18614486681/xwR-CPrdoMwdEJmNiqxF" index.html
grep -q "GTM-TPS4C93V" index.html
rm -f tag.sh
echo TAG-OK
