"""Generate supabase/demo/seed.sql for the Plomeria portfolio demo (invented data only)."""
import datetime, json, random, sys
from collections import Counter

random.seed(2026)
PLUMBERS = ['carlos.rojas@example.com', 'jorge.vaca@example.com', 'miguel.suarez@example.com']
JOBS = [
 ('Fuga en llave de paso bajo lavamanos; se cambia la llave y los flexibles.', [('material','Llave de paso 1/2"','pza',1,45),('material','Flexible para lavamanos 40 cm','pza',2,28),('material','Cinta teflón','pza',2,6),('labor','Cambio de llave de paso y flexibles','glb',1,120)]),
 ('Inodoro con descarga continua; se reemplaza el kit de válvulas del tanque.', [('material','Kit de válvulas para tanque','pza',1,95),('labor','Reparación de tanque de inodoro','glb',1,100)]),
 ('Desagüe de lavaplatos obstruido; destape con sonda y cambio de sifón.', [('material','Sifón de PVC 1 1/2"','pza',1,38),('labor','Destape con sonda eléctrica','hr',2,70)]),
 ('Ducha sin presión; limpieza de regadera y cambio de mezcladora.', [('material','Mezcladora para ducha','pza',1,280),('material','Regadera cromada','pza',1,85),('labor','Instalación de mezcladora','glb',1,150)]),
 ('Rotura de tubería de 3/4"; picado, reemplazo de tramo y resane.', [('material','Tubo PVC 3/4" (6 m)','pza',1,52),('material','Codo PVC 3/4"','pza',4,5),('material','Pegamento para PVC','pza',1,32),('material','Cemento (bolsa)','pza',1,58),('labor','Picado, reemplazo de tramo y resane','glb',1,350)]),
 ('Urinario con fuga en fluxómetro; cambio de empaques.', [('material','Kit de empaques para fluxómetro','pza',1,65),('labor','Mantenimiento de fluxómetro','glb',1,90)]),
 ('Limpieza y desinfección del tanque elevado de 5000 L.', [('material','Hipoclorito de calcio','kg',2,40),('labor','Vaciado, limpieza y desinfección','glb',1,450)]),
 ('Bebedero con goteo; cambio de grifo y revisión de conexión.', [('material','Grifo para bebedero','pza',1,110),('labor','Cambio de grifo','glb',1,80)]),
 ('Trampa de grasa saturada; limpieza completa y retiro de residuos.', [('labor','Limpieza de trampa de grasa','glb',1,380),('material','Bolsas para residuos','pza',6,3)]),
 ('Calefón a gas sin encendido; cambio de válvula de agua y prueba.', [('material','Válvula de agua para calefón','pza',1,160),('labor','Reparación de calefón','glb',1,200)]),
 ('Bajante pluvial desprendida; fijación con abrazaderas nuevas.', [('material','Abrazadera para tubo 4"','pza',6,12),('material','Tarugos y tornillos','pza',12,1.5),('labor','Fijación de bajante','hr',3,60)]),
 ('Lavamanos flojo y con filtración; reinstalación y sellado.', [('material','Silicona sanitaria','pza',1,35),('material','Pernos de anclaje','pza',2,8),('labor','Reinstalación de lavamanos','glb',1,110)]),
]
PLACES = json.load(open(sys.argv[1], encoding="utf-8"))  # places.json: place -> index into JOBS
STAFF = ['Lic. Ana Gutiérrez', 'Ing. Roberto Paz', 'Lic. Sofía Arteaga', 'Arq. Daniel Ortiz', 'Lic. Valeria Cuéllar']
CONTRACTOR = ['Téc. Raúl Mamani', 'Téc. Hugo Quispe']
RECEIVERS = ['Mario Flores', 'Patricia Rivero', 'Luis Antelo', 'Gabriela Soliz']
TODAY = datetime.date(2026, 11, 29)

statuses = ['completed'] * 9 + ['in_progress'] * 4 + ['pending'] * 5
random.shuffle(statuses)
q = lambda v: 'NULL' if v is None else "'" + str(v).replace("'", "''") + "'"
out = ['-- Portfolio demo data for Plomeria: invented names and places only.',
       '-- Requires the demo users (see supabase/demo/README.md). Idempotent: removes their orders first.',
       'BEGIN;',
       "DELETE FROM public.work_orders WHERE plumber_id IN (SELECT id FROM auth.users WHERE email LIKE '%@example.com');"]
for n, (place, job) in enumerate(PLACES.items()):
    st = statuses[n]
    req = TODAY - datetime.timedelta(days=int(60 * (17 - n) / 17) + random.randint(0, 2))
    start = req + datetime.timedelta(days=random.randint(0, 2)) if st != 'pending' else None
    end = start + datetime.timedelta(days=random.randint(0, 2)) if st == 'completed' else None
    desc, items = JOBS[job]
    lab = sum(qt * p for t, _, _, qt, p in items if t == 'labor')
    mat = sum(qt * p for t, _, _, qt, p in items if t == 'material')
    obs = 'Se recomienda revisión preventiva en 3 meses.' if n % 4 == 0 and st == 'completed' else None
    values = ', '.join(f"({q(t)}, {q(d)}, {q(u)}, {qt}, {p})" for t, d, u, qt, p in items)
    out.append(f"""WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, {101 + n}, {q(place)}, {q(random.choice(STAFF))}, {q(random.choice(RECEIVERS) if st == 'completed' else None)}, {q(req)}, {q(start)}, {q(end)}, {q(f'R-{2400 + n:04d}' if st == 'completed' else None)}, {q(desc)}, {lab}, {mat}, {lab + mat}, {q(obs)}, {q(random.choice(STAFF))}, {q(random.choice(CONTRACTOR))}, {q(st)}, {q(str(req) + ' 09:00:00-04')}
  FROM auth.users WHERE email = {q(PLUMBERS[n % 3])}
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES {values}) AS v(t, d, u, q, p);""")
out.append('COMMIT;')
open(sys.argv[2], 'w').write('\n'.join(out) + '\n')
print(len(PLACES), 'orders', dict(Counter(statuses)))
