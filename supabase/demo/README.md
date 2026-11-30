# Demo data

The public demo (https://plomeria-demo.vercel.app) runs on its own Supabase project with invented data only.

## Accounts

Password for all of them: `plomeria-demo`.

| Email | Role |
|---|---|
| `admin@example.com` | admin (Laura Méndez) |
| `carlos.rojas@example.com` | worker |
| `jorge.vaca@example.com` | worker |
| `miguel.suarez@example.com` | worker |

Create them with the Supabase Auth Admin API (`POST /auth/v1/admin/users` with the service role key, `email_confirm: true` and `user_metadata.full_name`); the `on_auth_user_created` trigger creates their profiles. Then promote the admin from the SQL editor:

```sql
UPDATE public.profiles SET role = 'admin'
WHERE id = (SELECT id FROM auth.users WHERE email = 'admin@example.com');
```

## Orders

`seed.sql` loads 18 invented work orders (9 completed, 4 in progress, 5 pending) with their labor and material items. It is idempotent: it deletes the demo users' orders first, so it also resets the demo.

To regenerate it after editing jobs or places:

```bash
python3 supabase/demo/generate_seed.py supabase/demo/places.json supabase/demo/seed.sql
```

## Keeping the project awake

Supabase pauses free projects after a week without activity. `.github/workflows/keep-demo-awake.yml` queries the API twice a week; it needs the repository secrets `DEMO_SUPABASE_URL` and `DEMO_SUPABASE_ANON_KEY`.
