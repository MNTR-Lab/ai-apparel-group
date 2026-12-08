create table public.ai_apparel_rewards_invoice_payment_confirmations (
  organization_id text not null references public.ai_apparel_organizations(id),
  invoice_key text not null,
  invoice_number text not null,
  invoice_total numeric not null,
  confirmed_by text not null,
  confirmed_at timestamptz not null default now(),
  primary key (organization_id, invoice_key)
);

alter table public.ai_apparel_rewards_invoice_payment_confirmations enable row level security;
revoke all on public.ai_apparel_rewards_invoice_payment_confirmations from public, anon, authenticated;
grant select, insert on public.ai_apparel_rewards_invoice_payment_confirmations to service_role;
