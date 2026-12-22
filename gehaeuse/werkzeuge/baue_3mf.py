"""Baut eine Bambu-Studio-3MF (nur Geometrie und Filamentzuordnung) aus den Farbteilen.
Aufruf: python3 baue_3mf.py <ordner mit stl> <ziel.3mf> [project_settings.json] [plan.json]

Ohne plan.json die Teile des Gehäuses (unten), sonst die Objekte aus plan.json:
  {"titel": "...", "platte": "...", "objekte": [{"name": "...", "lage": [x, y],
   "teile": [["datei ohne .stl", "Teilname", filamentplatz], ...]}, ...]}"""
import json, re, sys, uuid, zipfile

ordner, ziel = sys.argv[1], sys.argv[2]

# Filamentplätze: 1 Jade-Weiß, 2 Türkis, 3 Magenta, 4 Kürbis-Orange, 5 Hellgrün
OBJEKTE = [
    ('Schale', [('schale_weiss', 'Schale Jade-Weiß', 1), ('schale_tuerkis', 'Displayrahmen Türkis', 2),
                ('schale_magenta', 'Tasteninsel Magenta', 3), ('schale_orange', 'Joystickring Kürbis-Orange', 4),
                ('schale_gruen', 'Fugenring Hellgrün', 5)]),
    ('Deckel', [('deckel_tuerkis', 'Deckel Türkis', 2), ('deckel_magenta', 'Streifen Magenta', 3),
                ('deckel_orange', 'Resetzunge Kürbis-Orange', 4)]),
]
LAGE = {'Schale': (100.0, 128.0), 'Deckel': (156.0, 128.0)}   # Mitte auf der 256er-Platte
TITEL, PLATTE = 'Gehäuse für den PicoBoy Color Plus', 'Gehäuse'
if len(sys.argv) > 4:
    plan = json.load(open(sys.argv[4], encoding='utf-8'))
    OBJEKTE = [(o['name'], [tuple(t) for t in o['teile']]) for o in plan['objekte']]
    LAGE = {o['name']: tuple(o['lage']) for o in plan['objekte']}
    TITEL, PLATTE = plan['titel'], plan['platte']


def lies_stl(pfad):
    t = open(pfad).read()
    v = [tuple(map(float, m)) for m in re.findall(r'vertex\s+(\S+)\s+(\S+)\s+(\S+)', t)]
    idx, punkte, dreiecke = {}, [], []
    for i in range(0, len(v), 3):
        d = []
        for p in v[i:i + 3]:
            k = tuple(round(c, 5) for c in p)
            if k not in idx:
                idx[k] = len(punkte); punkte.append(k)
            d.append(idx[k])
        if len(set(d)) == 3:
            dreiecke.append(d)
    return punkte, dreiecke


def fmt(x):
    return ('%.5f' % x).rstrip('0').rstrip('.')


NS = ('xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" '
      'xmlns:BambuStudio="http://schemas.bambulab.com/package/2021" '
      'xmlns:p="http://schemas.microsoft.com/3dmanufacturing/production/2015/06" requiredextensions="p"')

dateien = {}
haupt_obj, build, settings = [], [], []
naechste_id = 1
for o_nr, (oname, teile) in enumerate(OBJEKTE):
    netze = [(lies_stl(f'{ordner}/{d}.stl'), name, ex) for d, name, ex in teile]
    xs = [p[0] for (pk, _), _, _ in netze for p in pk]; ys = [p[1] for (pk, _), _, _ in netze for p in pk]
    cx, cy = (min(xs) + max(xs)) / 2, (min(ys) + max(ys)) / 2
    pfad = f'/3D/Objects/object_{o_nr + 1}.model'
    teil_xml, komp, sett_teile = [], [], []
    for (punkte, dreiecke), name, ex in netze:
        tid = naechste_id; naechste_id += 1
        vx = '\n'.join(f'     <vertex x="{fmt(p[0] - cx)}" y="{fmt(p[1] - cy)}" z="{fmt(p[2])}"/>' for p in punkte)
        tr = '\n'.join(f'     <triangle v1="{a}" v2="{b}" v3="{c}"/>' for a, b, c in dreiecke)
        teil_xml.append(f'  <object id="{tid}" p:UUID="{uuid.uuid4()}" type="model">\n   <mesh>\n    <vertices>\n{vx}\n    </vertices>\n'
                        f'    <triangles>\n{tr}\n    </triangles>\n   </mesh>\n  </object>')
        komp.append(f'    <component p:path="{pfad}" objectid="{tid}" p:UUID="{uuid.uuid4()}" transform="1 0 0 0 1 0 0 0 1 0 0 0"/>')
        sett_teile.append(f'    <part id="{tid}" subtype="normal_part">\n      <metadata key="name" value="{name}"/>\n'
                          f'      <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>\n'
                          f'      <metadata key="extruder" value="{ex}"/>\n    </part>')
    dateien[pfad[1:]] = (f'<?xml version="1.0" encoding="UTF-8"?>\n<model unit="millimeter" xml:lang="en-US" {NS}>\n'
                         f' <metadata name="BambuStudio:3mfVersion">1</metadata>\n <resources>\n' + '\n'.join(teil_xml) +
                         '\n </resources>\n <build/>\n</model>\n')
    oid = naechste_id; naechste_id += 1
    haupt_obj.append(f'  <object id="{oid}" p:UUID="{uuid.uuid4()}" type="model">\n   <components>\n' + '\n'.join(komp) +
                     '\n   </components>\n  </object>')
    x, y = LAGE[oname]
    build.append(f'  <item objectid="{oid}" p:UUID="{uuid.uuid4()}" transform="1 0 0 0 1 0 0 0 1 {x} {y} 0" printable="1"/>')
    settings.append((oid, oname, teile[0][2], sett_teile))

haupt = (f'<?xml version="1.0" encoding="UTF-8"?>\n<model unit="millimeter" xml:lang="de-DE" {NS}>\n'
         ' <metadata name="Application">BambuStudio-02.09.02.62</metadata>\n'
         ' <metadata name="BambuStudio:3mfVersion">1</metadata>\n'
        f' <metadata name="Title">{TITEL}</metadata>\n'
         ' <metadata name="Designer">Jan Schulz</metadata>\n'
         ' <metadata name="License">CC BY 4.0</metadata>\n'
         ' <resources>\n' + '\n'.join(haupt_obj) + '\n </resources>\n'
         f' <build p:UUID="{uuid.uuid4()}">\n' + '\n'.join(build) + '\n </build>\n</model>\n')
dateien['3D/3dmodel.model'] = haupt
dateien['3D/_rels/3dmodel.model.rels'] = (
    '<?xml version="1.0" encoding="UTF-8"?>\n<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n' +
    '\n'.join(f' <Relationship Target="/3D/Objects/object_{i + 1}.model" Id="rel-{i + 1}" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>'
              for i in range(len(OBJEKTE))) + '\n</Relationships>\n')
dateien['_rels/.rels'] = ('<?xml version="1.0" encoding="UTF-8"?>\n<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
                         ' <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>\n</Relationships>\n')
dateien['[Content_Types].xml'] = ('<?xml version="1.0" encoding="UTF-8"?>\n<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">\n'
                                  ' <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>\n'
                                  ' <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>\n'
                                  ' <Default Extension="png" ContentType="image/png"/>\n'
                                  ' <Default Extension="gcode" ContentType="text/x.gcode"/>\n</Types>\n')
ms = ['<?xml version="1.0" encoding="UTF-8"?>', '<config>']
for oid, oname, ex, teile in settings:
    ms += [f'  <object id="{oid}">', f'    <metadata key="name" value="{oname}"/>', f'    <metadata key="extruder" value="{ex}"/>'] + teile + ['  </object>']
ms += ['  <plate>', '    <metadata key="plater_id" value="1"/>', f'    <metadata key="plater_name" value="{PLATTE}"/>',
       '    <metadata key="locked" value="false"/>']
for oid, *_ in settings:
    ms += ['    <model_instance>', f'      <metadata key="object_id" value="{oid}"/>', '      <metadata key="instance_id" value="0"/>', '    </model_instance>']
ms += ['  </plate>', '</config>', '']
dateien['Metadata/model_settings.config'] = '\n'.join(ms)

p = json.load(open(sys.argv[3])) if len(sys.argv) > 3 else None
if p is not None:
  if True:
    FARBEN = ['#F4F4F1', '#00B1B7', '#EC008C', '#FF8E16', '#BDCF00']   # Jade-Weiß, Türkis, Magenta, Kürbis-Orange, Hellgrün
    p['filament_colour'] = FARBEN
    p['filament_multi_colour'] = FARBEN
    p['filament_colour_type'] = ['1'] * 5
    p['filament_ids'] = ['GFA00'] * 5
    p['filament_map'] = ['1'] * 5
    p['enable_support'] = '0'
    # P3C wechselt die Düsen: keine Spülmengen, eine Düse je Farbe
    p['flush_volumes_matrix'] = ['0'] * 25
    p['extruder_nozzle_stats'] = ['Standard#5']
    p['extruder_ams_count'] = ['1#0|4#0']
    dateien['Metadata/project_settings.config'] = json.dumps(p, indent=4, ensure_ascii=False)

with zipfile.ZipFile(ziel, 'w', zipfile.ZIP_DEFLATED) as z:
    for name in ['[Content_Types].xml', '_rels/.rels', '3D/3dmodel.model', '3D/_rels/3dmodel.model.rels'] + \
                [k for k in dateien if k.startswith('3D/Objects/')] + ['Metadata/model_settings.config'] + (['Metadata/project_settings.config'] if p is not None else []):
        z.writestr(name, dateien[name])
print('fertig', ziel)
