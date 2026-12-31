-- Keep user email addresses private.
-- The directory view is server-only. On user_profiles the email column is hidden,
-- while user_id and username stay readable for the sign-up username check.
revoke all on public.account_directory from anon, authenticated;

revoke select on public.user_profiles from anon, authenticated;
grant select (user_id, username, created_at, updated_at)
  on public.user_profiles to anon, authenticated;
