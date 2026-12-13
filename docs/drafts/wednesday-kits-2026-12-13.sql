-- APPLIED RECEIPT: 13 December 2026. Do not rerun.
-- Verified Wednesday Buckle City black and Umoja Stars yellow in production.
BEGIN;
SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '15s';

DO $$
DECLARE
  changed integer;
BEGIN
  UPDATE public.teams t
  SET kit_colour = source.new_colour, profile_version = t.profile_version + 1
  FROM (VALUES
    ('c9f73f23-1e6c-42df-a7fa-9a7953d9cb75'::uuid, 'Buckle City'::text, NULL::text, '#111111'::text, 4::bigint, '2026-11-29T06:21:53.633555+00:00'::timestamptz),
    ('bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid, 'Umoja Stars'::text, '#111111'::text, '#F2D34F'::text, 2::bigint, '2026-10-13T01:59:21.938786+00:00'::timestamptz)
  ) AS source(id, name, old_colour, new_colour, profile_version, updated_at)
  WHERE t.id = source.id AND t.name = source.name
    AND t.competition_season_id = 'be008d39-f175-45c1-a232-2148d84b1cf9'
    AND t.kit_colour IS NOT DISTINCT FROM source.old_colour
    AND t.profile_version = source.profile_version AND t.updated_at = source.updated_at;
  GET DIAGNOSTICS changed = ROW_COUNT;
  IF changed <> 2 THEN
    RAISE EXCEPTION 'Expected both Wednesday kit baselines; no changes saved';
  END IF;
END $$;

COMMIT;
