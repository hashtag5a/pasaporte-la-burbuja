-- Resumen del menú del propietario (diseño v2, 2026.12.02-a): clientes, sellos de hoy y juegos en marcha.
create or replace function public.owner_stats()
returns jsonb language plpgsql stable security definer set search_path = public as $$
declare v_today date := (now() at time zone 'Europe/Madrid')::date;
begin
  if not is_staff() then raise exception 'forbidden'; end if;
  return jsonb_build_object(
    'clients', (select count(distinct lower(email)) from coupons where status = 'active'),
    'stamps_today', (select count(*) from stamps s where s.deleted_at is null
                       and (s.stamped_at at time zone 'Europe/Madrid')::date = v_today),
    'games_live', (select count(*) from games g where game_live(g)),
    'live', coalesce((select jsonb_agg(jsonb_build_object('name', g.name, 'kind', g.kind,
                       'theme', g.config->>'theme', 'escape', coalesce((g.config->>'escape')::boolean, false)) order by g.starts_at desc)
                     from games g where game_live(g)), '[]'::jsonb));
end $$;
revoke all on function public.owner_stats() from public, anon;
grant execute on function public.owner_stats() to authenticated;
