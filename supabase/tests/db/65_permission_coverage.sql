-- Every function a signed-in user can call checks a permission first (AGENTS rule 4). [NFR-009]
-- A function passes when its body calls one of the permission helpers, or when it is on the short reviewed list below.
-- The reviewed list holds functions that act only on the caller's own row or own hotel, or that read plain facts for any staff member
-- of a property. A new function that does neither fails here, so its author must add a check, or add it to the list with a reason
-- that Peter can read.
begin;

-- Reviewed on 1 Jan 2027.
create function t.reviewed_functions() returns text[] language sql immutable as $$
  select array[
    'ai_call_finish',               -- closes the caller's own AI usage row
    'block_room_for_ticket',        -- calls request_room_block, which checks the permission
    'calculate_tax',                -- tax on an amount for a property the caller works at; no guest or money data
    'create_hotel',                 -- any new signed-in user may start a hotel; it refuses a user who already has one
    'dashboard_summary',            -- plain counts of today for a property the caller works at; no money and no guest names
    'finish_id_photo_upload',       -- only the uploader's own pending file; begin_id_photo_upload checked the permission
    'finish_ticket_photo_upload',   -- only the uploader's own pending file; begin_ticket_photo_upload checked the permission
    'get_id_photo_settings',        -- two hotel switches and the file limits, for a property the caller works at
    'mark_all_notifications_read',  -- the caller's own notifications
    'mark_notification_read',       -- the caller's own notification
    'my_context',                   -- what the caller can do, read only
    'platform_whoami',              -- says whether the caller is a platform operator
    'preview_charge',               -- shows tax on an amount; posts nothing
    'rollover_status',              -- the business date and the next roll time of a property the caller works at
    'subscription_info',            -- the caller's own hotel plan, read only
    'tenant_is_writable',           -- yes or no for the caller's own hotel
    'transfer_transaction',         -- app.do_transfer requires fin.folio.transfer and folio posting rights
    'update_my_profile',            -- the caller's own profile
    'withdraw_approval'             -- only the person who asked can withdraw
  ]::text[]
$$;

-- The permission helpers. Not on this list, on purpose: app.has_property_access (it only says the caller works at the property),
-- app.hk_task_for_write and app.mnt_ticket_for_write (they only load the row; the calling function checks the permission).
create function t.unchecked_functions() returns text language sql stable as $$
  select coalesce(string_agg(p.proname, ', ' order by p.proname), '')
  from pg_proc p join pg_namespace n on n.oid = p.pronamespace
  where n.nspname = 'public' and p.prokind = 'f'
    and not exists (select 1 from pg_depend d where d.objid = p.oid and d.deptype = 'e')
    and has_function_privilege('authenticated', p.oid, 'EXECUTE')
    and pg_get_functiondef(p.oid) !~* '(app\.(require|require_any|require_platform|can|canany_admin|require_report|require_support_manager|reservation_for_write|folio_for_write|mnt_require_worker|ticket_photo_can|folio_scope_ok)\s*\()'
    and p.proname <> all (t.reviewed_functions())
$$;

do $$
declare n integer; v text;
begin
  perform t.admin();
  perform t.eq(t.unchecked_functions(), '', '[NFR-009] every function a signed-in user can call checks a permission or is on the reviewed list');

  -- The reviewed list stays honest: every name on it is a real public function.
  select count(*) into n from unnest(t.reviewed_functions()) r
  where not exists (select 1 from pg_proc p join pg_namespace ns on ns.oid = p.pronamespace where ns.nspname = 'public' and p.proname = r);
  perform t.eq(n, 0, '[NFR-009] the reviewed list names no function that no longer exists');

  -- The helper list stays honest: each helper really calls app.can or app.require.
  select string_agg(p.proname, ', ' order by p.proname) into v
  from pg_proc p join pg_namespace ns on ns.oid = p.pronamespace
  where ns.nspname = 'app'
    and p.proname in ('canany_admin', 'folio_for_write', 'folio_scope_ok', 'mnt_require_worker', 'require_any', 'require_report',
                      'require_support_manager', 'reservation_for_write', 'ticket_photo_can')
    and pg_get_functiondef(p.oid) !~* 'app\.(require|can)\s*\(';
  perform t.eq(coalesce(v, ''), '', '[NFR-009] every permission helper calls app.can or app.require itself');

  -- A new function with no check is caught.
  create function public.zz_unsafe_probe() returns integer language plpgsql security definer set search_path = public, pg_temp as $f$ begin return 1; end $f$;
  grant execute on function public.zz_unsafe_probe() to authenticated;
  perform t.ok(t.unchecked_functions() like '%zz_unsafe_probe%', '[NFR-009] a new function without a permission check makes the test fail');

  -- A function that only checks property access, or only loads a row, is still caught.
  create or replace function public.zz_unsafe_probe() returns integer language plpgsql security definer set search_path = public, pg_temp as $f$ begin if not app.has_property_access(gen_random_uuid()) then return 0; end if; return 1; end $f$;
  perform t.ok(t.unchecked_functions() like '%zz_unsafe_probe%', '[NFR-009] checking property access alone is not a permission check');

  -- The same function passes once it checks a permission.
  create or replace function public.zz_unsafe_probe() returns integer language plpgsql security definer set search_path = public, pg_temp as $f$ begin perform app.require('setup.property.create', null); return 1; end $f$;
  perform t.ok(t.unchecked_functions() not like '%zz_unsafe_probe%', '[NFR-009] the same function passes once it calls app.require');
  perform t.admin();
exception when others then perform t.admin(); perform t.crash('permission coverage', sqlerrm);
end $$;

rollback;
