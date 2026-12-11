#!/usr/bin/env bash
# Verificacao leve de consistencia do site (sem build step).
set -u
cd "$(dirname "$0")/.." || exit 1
fail=0

echo "== Links internos quebrados =="
python3 - <<'PY'
import re, glob, os, sys
bad=[]
for f in glob.glob("*.html"):
    s=open(f,encoding='utf-8').read()
    for href in re.findall(r'href="([^"]+)"', s):
        if href.startswith(('http','mailto:','tel:','#','javascript:')): continue
        path=href.split('#')[0]
        if path and not os.path.exists(path): bad.append((f,href))
print("  quebrados:", bad if bad else "nenhum")
sys.exit(1 if bad else 0)
PY
[ $? -ne 0 ] && fail=1

echo "== aria-current por pagina =="
for f in *.html; do
  [ "$f" = "404.html" ] && continue
  [ "$f" = "links.html" ] && continue
  c=$(grep -c 'aria-current="page"' "$f")
  [ "$c" -ne 1 ] && { echo "  $f: aria-current=$c (esperado 1)"; fail=1; }
done
[ $fail -eq 0 ] && echo "  ok"

echo "== og:image por pagina =="
for f in *.html; do
  [ "$f" = "404.html" ] && continue
  c=$(grep -c 'og:image' "$f")
  [ "$c" -lt 1 ] && { echo "  $f: sem og:image"; fail=1; }
done
[ $fail -eq 0 ] && echo "  ok"

echo "== imgs sem alt =="
python3 - <<'PY'
import re, glob, sys
bad=[]
for f in glob.glob("*.html"):
    s=open(f,encoding='utf-8').read()
    for m in re.finditer(r'<img[^>]*>', s):
        if 'alt=' not in m.group(0): bad.append((f, m.group(0)[:60]))
print("  sem alt:", bad if bad else "nenhum")
sys.exit(1 if bad else 0)
PY
[ $? -ne 0 ] && fail=1

echo "== HTML balanceado =="
python3 - <<'PY'
from html.parser import HTMLParser
import glob, sys
class P(HTMLParser):
    def __init__(self): super().__init__(); self.stack=[]; self.void={'img','br','hr','meta','link','input','source','area','base','col','embed','param','track','wbr'}
    def handle_starttag(self,t,a):
        if t not in self.void: self.stack.append(t)
    def handle_endtag(self,t):
        if t in self.void: return
        if self.stack and self.stack[-1]==t: self.stack.pop()
        elif t in self.stack:
            while self.stack and self.stack[-1]!=t: self.stack.pop()
            if self.stack: self.stack.pop()
ok=True
for f in sorted(glob.glob("*.html")):
    p=P(); p.feed(open(f,encoding='utf-8').read())
    if p.stack: ok=False; print("  desbalanceado:", f, p.stack)
print("  ok" if ok else "  falhas")
sys.exit(0 if ok else 1)
PY
[ $? -ne 0 ] && fail=1

echo "== Página de links (links.html) =="
python3 - <<'PY'
import re, sys
s=open('links.html',encoding='utf-8').read()
bad=[]
first=re.search(r'href="(https://wa\.me/5517996195302)"', s)
if not first: bad.append('CTA principal WhatsApp institucional ausente')
for needle,label in [
  ('chat.whatsapp.com/LKjOLvdJG2nCbeMpgcqyQp','grupo WhatsApp'),
  ('whatsapp.com/channel/0029VaDcpgg9sBI4RrOepp1C','canal WhatsApp'),
  ('Vida devocional diária','seção devocionais'),
  ('terreno@comunidadevitral.com.br','PIX Campanha Terrenos'),
  ('Torre de Oração','card Torre de Oração'),
]:
    if needle not in s: bad.append(f'ausente: {label}')
# Torre de Oração é só texto: nenhum link dentro do seu card informativo
card=re.search(r'Torre de Oração.*?<div class="info-card">(.*?)</div>', s, re.S)
if card and '<a ' in card.group(1): bad.append('Torre de Oração não deve ter links')
# Sem formulários de eventos nem Facebook na v1
for needle,label in [('forms.gle','formulário de evento'),('docs.google.com/forms','formulário Google'),('eklesiaonline','Eklesia'),('facebook.com','Facebook')]:
    if needle in s: bad.append(f'não deve conter: {label}')
# Nenhuma outra página pode linkar para links.html (acesso isolado por URL/QR Code)
import glob
for f in glob.glob('*.html'):
    if f=='links.html': continue
    if 'links.html' in open(f,encoding='utf-8').read(): bad.append(f'{f} linka para links.html (deve ser isolado)')
print('  ', bad if bad else 'ok')
sys.exit(1 if bad else 0)
PY
[ $? -ne 0 ] && fail=1

echo "== SEO: metadados por pagina =="
python3 - <<'PY'
import re, glob, json, sys
import xml.etree.ElementTree as ET
bad=[]
BASE="https://comunidadevitral.github.io/comunidade-vitral-site/"
PAGES=[f for f in sorted(glob.glob("*.html")) if f not in ("404.html",)]
for f in PAGES:
    s=open(f,encoding='utf-8').read()
    head=s.split("</head>")[0] if "</head>" in s else s
    def meta(pat):
        m=re.search(pat,head,re.I|re.S)
        return m.group(1).strip() if m else None
    title=(re.search(r"<title>(.*?)</title>",head,re.I|re.S) or [None,""])[1].strip()
    if not title: bad.append(f"{f}: title ausente")
    if not meta(r'<meta[^>]+name=["\']description["\'][^>]+content=["\']([^"\']*)') and not meta(r'<meta[^>]+content=["\']([^"\']*)["\'][^>]+name=["\']description'): bad.append(f"{f}: meta description ausente")
    for tag in ("og:title","og:description","og:image","og:type","og:url"):
        v2=meta(rf'property=["\']{tag}["\'][^>]+content=["\']([^"\']*)')
        if not v2: bad.append(f"{f}: {tag} ausente")
        elif tag in ("og:image",) and not v2.startswith(BASE): bad.append(f"{f}: {tag} nao e URL absoluta da base")
    for tag in ("twitter:card","twitter:title","twitter:description","twitter:image"):
        v2=meta(rf'name=["\']{tag}["\'][^>]+content=["\']([^"\']*)')
        if not v2: bad.append(f"{f}: {tag} ausente")
    if 'lang="pt-BR"' not in s: bad.append(f"{f}: lang != pt-BR")
    for i,blk in enumerate(re.findall(r'<script[^>]+type=["\']application/ld\+json["\'][^>]*>(.*?)</script>', s, re.S)):
        try: json.loads(blk.strip())
        except Exception: bad.append(f"{f}: JSON-LD #{i+1} invalido")
    for m in re.finditer(r'<img[^>]*>', s):
        if 'width=' not in m.group(0) or 'height=' not in m.group(0): bad.append(f"{f}: img sem width/height: {m.group(0)[:60]}")
        if 'loading=' not in m.group(0): bad.append(f"{f}: img sem loading: {m.group(0)[:60]}")
# 404: OG/Twitter obrigatorios, canonical proibido, noindex obrigatório
s=open('404.html',encoding='utf-8').read(); head=s.split("</head>")[0]
for tag in ("og:title","og:description","og:image","og:type","og:url"):
    if not re.search(rf'property=["\']{tag}["\']',head,re.I): bad.append(f"404.html: {tag} ausente")
for tag in ("twitter:card","twitter:title","twitter:description","twitter:image"):
    if not re.search(rf'name=["\']{tag}["\']',head,re.I): bad.append(f"404.html: {tag} ausente")
if 'rel="canonical"' in head: bad.append("404.html: canonical nao deve existir")
if 'noindex' not in head: bad.append("404.html: noindex ausente")
# sitemap
try:
    root=ET.parse('sitemap.xml').getroot(); ns={'sm':'http://www.sitemaps.org/schemas/sitemap/0.9'}
    locs=[]
    for u in root.findall('sm:url',ns):
        loc=u.find('sm:loc',ns); locs.append(loc.text if loc is not None else '')
        for el in ('lastmod','changefreq','priority'):
            if u.find(f'sm:{el}',ns) is None or not (u.find(f'sm:{el}',ns).text): bad.append(f"sitemap: {locs[-1]} sem {el}")
    for extra in ('404.html','links.html'):
        if any(extra in l for l in locs): bad.append(f"sitemap: {extra} nao deve estar no sitemap")
    expected={BASE+ ('' if f=='index.html' else f) for f in PAGES if f!='links.html'}
    missing=expected-set(locs)
    if missing: bad.append(f"sitemap: URLs ausentes: {sorted(missing)}")
except Exception as e:
    bad.append(f"sitemap invalido: {e}")
print("  ", bad if bad else "ok")
sys.exit(1 if bad else 0)
PY
[ $? -ne 0 ] && fail=1

echo "== Resumo =="
if [ $fail -eq 0 ]; then echo "  TODAS AS VERIFICACOES PASSARAM"; else echo "  HA APONTAMENTOS"; fi
exit $fail