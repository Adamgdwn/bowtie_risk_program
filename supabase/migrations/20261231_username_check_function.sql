-- Lets the sign-up page check one username at a time without making the list readable.
-- Safe to run before the matching website release.
create or replace function public.username_available(candidate text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select not exists (
    select 1 from public.user_profiles p where p.username = lower(btrim(candidate))
  )
  and not exists (
    select 1 from public.user_settings s where lower(s.username) = lower(btrim(candidate))
  );
$$;

revoke all on function public.username_available(text) from public;
grant execute on function public.username_available(text) to anon, authenticated, service_role;
