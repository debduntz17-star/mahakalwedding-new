set -e
test $(grep -c '</head>' index.html) -eq 1
if grep -q 'googletagmanager' index.html; then echo 'tag already present'; exit 1; fi
cat > /tmp/tag.html <<'TAG'
<!-- Google tag - locked to mahakalstuido.store -->
<script>
(function () {
  var h = location.hostname;
  if (h !== 'mahakalstuido.store' && h !== 'www.mahakalstuido.store') return;
  var s = document.createElement('script'); s.async = true;
  s.src = 'https://www.googletagmanager.com/gtm.js?id=GTM-PLVC9VWQ';
  document.head.appendChild(s);
  window.dataLayer = window.dataLayer || [];
  window.gtag = function () { dataLayer.push(arguments); };
  gtag('js', new Date());
  document.addEventListener('click', function (e) {
    var a = e.target && e.target.closest ? e.target.closest('a[href^="https://w.app/newbook"]') : null;
    if (!a) return;
    gtag('event', 'conversion', {'send_to': 'AW-18652265879/NmpBCPma4NMdEJf7i75F', 'value': 1.0, 'currency': 'INR', 'transport_type': 'beacon'});
  });
})();
</script>
TAG
awk 'FNR==NR{t=t $0 "\n"; next} /<\/head>/{printf "%s", t} {print}' /tmp/tag.html index.html > /tmp/out.html
mv /tmp/out.html index.html
grep -q "AW-18652265879/NmpBCPma4NMdEJf7i75F" index.html
grep -q "GTM-PLVC9VWQ" index.html
rm -f tag.sh
echo TAG-OK
