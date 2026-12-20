#!/bin/sh
# Holt alle Städte (city, town, village) in Deutschland aus OpenStreetMap (Overpass)
# und schreibt sie als JS-Datei nach places-data.js.  Ausführen: sh fetch_places.sh
# Hinweis: land (Bundesland-Kürzel) wird danach in app.js aus den Koordinaten ergänzt (Funktion landOf).
OUT=places-data.js
echo "window.OSM_PLACES = [" > $OUT
first=1
for BOX in "54.5,8.0,55.2,9.6" "54.2,9.4,55.2,11.2" "53.6,11.0,55.1,12.8" "53.2,12.6,54.8,14.4" "52.4,12.6,53.6,14.8" "52.0,11.2,52.9,13.0" "52.0,13.0,52.9,14.9" "51.0,11.6,52.2,13.4" "51.0,13.3,52.2,15.1" "50.2,11.0,51.2,12.6" "50.2,12.5,51.2,13.9" "49.3,11.5,50.4,13.0" "49.2,12.8,50.4,14.9" "48.4,11.5,49.6,13.2" "48.0,12.6,49.0,14.0" "48.4,9.8,49.6,11.8" "47.3,8.9,48.6,10.6" "47.5,7.4,48.9,9.2" "48.0,9.2,49.4,10.8" "49.0,9.2,50.4,10.8" "49.8,9.2,51.2,10.8" "50.6,8.0,52.0,9.6" "50.0,6.9,51.4,8.4" "51.0,6.0,52.2,7.6" "51.8,6.0,53.2,7.6" "52.6,7.0,54.0,8.6" "50.0,8.0,51.2,9.4" "49.0,7.0,50.4,8.4" "47.6,6.4,49.2,8.2" "48.6,7.4,50.0,9.0"; do
  IFS=, read S W N E <<EOF2
$BOX
EOF2
  echo "Box $S,$W,$N,$E ..." >&2
  curl -s --max-time 90 -A "AbacusBot-demo/1.0" --data-urlencode "data=[out:json][timeout:60];node[\"place\"~\"city|town|village\"]($S,$W,$N,$E);out;" "https://overpass-api.de/api/interpreter" -o box.json
  python - "$OUT" "$first" <<'PY'
import json,io,sys
out, first = sys.argv[1], sys.argv[2] == '1'
try:
    d=json.load(io.open('box.json',encoding='utf-8'))
except Exception as ex:
    print('skip box', ex, file=sys.stderr); sys.exit(0)
rows=[]
for e in d.get('elements',[]):
    t=e.get('tags',{})
    n=t.get('name')
    if not n: continue
    rows.append((n, e['lat'], e['lon'], t.get('place','town')))
with io.open(out,'a',encoding='utf-8') as f:
    for r in rows:
        if not first: f.write(',')
        first=False
        f.write('\n  {name:%s,lat:%.5f,lon:%.5f,kind:%s}' % (json.dumps(r[0],ensure_ascii=False), r[1], r[2], json.dumps(r[3])))
print(len(rows), 'places', file=sys.stderr)
PY
done
echo "" >> $OUT
echo "];" >> $OUT
wc -c $OUT
