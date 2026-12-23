-- APPLIED RECEIPT: Three matching Wednesday 23 December 2026 results. Do not rerun.
-- Verified production scores and preserved previous results and fixture assignments.
BEGIN;
SET LOCAL lock_timeout='5s';
SET LOCAL statement_timeout='30s';
LOCK TABLE public.fixtures, public.result_versions, public.competition_seasons IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE wed23_matching_scores ON COMMIT DROP AS SELECT * FROM (VALUES
  ('d5d695c3-d26a-4b72-8638-1a2dd36ca8a2'::uuid,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'19:00:00'::time,1,8,13,4),
  ('edb2ba0e-964c-4d49-9d75-d9c2bc6e516b'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid,'19:00:00'::time,2,6,8,3),
  ('83b3127c-431d-4f83-bdce-65a3a36ff467'::uuid,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,'19:40:00'::time,2,13,9,0)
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
      AND match_date='2026-12-23' AND stage='regular_season'
      AND publication_state='published' AND schedule_status='scheduled') <> 7
     OR EXISTS (SELECT 1 FROM wed23_matching_scores p LEFT JOIN public.fixtures f USING(id)
       WHERE ROW(f.competition_season_id,f.match_date,f.round_number,f.stage,f.publication_state,f.schedule_status,
         f.home_team_id,f.away_team_id,f.kickoff_time,f.court,f.schedule_version)
       IS DISTINCT FROM ROW(edition,'2026-12-23'::date,9,'regular_season'::text,'published'::text,'scheduled'::text,
         p.home_team_id,p.away_team_id,p.kickoff_time,p.court,p.schedule_version)) THEN
    RAISE EXCEPTION 'Fixture baseline changed';
  END IF;
  IF EXISTS (SELECT 1 FROM public.result_versions r JOIN wed23_matching_scores p ON p.id=r.fixture_id) THEN
    RAISE EXCEPTION 'Result work already exists';
  END IF;

  INSERT INTO public.result_versions(fixture_id,revision,status,home_score,away_score)
  SELECT id,1,'published',home_score,away_score FROM wed23_matching_scores;
  GET DIAGNOSTICS written=ROW_COUNT;
  IF written<>3 THEN RAISE EXCEPTION 'Expected three scores'; END IF;
END $$;

COMMIT;
