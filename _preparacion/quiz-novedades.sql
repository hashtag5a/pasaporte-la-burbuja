-- QUIZ · casilla de novedades por email (RGPD: sin marcar por defecto). Idempotente.
create table if not exists public.news_optin (
  email text primary key,
  opted boolean not null default false,
  source text not null default 'quiz',
  updated_at timestamptz not null default now()
);
alter table public.news_optin enable row level security;
revoke all on public.news_optin from anon, authenticated;

create or replace function public.quiz_news_set(p_on boolean)
returns boolean language plpgsql security definer set search_path to 'public' as $$
declare v_me text := qz_me();
begin
  insert into news_optin (email, opted, source, updated_at) values (v_me, coalesce(p_on, false), 'quiz', now())
    on conflict (email) do update set opted = excluded.opted, updated_at = now();
  return coalesce(p_on, false);
end $$;
revoke all on function public.quiz_news_set(boolean) from public, anon;
grant execute on function public.quiz_news_set(boolean) to authenticated;

create or replace function public.news_optin_list()
returns jsonb language plpgsql security definer set search_path to 'public' as $$
begin
  if not is_owner() then raise exception 'forbidden'; end if;
  return coalesce((select jsonb_agg(jsonb_build_object('email', email, 'at', updated_at) order by updated_at)
                     from news_optin where opted), '[]'::jsonb);
end $$;
revoke all on function public.news_optin_list() from public, anon;
grant execute on function public.news_optin_list() to authenticated;

-- quiz_state devuelve también si la persona quiere novedades (me.news)
do $d$
declare v text := pg_get_functiondef('public.quiz_state(boolean)'::regprocedure);
begin
  if position('''news''' in v) = 0 then
    v := replace(v, '''has_coupon'', exists', '''news'', coalesce((select o.opted from news_optin o where o.email = v_me), false), ''has_coupon'', exists');
    execute v;
  end if;
end $d$;
