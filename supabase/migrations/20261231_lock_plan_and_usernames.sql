-- Run this only after the website release that uses public.username_available()
-- and no longer writes plan_tier. The older website needs both.

-- Same change as 20260302_add_byok_provider.sql, for databases that missed it.
alter table public.user_settings add column if not exists byok_provider text not null default 'auto'
  check (byok_provider in ('auto', 'openai', 'openrouter', 'anthropic', 'gemini'));

-- Users can edit their own AI settings. The plan, billing, username and email columns
-- can only be changed by the server or the database's own triggers.
revoke insert, update on public.user_settings from anon, authenticated;
grant insert (user_id, encrypted_api_key, has_encrypted_api_key, selected_model, byok_provider)
  on public.user_settings to authenticated;
grant update (user_id, encrypted_api_key, has_encrypted_api_key, selected_model, byok_provider)
  on public.user_settings to authenticated;

-- Usernames are no longer listable. People can still read their own profile.
drop policy if exists "user_profiles_username_lookup" on public.user_profiles;
revoke select (user_id, username, created_at, updated_at) on public.user_profiles from anon;

-- Profile rows are written by the sign-up triggers, never by the website.
revoke insert, update on public.user_profiles from anon, authenticated;
