/**
 * Portfolio demo: one-click sign-in as the invented accounts loaded by supabase/demo/seed.sql.
 * Only the demo deployment sets NEXT_PUBLIC_DEMO_MODE=true (see vercel.json); these credentials
 * are public on purpose and belong to a database with invented data only.
 */
export const DEMO_MODE = process.env.NEXT_PUBLIC_DEMO_MODE === "true";

export const DEMO_PASSWORD = "plomeria-demo";

export const DEMO_ACCOUNTS = [
  { email: "admin@example.com", label: "Administradora" },
  { email: "carlos.rojas@example.com", label: "Plomero" },
] as const;
