-- APPLIED RECEIPT: Seven Wednesday 16 December 2026 scores. Do not rerun.
-- Verified in production, including Buckle City in Dream Team's fixture slot.
BEGIN;
SET LOCAL lock_timeout='5s';
SET LOCAL statement_timeout='30s';
LOCK TABLE public.fixtures, public.result_versions, public.competition_seasons IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE wed16_scores ON COMMIT DROP AS SELECT * FROM (VALUES
  ('828817f8-47d1-4e40-95a4-e0ef75570468'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,'19:00:00'::time,1,4,5,5),
  ('7274937f-5d2e-45f6-9f64-2c28dcd0803d'::uuid,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'19:00:00'::time,2,4,8,9),
  ('79fc7811-5c80-43c3-b8ca-e891011acda5'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'19:40:00'::time,1,6,3,3),
  ('4c754f54-88ad-4f49-8357-96036e3f57f8'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'19:40:00'::time,2,10,12,5),
  ('32592fed-adb6-4622-87f9-db61a2d61a4a'::uuid,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid,'20:20:00'::time,1,6,4,7),
  ('1fccbbd1-a17d-4526-ae21-7b85c3bcf7f6'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid,'20:20:00'::time,2,8,1,9),
  ('90e1ad4e-ba87-444f-a043-701faac49180'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'21:00:00'::time,1,8,4,6)
) AS p(id,home_team_id,away_team_id,kickoff_time,court,schedule_version,home_score,away_score);

DO $$
DECLARE
  edition constant uuid := 'be008d39-f175-45c1-a232-2148d84b1cf9';
  written integer;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM public.competition_seasons
      WHERE id=edition AND lifecycle='active' AND publication_state='published') THEN
    RAISE EXCEPTION 'Edition is not active and published';
  END IF;
  IF (SELECT count(*) FROM public.fixtures WHERE competition_season_id=edition
      AND match_date='2026-12-16' AND stage='regular_season'
      AND publication_state='published' AND schedule_status='scheduled') <> 7
     OR EXISTS (SELECT 1 FROM wed16_scores p LEFT JOIN public.fixtures f USING(id)
       WHERE ROW(f.competition_season_id,f.match_date,f.round_number,f.stage,f.publication_state,f.schedule_status,
         f.home_team_id,f.away_team_id,f.kickoff_time,f.court,f.schedule_version)
       IS DISTINCT FROM ROW(edition,'2026-12-16'::date,8,'regular_season'::text,'published'::text,'scheduled'::text,
         p.home_team_id,p.away_team_id,p.kickoff_time,p.court,p.schedule_version)) THEN
    RAISE EXCEPTION 'Fixture baseline changed';
  END IF;
  IF EXISTS (SELECT 1 FROM public.result_versions r JOIN wed16_scores p ON p.id=r.fixture_id) THEN
    RAISE EXCEPTION 'Result work already exists';
  END IF;

  INSERT INTO public.result_versions(fixture_id,revision,status,home_score,away_score)
  SELECT id,1,'published',home_score,away_score FROM wed16_scores;
  GET DIAGNOSTICS written=ROW_COUNT;
  IF written<>7 THEN RAISE EXCEPTION 'Expected seven scores'; END IF;
END $$;

COMMIT;
