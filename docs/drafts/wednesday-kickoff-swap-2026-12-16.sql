-- APPLIED RECEIPT. Do not rerun. Both Court 1 kickoffs verified in production.
BEGIN;
SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '30s';
LOCK TABLE public.fixtures, public.result_versions, public.fixture_change_sets IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE fis_time_baseline ON COMMIT DROP AS SELECT * FROM (VALUES
  ('828817f8-47d1-4e40-95a4-e0ef75570468'::uuid, '19:00:00'::time, 1, 8, 4, '435af587-f6ea-5030-a097-94ad466481c2'::uuid, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('7274937f-5d2e-45f6-9f64-2c28dcd0803d'::uuid, '19:00:00'::time, 2, 8, 4, '92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid, '5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('32592fed-adb6-4622-87f9-db61a2d61a4a'::uuid, '19:40:00'::time, 1, 8, 4, '8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid, 'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('4c754f54-88ad-4f49-8357-96036e3f57f8'::uuid, '19:40:00'::time, 2, 8, 10, 'a7306808-977f-496c-8f6c-3141529ca76c'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('79fc7811-5c80-43c3-b8ca-e891011acda5'::uuid, '20:20:00'::time, 1, 8, 4, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid),
  ('1fccbbd1-a17d-4526-ae21-7b85c3bcf7f6'::uuid, '20:20:00'::time, 2, 8, 8, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid, '2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('90e1ad4e-ba87-444f-a043-701faac49180'::uuid, '21:00:00'::time, 1, 8, 8, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid)
) AS b(id, kickoff_time, court, round_number, schedule_version, home_team_id, away_team_id);

DO $$
DECLARE
  edition constant uuid := 'be008d39-f175-45c1-a232-2148d84b1cf9';
  rinnai_fixture constant uuid := '32592fed-adb6-4622-87f9-db61a2d61a4a';
  goldlink_fixture constant uuid := '79fc7811-5c80-43c3-b8ca-e891011acda5';
  changed integer;
BEGIN
  IF (SELECT count(*) FROM public.fixtures f
      WHERE f.competition_season_id=edition AND f.match_date='2026-12-16'
        AND f.stage='regular_season' AND f.publication_state='published' AND f.schedule_status='scheduled') <> 7
     OR EXISTS (SELECT 1 FROM fis_time_baseline b LEFT JOIN public.fixtures f USING(id)
      WHERE ROW(f.competition_season_id,f.match_date,f.stage,f.publication_state,f.schedule_status,
          f.kickoff_time,f.court,f.round_number,f.schedule_version,f.home_team_id,f.away_team_id)
        IS DISTINCT FROM ROW(edition,'2026-12-16'::date,'regular_season'::text,'published'::text,'scheduled'::text,
          b.kickoff_time,b.court,b.round_number,b.schedule_version,b.home_team_id,b.away_team_id)) THEN
    RAISE EXCEPTION 'Published fixture baseline changed or swap already applied';
  END IF;

  IF EXISTS (SELECT 1 FROM public.result_versions WHERE fixture_id IN (rinnai_fixture,goldlink_fixture)) THEN
    RAISE EXCEPTION 'Result work exists for a target fixture';
  END IF;
  IF EXISTS (SELECT 1 FROM public.fixture_change_sets
      WHERE competition_season_id=edition AND status IN ('draft','pending_review')) THEN
    RAISE EXCEPTION 'Review pending Wednesday fixture sets before applying this fallback';
  END IF;

  UPDATE public.fixtures SET publication_state='draft' WHERE id IN (rinnai_fixture,goldlink_fixture);
  UPDATE public.fixtures SET publication_state='published',
    kickoff_time=CASE WHEN id=rinnai_fixture THEN '20:20'::time ELSE '19:40'::time END
    WHERE id IN (rinnai_fixture,goldlink_fixture);
  GET DIAGNOSTICS changed=ROW_COUNT;
  IF changed <> 2 THEN RAISE EXCEPTION 'Expected exactly two kickoff changes'; END IF;
END $$;

COMMIT;
