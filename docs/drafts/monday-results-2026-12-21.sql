-- APPLIED RECEIPT: Seven Monday 21 December 2026 scores. Do not rerun.
-- Verified in production. Existing results and fixtures match pre-update fingerprints.
BEGIN;
SET LOCAL lock_timeout='5s';
SET LOCAL statement_timeout='30s';
LOCK TABLE public.fixtures, public.result_versions, public.competition_seasons IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE mon21_scores ON COMMIT DROP AS SELECT * FROM (VALUES
  ('641500a4-6550-48a8-b678-9c2aa9031461'::uuid,'0ad2ddbd-80e1-40f5-bb80-2e756a3d9419'::uuid,'d16662f1-9520-4f2a-b30b-ede1db30f28d'::uuid,'19:00:00'::time,1,4,5,4),
  ('c1368459-0068-4de7-8010-4d45ce7457fd'::uuid,'8434b3b9-091d-4d8b-ab29-f857807d1c3b'::uuid,'f0402dd7-5aa2-4a6b-98ee-6d8663c6a76c'::uuid,'19:00:00'::time,2,7,6,5),
  ('d8e94b04-13a7-4bfd-a78d-cca6f13ccb5d'::uuid,'b78bd03e-1e87-4cf7-8a0e-409f5de92959'::uuid,'38580a95-ab89-5ddd-a71d-c31ed05de4bd'::uuid,'19:40:00'::time,1,8,4,6),
  ('808393df-5f2b-4ef8-8963-ee0b1ff1854c'::uuid,'3a9c1f75-ecbe-4c05-85b9-bacfd65fb7ff'::uuid,'ec502bdd-d24e-48cf-84fb-f27f11387fda'::uuid,'19:40:00'::time,2,4,0,5),
  ('b06c491f-554e-4a86-b777-c17701484281'::uuid,'997291fd-33ff-40cc-9fd8-be732f6e07ca'::uuid,'8c867565-d3f7-4445-b799-a2b0e15b510d'::uuid,'20:20:00'::time,1,5,5,0),
  ('bf19b721-0e60-5811-84f6-16c886078835'::uuid,'44d7e359-957a-4b38-8a0a-40b698d609c9'::uuid,'e5b8d7c3-89e1-430a-94b4-afd7b42cbe43'::uuid,'20:20:00'::time,2,6,4,4),
  ('cc6bde92-523a-4757-a335-bada1315ac34'::uuid,'544ff92b-0753-4e4f-9feb-bdcdf9c74a98'::uuid,'8464062e-5897-4573-a075-d283236dd36c'::uuid,'21:00:00'::time,1,5,5,8)
) AS p(id,home_team_id,away_team_id,kickoff_time,court,schedule_version,home_score,away_score);

DO $$
DECLARE
  edition constant uuid := '62ce7ec9-459e-4acf-bec5-c6734a3199ef';
  written integer;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM public.competition_seasons
      WHERE id=edition AND lifecycle='active' AND publication_state='published') THEN
    RAISE EXCEPTION 'Edition is not active and published';
  END IF;
  IF (SELECT count(*) FROM public.fixtures WHERE competition_season_id=edition
      AND match_date='2026-12-21' AND stage='regular_season'
      AND publication_state='published' AND schedule_status='scheduled') <> 7
     OR EXISTS (SELECT 1 FROM mon21_scores p LEFT JOIN public.fixtures f USING(id)
       WHERE ROW(f.competition_season_id,f.match_date,f.round_number,f.stage,f.publication_state,f.schedule_status,
         f.home_team_id,f.away_team_id,f.kickoff_time,f.court,f.schedule_version)
       IS DISTINCT FROM ROW(edition,'2026-12-21'::date,10,'regular_season'::text,'published'::text,'scheduled'::text,
         p.home_team_id,p.away_team_id,p.kickoff_time,p.court,p.schedule_version)) THEN
    RAISE EXCEPTION 'Fixture baseline changed';
  END IF;
  IF EXISTS (SELECT 1 FROM public.result_versions r JOIN mon21_scores p ON p.id=r.fixture_id) THEN
    RAISE EXCEPTION 'Result work already exists';
  END IF;

  INSERT INTO public.result_versions(fixture_id,revision,status,home_score,away_score)
  SELECT id,1,'published',home_score,away_score FROM mon21_scores;
  GET DIAGNOSTICS written=ROW_COUNT;
  IF written<>7 THEN RAISE EXCEPTION 'Expected seven scores'; END IF;
END $$;

COMMIT;
