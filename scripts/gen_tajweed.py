#!/usr/bin/env python3
"""يولّد ملف seed لأحكام التجويد في رواية حفص من ملف JSON في data/tajweed/ ونص حفص الموسوم بالتجويد في مرقوم.
  scripts/gen_tajweed.py <قاعدة البيانات> <مجلد مرقوم> data/tajweed/060_hafs.json

كل حكم قاعدة في usul_rules تحت باب «التجويد» وفروعه، ونصها في "rule"، ومصدر مواضعها مجموعة البيانات (QUL)،
وتُنسب إلى رواية حفص (usul_rule_persons). ومواضعها كلمات (span من كلمة واحدة) في rule_occurrences:
كل كلمة فيها حرف موسوم بوسم الحكم <rule class=...> في نص حفص الموسوم. والكلمة قد تجمع أحكامًا.
لا أوجه للتجويد هنا (ليس خلافًا بين القراء)، فلا يُدخل في wujuh شيء. وكل السجلات «مسودة» حتى تُراجع."""
import csv, io, json, re, subprocess, sys, pathlib
from collections import defaultdict

root = pathlib.Path(__file__).resolve().parent.parent
db, marqum, spec_path = sys.argv[1:4]
spec = json.loads(pathlib.Path(spec_path).read_text(encoding='utf-8'))
q = lambda s: 'NULL' if s is None else "'" + str(s).replace("'", "''") + "'"
TAGGED = pathlib.Path(marqum) / 'data/mushaf-data/qul/text-word/qpc-hafs-tajweed-wbw.json'

out = subprocess.run(['psql', db, '-X', '-q', '-c', "COPY (SELECT key FROM maknaz.word_keys) TO STDOUT WITH CSV"],
                     check=True, capture_output=True, text=True).stdout
known = {r[0] for r in csv.reader(io.StringIO(out))}
tagged = json.loads(TAGGED.read_text(encoding='utf-8'))
occ = defaultdict(list)
for k, x in tagged.items():
    if k not in known: continue                      # أرقام الآي في نص QUL كلمات، وليست في word_keys
    for c in sorted(set(re.findall(r'class=([a-z_]+)', x['text']))): occ[c].append(k)
classes = {r['cls'] for r in spec['rules']}
missing = set(occ) - classes
if missing: sys.exit(f'وسوم بلا قاعدة في {spec_path}: {missing}')
skey = lambda k: tuple(map(int, k.split(':')))

d = spec['dataset']
L = [f"-- مولَّد بـ scripts/gen_tajweed.py من {spec_path} — لا يُحرَّر يدويًا", f"-- {spec['title']}",
     "-- كل السجلات «مسودة» حتى تُراجع.", "SET search_path = maknaz, quran, public;", "",
     f"INSERT INTO sources (title, short_title, author, kind, url, notes) SELECT {q(d['title'])}, {q(d['short'])}, {q(d['author'])}, "
     f"{q(d['kind'])}, {q(d['url'])}, {q(d['notes'])} WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = {q(d['short'])});"]
for b in spec['abwab']:
    parent = f"(SELECT id FROM abwab WHERE name = {q(b['parent'])})" if b.get('parent') else 'NULL'
    L.append(f"INSERT INTO abwab (name, parent_id, sort_order) VALUES ({q(b['name'])}, {parent}, {b['sort']}) ON CONFLICT (name) DO NOTHING;")
L.append("")
src = f"(SELECT id FROM sources WHERE short_title = {q(d['short'])})"
qari, rawi = spec['riwaya']
total = 0
for r in spec['rules']:
    keys = sorted(occ.get(r['cls'], []), key=skey)
    total += len(keys)
    cond = {'tajweed': r['cls'], 'color': r['color']}
    rid = f"(SELECT id FROM usul_rules WHERE title = {q(r['title'])})"
    L.append(f"-- {r['title']}: {len(keys)} كلمة")
    L.append(f"INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id) VALUES ((SELECT id FROM abwab WHERE name = {q(r['bab'])}), "
             f"{q(r['title'])}, {q(r['rule'])}, {q(json.dumps(cond, ensure_ascii=False))}, {src});")
    L.append(f"INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id) VALUES ({rid}, person({q(rawi)}), riwaya({q(qari)}, {q(rawi)}));")
    L.append(f"WITH k AS (SELECT wk.surah_no, wk.slot FROM unnest({q('{' + ','.join(keys) + '}')}::text[]) u(key) JOIN word_keys wk USING (key)),\n"
             f"     s AS (INSERT INTO spans (surah_no, from_slot, to_slot) SELECT surah_no, slot, slot FROM k ON CONFLICT DO NOTHING)\n"
             f"SELECT 1;")
    L.append(f"INSERT INTO rule_occurrences (rule_id, span_id) SELECT {rid}, sp.id FROM unnest({q('{' + ','.join(keys) + '}')}::text[]) u(key) "
             f"JOIN word_keys wk USING (key) JOIN spans sp ON sp.surah_no = wk.surah_no AND sp.from_slot = wk.slot AND sp.to_slot = wk.slot;")
    L.append("")
(root / spec['out']).write_text('\n'.join(L) + '\n', encoding='utf-8')
for r in spec['rules']: print(f"{r['title']}: {len(occ.get(r['cls'], []))}")
print(f"{total} موضعًا → {spec['out']}")
