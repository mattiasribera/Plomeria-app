-- Apply once on an existing database (Supabase SQL editor). supabase/schema.sql already includes it.
-- 1) Workers can no longer give themselves the admin role.
-- 2) create_work_order_transaction no longer creates orders in another user's name.

DROP POLICY IF EXISTS "Perfil: actualización propia" ON profiles;
CREATE POLICY "Perfil: actualización propia"
  ON profiles FOR UPDATE
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- Roles: only an admin may assign or change a role. Writes without a signed-in user
-- (the signup trigger, the service role, the SQL editor) are trusted.
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS BOOLEAN
LANGUAGE sql STABLE SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin');
$$;

CREATE OR REPLACE FUNCTION public.protect_profile_role()
RETURNS TRIGGER
LANGUAGE plpgsql SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF auth.uid() IS NULL OR public.is_admin() THEN
    RETURN NEW;
  END IF;
  IF (TG_OP = 'INSERT' AND NEW.role IS DISTINCT FROM 'worker')
     OR (TG_OP = 'UPDATE' AND NEW.role IS DISTINCT FROM OLD.role) THEN
    RAISE EXCEPTION 'Solo un administrador puede asignar roles' USING ERRCODE = '42501';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS protect_profile_role ON profiles;
CREATE TRIGGER protect_profile_role
  BEFORE INSERT OR UPDATE ON profiles
  FOR EACH ROW
  EXECUTE FUNCTION public.protect_profile_role();

CREATE OR REPLACE FUNCTION create_work_order_transaction(
  p_plumber_id UUID,
  p_location TEXT,
  p_description TEXT,
  p_sheet_number INTEGER DEFAULT NULL,
  p_requested_by TEXT DEFAULT NULL,
  p_received_by TEXT DEFAULT NULL,
  p_request_date DATE DEFAULT NULL,
  p_start_date DATE DEFAULT NULL,
  p_end_date DATE DEFAULT NULL,
  p_remit_number TEXT DEFAULT NULL,
  p_total_labor NUMERIC(10,2) DEFAULT 0,
  p_total_materials NUMERIC(10,2) DEFAULT 0,
  p_grand_total NUMERIC(10,2) DEFAULT 0,
  p_observations TEXT DEFAULT NULL,
  p_upds_responsible TEXT DEFAULT NULL,
  p_ramper_responsible TEXT DEFAULT NULL,
  p_status TEXT DEFAULT 'pending',
  p_items JSONB DEFAULT '[]'::JSONB
)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_order_id UUID;
  v_item JSONB;
BEGIN
  -- SECURITY DEFINER bypasses RLS: a worker may only create orders in their own name.
  IF p_plumber_id IS DISTINCT FROM auth.uid() AND NOT public.is_admin() THEN
    RAISE EXCEPTION 'No puedes crear órdenes a nombre de otro usuario' USING ERRCODE = '42501';
  END IF;

  INSERT INTO work_orders (
    plumber_id, sheet_number, location, requested_by, received_by,
    request_date, start_date, end_date, remit_number, description,
    total_labor, total_materials, grand_total, observations,
    upds_responsible, ramper_responsible, status
  ) VALUES (
    p_plumber_id, p_sheet_number, p_location, p_requested_by, p_received_by,
    p_request_date, p_start_date, p_end_date, p_remit_number, p_description,
    p_total_labor, p_total_materials, p_grand_total, p_observations,
    p_upds_responsible, p_ramper_responsible, p_status
  )
  RETURNING id INTO v_order_id;

  IF jsonb_array_length(p_items) > 0 THEN
    FOR v_item IN SELECT * FROM jsonb_array_elements(p_items)
    LOOP
      INSERT INTO work_order_items (
        work_order_id, item_type, description, unit, quantity, unit_price
      ) VALUES (
        v_order_id,
        v_item ->> 'item_type',
        v_item ->> 'description',
        COALESCE(v_item ->> 'unit', 'pza'),
        COALESCE((v_item ->> 'quantity')::NUMERIC(10,2), 0),
        COALESCE((v_item ->> 'unit_price')::NUMERIC(10,2), 0)
      );
    END LOOP;
  END IF;

  RETURN v_order_id;
END;
$$;

REVOKE EXECUTE ON FUNCTION create_work_order_transaction FROM anon;
GRANT EXECUTE ON FUNCTION create_work_order_transaction TO authenticated;
