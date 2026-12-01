# Builds docs/privacy/index.html and docs/terms/index.html from legal_content.py
import html, json, os, sys
sys.path.insert(0, os.path.dirname(__file__))
from legal_content import PRIVACY, TERMS, UPDATED, DELETE

ROOT = os.path.join(os.path.dirname(__file__), '..', 'docs')
LANGS = [('he','עברית','rtl'),('en','English','ltr'),('ar','العربية','rtl'),('fr','Français','ltr'),('ru','Русский','ltr')]

def page(data, other_href, other_titles):
    blocks = {}
    for code, _, d in LANGS:
        doc = data[code]
        secs = ''.join(
            f'<section><h2>{html.escape(h)}</h2>' + ''.join(f'<p>{html.escape(line)}</p>' for line in body.split('\n')) + '</section>'
            for h, body in doc['sections'])
        blocks[code] = {'dir': d, 'title': doc['title'], 'html':
            f'<h1>{html.escape(doc["title"])}</h1><p class="upd">{html.escape(doc["updated"])}: {UPDATED[code]}</p>{secs}'
            f'<p class="other"><a href="{other_href}">{html.escape(other_titles[code])}</a></p>'}
    nav = ''.join(f'<button data-l="{c}">{n}</button>' for c, n, _ in LANGS)
    return f'''<!DOCTYPE html>
<html lang="he" dir="rtl"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Kulampo</title>
<style>
 :root {{ color-scheme: light dark; --p:#7B2FF7; }}
 body {{ margin:0; font-family: system-ui, "Segoe UI", Arial, sans-serif; line-height:1.65; }}
 header {{ background:linear-gradient(135deg,#4A0FB0,#7B2FF7 55%,#FF3D8B); color:#fff; padding:16px 20px; }}
 header a {{ color:#fff; font-weight:700; font-size:1.3rem; text-decoration:none; }}
 nav {{ display:flex; gap:6px; flex-wrap:wrap; margin-top:10px; }}
 nav button {{ min-height:44px; min-width:48px; padding:0 12px; border-radius:10px; border:2px solid #fff; background:transparent; color:#fff; cursor:pointer; font-size:1rem; }}
 nav button[aria-pressed="true"] {{ background:#fff; color:#4A0FB0; font-weight:700; }}
 main {{ max-width:760px; margin:0 auto; padding:20px; }}
 h1 {{ margin-top:4px; }} h2 {{ color:var(--p); margin-bottom:4px; font-size:1.15rem; }}
 section p {{ margin:4px 0; }} .upd {{ opacity:.75; }}
 a:focus-visible, button:focus-visible {{ outline:3px solid #FFC93C; outline-offset:2px; }}
</style></head>
<body><header><a href="/">Kulampo.</a><nav aria-label="Language">{nav}</nav></header>
<main id="doc" tabindex="-1"></main>
<script>
const D = {json.dumps(blocks, ensure_ascii=False)};
function setLang(l){{ const x = D[l] || D.en; document.documentElement.lang = l; document.documentElement.dir = x.dir;
  document.title = 'Kulampo – ' + x.title; doc.innerHTML = x.html;
  document.querySelectorAll('nav button').forEach(b => b.setAttribute('aria-pressed', b.dataset.l === l));
  try {{ localStorage.setItem('lang', l); }} catch(e) {{}} }}
document.querySelectorAll('nav button').forEach(b => b.onclick = () => setLang(b.dataset.l));
const q = new URLSearchParams(location.search).get('lang'); let s = null; try {{ s = localStorage.getItem('lang'); }} catch(e) {{}}
setLang(q || s || (navigator.language || 'he').slice(0, 2));
</script></body></html>'''

titles = lambda d: {c: d[c]['title'] for c, _, _ in LANGS}
for name, data, other, odata in [('privacy', PRIVACY, '/terms/', TERMS), ('terms', TERMS, '/privacy/', PRIVACY), ('delete-account', DELETE, '/privacy/', PRIVACY)]:
    os.makedirs(os.path.join(ROOT, name), exist_ok=True)
    with open(os.path.join(ROOT, name, 'index.html'), 'w', encoding='utf-8') as f:
        f.write(page(data, other, titles(odata)))
print('ok')
