-- Portfolio demo data for Plomeria: invented names and places only.
-- Requires the demo users (see supabase/demo/README.md). Idempotent: removes their orders first.
BEGIN;
DELETE FROM public.work_orders WHERE plumber_id IN (SELECT id FROM auth.users WHERE email LIKE '%@example.com');
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 101, 'Bloque A · Baños planta baja', 'Arq. Daniel Ortiz', 'Mario Flores', '2026-09-30', '2026-10-01', '2026-10-01', 'R-2400', 'Inodoro con descarga continua; se reemplaza el kit de válvulas del tanque.', 100, 95, 195, 'Se recomienda revisión preventiva en 3 meses.', 'Arq. Daniel Ortiz', 'Téc. Hugo Quispe', 'completed', '2026-09-30 09:00:00-04'
  FROM auth.users WHERE email = 'carlos.rojas@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Kit de válvulas para tanque', 'pza', 1, 95), ('labor', 'Reparación de tanque de inodoro', 'glb', 1, 100)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 102, 'Bloque A · Baños segundo piso', 'Lic. Sofía Arteaga', 'Luis Antelo', '2026-10-04', '2026-10-05', '2026-10-06', 'R-2401', 'Urinario con fuga en fluxómetro; cambio de empaques.', 90, 65, 155, NULL, 'Arq. Daniel Ortiz', 'Téc. Raúl Mamani', 'completed', '2026-10-04 09:00:00-04'
  FROM auth.users WHERE email = 'jorge.vaca@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Kit de empaques para fluxómetro', 'pza', 1, 65), ('labor', 'Mantenimiento de fluxómetro', 'glb', 1, 90)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 103, 'Bloque B · Laboratorio de química', 'Lic. Valeria Cuéllar', 'Luis Antelo', '2026-10-06', '2026-10-07', '2026-10-07', 'R-2402', 'Fuga en llave de paso bajo lavamanos; se cambia la llave y los flexibles.', 120, 113, 233, NULL, 'Lic. Sofía Arteaga', 'Téc. Hugo Quispe', 'completed', '2026-10-06 09:00:00-04'
  FROM auth.users WHERE email = 'miguel.suarez@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Llave de paso 1/2"', 'pza', 1, 45), ('material', 'Flexible para lavamanos 40 cm', 'pza', 2, 28), ('material', 'Cinta teflón', 'pza', 2, 6), ('labor', 'Cambio de llave de paso y flexibles', 'glb', 1, 120)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 104, 'Bloque B · Cafetería', 'Lic. Valeria Cuéllar', 'Luis Antelo', '2026-10-11', '2026-10-13', '2026-10-15', 'R-2403', 'Desagüe de lavaplatos obstruido; destape con sonda y cambio de sifón.', 140, 38, 178, NULL, 'Lic. Ana Gutiérrez', 'Téc. Hugo Quispe', 'completed', '2026-10-11 09:00:00-04'
  FROM auth.users WHERE email = 'carlos.rojas@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Sifón de PVC 1 1/2"', 'pza', 1, 38), ('labor', 'Destape con sonda eléctrica', 'hr', 2, 70)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 105, 'Bloque C · Sala de docentes', 'Arq. Daniel Ortiz', NULL, '2026-10-14', NULL, NULL, NULL, 'Rotura de tubería de 3/4"; picado, reemplazo de tramo y resane.', 350, 162, 512, NULL, 'Arq. Daniel Ortiz', 'Téc. Raúl Mamani', 'pending', '2026-10-14 09:00:00-04'
  FROM auth.users WHERE email = 'jorge.vaca@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Tubo PVC 3/4" (6 m)', 'pza', 1, 52), ('material', 'Codo PVC 3/4"', 'pza', 4, 5), ('material', 'Pegamento para PVC', 'pza', 1, 32), ('material', 'Cemento (bolsa)', 'pza', 1, 58), ('labor', 'Picado, reemplazo de tramo y resane', 'glb', 1, 350)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 106, 'Bloque C · Baños de varones, primer piso', 'Arq. Daniel Ortiz', 'Mario Flores', '2026-10-17', '2026-10-19', '2026-10-21', 'R-2405', 'Urinario con fuga en fluxómetro; cambio de empaques.', 90, 65, 155, NULL, 'Arq. Daniel Ortiz', 'Téc. Hugo Quispe', 'completed', '2026-10-17 09:00:00-04'
  FROM auth.users WHERE email = 'miguel.suarez@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Kit de empaques para fluxómetro', 'pza', 1, 65), ('labor', 'Mantenimiento de fluxómetro', 'glb', 1, 90)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 107, 'Biblioteca · Baño accesible', 'Lic. Sofía Arteaga', NULL, '2026-10-21', '2026-10-23', NULL, NULL, 'Lavamanos flojo y con filtración; reinstalación y sellado.', 110, 51, 161, NULL, 'Arq. Daniel Ortiz', 'Téc. Hugo Quispe', 'in_progress', '2026-10-21 09:00:00-04'
  FROM auth.users WHERE email = 'carlos.rojas@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Silicona sanitaria', 'pza', 1, 35), ('material', 'Pernos de anclaje', 'pza', 2, 8), ('labor', 'Reinstalación de lavamanos', 'glb', 1, 110)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 108, 'Auditorio · Camerinos', 'Lic. Valeria Cuéllar', 'Patricia Rivero', '2026-10-23', '2026-10-25', '2026-10-25', 'R-2407', 'Fuga en llave de paso bajo lavamanos; se cambia la llave y los flexibles.', 120, 113, 233, NULL, 'Ing. Roberto Paz', 'Téc. Raúl Mamani', 'completed', '2026-10-23 09:00:00-04'
  FROM auth.users WHERE email = 'jorge.vaca@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Llave de paso 1/2"', 'pza', 1, 45), ('material', 'Flexible para lavamanos 40 cm', 'pza', 2, 28), ('material', 'Cinta teflón', 'pza', 2, 6), ('labor', 'Cambio de llave de paso y flexibles', 'glb', 1, 120)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 109, 'Polideportivo · Duchas', 'Lic. Valeria Cuéllar', NULL, '2026-10-27', NULL, NULL, NULL, 'Ducha sin presión; limpieza de regadera y cambio de mezcladora.', 150, 365, 515, NULL, 'Lic. Ana Gutiérrez', 'Téc. Hugo Quispe', 'pending', '2026-10-27 09:00:00-04'
  FROM auth.users WHERE email = 'miguel.suarez@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Mezcladora para ducha', 'pza', 1, 280), ('material', 'Regadera cromada', 'pza', 1, 85), ('labor', 'Instalación de mezcladora', 'glb', 1, 150)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 110, 'Administración · Cocina del personal', 'Ing. Roberto Paz', 'Mario Flores', '2026-10-31', '2026-10-31', '2026-11-01', 'R-2409', 'Desagüe de lavaplatos obstruido; destape con sonda y cambio de sifón.', 140, 38, 178, NULL, 'Arq. Daniel Ortiz', 'Téc. Hugo Quispe', 'completed', '2026-10-31 09:00:00-04'
  FROM auth.users WHERE email = 'carlos.rojas@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Sifón de PVC 1 1/2"', 'pza', 1, 38), ('labor', 'Destape con sonda eléctrica', 'hr', 2, 70)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 111, 'Bloque D · Tanque elevado', 'Lic. Valeria Cuéllar', 'Gabriela Soliz', '2026-11-03', '2026-11-05', '2026-11-06', 'R-2410', 'Limpieza y desinfección del tanque elevado de 5000 L.', 450, 80, 530, NULL, 'Lic. Sofía Arteaga', 'Téc. Hugo Quispe', 'completed', '2026-11-03 09:00:00-04'
  FROM auth.users WHERE email = 'jorge.vaca@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Hipoclorito de calcio', 'kg', 2, 40), ('labor', 'Vaciado, limpieza y desinfección', 'glb', 1, 450)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 112, 'Estacionamiento · Grifo de riego', 'Ing. Roberto Paz', NULL, '2026-11-07', '2026-11-08', NULL, NULL, 'Rotura de tubería de 3/4"; picado, reemplazo de tramo y resane.', 350, 162, 512, NULL, 'Lic. Sofía Arteaga', 'Téc. Hugo Quispe', 'in_progress', '2026-11-07 09:00:00-04'
  FROM auth.users WHERE email = 'miguel.suarez@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Tubo PVC 3/4" (6 m)', 'pza', 1, 52), ('material', 'Codo PVC 3/4"', 'pza', 4, 5), ('material', 'Pegamento para PVC', 'pza', 1, 32), ('material', 'Cemento (bolsa)', 'pza', 1, 58), ('labor', 'Picado, reemplazo de tramo y resane', 'glb', 1, 350)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 113, 'Bloque A · Bebedero del pasillo', 'Ing. Roberto Paz', NULL, '2026-11-12', '2026-11-12', NULL, NULL, 'Bebedero con goteo; cambio de grifo y revisión de conexión.', 80, 110, 190, NULL, 'Lic. Valeria Cuéllar', 'Téc. Hugo Quispe', 'in_progress', '2026-11-12 09:00:00-04'
  FROM auth.users WHERE email = 'carlos.rojas@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Grifo para bebedero', 'pza', 1, 110), ('labor', 'Cambio de grifo', 'glb', 1, 80)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 114, 'Bloque B · Baños de damas, tercer piso', 'Arq. Daniel Ortiz', NULL, '2026-11-13', NULL, NULL, NULL, 'Inodoro con descarga continua; se reemplaza el kit de válvulas del tanque.', 100, 95, 195, NULL, 'Lic. Sofía Arteaga', 'Téc. Raúl Mamani', 'pending', '2026-11-13 09:00:00-04'
  FROM auth.users WHERE email = 'jorge.vaca@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Kit de válvulas para tanque', 'pza', 1, 95), ('labor', 'Reparación de tanque de inodoro', 'glb', 1, 100)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 115, 'Enfermería · Lavamanos', 'Arq. Daniel Ortiz', NULL, '2026-11-18', NULL, NULL, NULL, 'Fuga en llave de paso bajo lavamanos; se cambia la llave y los flexibles.', 120, 113, 233, NULL, 'Arq. Daniel Ortiz', 'Téc. Hugo Quispe', 'pending', '2026-11-18 09:00:00-04'
  FROM auth.users WHERE email = 'miguel.suarez@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Llave de paso 1/2"', 'pza', 1, 45), ('material', 'Flexible para lavamanos 40 cm', 'pza', 2, 28), ('material', 'Cinta teflón', 'pza', 2, 6), ('labor', 'Cambio de llave de paso y flexibles', 'glb', 1, 120)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 116, 'Residencia · Calefón', 'Lic. Valeria Cuéllar', NULL, '2026-11-21', NULL, NULL, NULL, 'Calefón a gas sin encendido; cambio de válvula de agua y prueba.', 200, 160, 360, NULL, 'Lic. Ana Gutiérrez', 'Téc. Hugo Quispe', 'pending', '2026-11-21 09:00:00-04'
  FROM auth.users WHERE email = 'carlos.rojas@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Válvula de agua para calefón', 'pza', 1, 160), ('labor', 'Reparación de calefón', 'glb', 1, 200)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 117, 'Bloque D · Bajante pluvial', 'Lic. Ana Gutiérrez', NULL, '2026-11-25', '2026-11-26', NULL, NULL, 'Bajante pluvial desprendida; fijación con abrazaderas nuevas.', 180, 90.0, 270.0, NULL, 'Arq. Daniel Ortiz', 'Téc. Hugo Quispe', 'in_progress', '2026-11-25 09:00:00-04'
  FROM auth.users WHERE email = 'jorge.vaca@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('material', 'Abrazadera para tubo 4"', 'pza', 6, 12), ('material', 'Tarugos y tornillos', 'pza', 12, 1.5), ('labor', 'Fijación de bajante', 'hr', 3, 60)) AS v(t, d, u, q, p);
WITH o AS (
  INSERT INTO public.work_orders (plumber_id, sheet_number, location, requested_by, received_by, request_date, start_date, end_date, remit_number, description, total_labor, total_materials, grand_total, observations, upds_responsible, ramper_responsible, status, created_at)
  SELECT id, 118, 'Cafetería · Trampa de grasa', 'Arq. Daniel Ortiz', 'Mario Flores', '2026-11-28', '2026-11-28', '2026-11-29', 'R-2417', 'Trampa de grasa saturada; limpieza completa y retiro de residuos.', 380, 18, 398, NULL, 'Lic. Sofía Arteaga', 'Téc. Hugo Quispe', 'completed', '2026-11-28 09:00:00-04'
  FROM auth.users WHERE email = 'miguel.suarez@example.com'
  RETURNING id)
INSERT INTO public.work_order_items (work_order_id, item_type, description, unit, quantity, unit_price)
SELECT o.id, v.t, v.d, v.u, v.q, v.p FROM o, (VALUES ('labor', 'Limpieza de trampa de grasa', 'glb', 1, 380), ('material', 'Bolsas para residuos', 'pza', 6, 3)) AS v(t, d, u, q, p);
COMMIT;
